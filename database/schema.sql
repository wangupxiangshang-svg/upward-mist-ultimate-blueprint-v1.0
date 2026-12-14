-- Upward MIST Ultimate — initial schema draft
-- Review and apply through migrations; not production-ready as-is.

create extension if not exists pgcrypto;

create table if not exists profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists workspaces (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  created_at timestamptz not null default now()
);

create table if not exists projects (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references workspaces(id) on delete cascade,
  owner_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  description text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists tasks (
  id uuid primary key default gen_random_uuid(),
  project_id uuid references projects(id) on delete set null,
  owner_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  input_text text,
  task_type text,
  status text not null default 'draft',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists mist_states (
  id uuid primary key default gen_random_uuid(),
  task_id uuid not null references tasks(id) on delete cascade,
  owner_id uuid not null references auth.users(id) on delete cascade,
  stage text not null,
  confidence text not null default 'low',
  rationale jsonb not null default '{}'::jsonb,
  user_confirmed boolean,
  created_at timestamptz not null default now()
);

create table if not exists collaboration_sessions (
  id uuid primary key default gen_random_uuid(),
  task_id uuid not null references tasks(id) on delete cascade,
  owner_id uuid not null references auth.users(id) on delete cascade,
  status text not null default 'planned',
  config jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create table if not exists approval_requests (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  session_id uuid references collaboration_sessions(id) on delete cascade,
  recipient text not null,
  model text,
  payload_hash text not null,
  payload_preview text not null,
  data_scope jsonb not null default '{}'::jsonb,
  estimated_cost numeric,
  status text not null default 'pending',
  expires_at timestamptz not null,
  consumed_at timestamptz,
  created_at timestamptz not null default now()
);

create table if not exists agent_messages (
  id uuid primary key default gen_random_uuid(),
  session_id uuid not null references collaboration_sessions(id) on delete cascade,
  owner_id uuid not null references auth.users(id) on delete cascade,
  role_name text not null,
  model text,
  content text not null,
  message_kind text not null default 'analysis',
  created_at timestamptz not null default now()
);

create table if not exists evidence_items (
  id uuid primary key default gen_random_uuid(),
  task_id uuid not null references tasks(id) on delete cascade,
  owner_id uuid not null references auth.users(id) on delete cascade,
  claim text not null,
  source text,
  evidence_type text not null default 'unknown',
  confidence text not null default 'low',
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create table if not exists decisions (
  id uuid primary key default gen_random_uuid(),
  task_id uuid not null references tasks(id) on delete cascade,
  owner_id uuid not null references auth.users(id) on delete cascade,
  decision_text text not null,
  rationale text,
  created_at timestamptz not null default now()
);

create table if not exists memories (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  project_id uuid references projects(id) on delete cascade,
  content text not null,
  memory_type text not null default 'note',
  consent_record jsonb not null,
  created_at timestamptz not null default now()
);

create table if not exists artifacts (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  project_id uuid references projects(id) on delete set null,
  task_id uuid references tasks(id) on delete set null,
  title text not null,
  artifact_type text not null,
  content text,
  storage_path text,
  version integer not null default 1,
  created_at timestamptz not null default now()
);

create table if not exists audit_logs (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  event_type text not null,
  resource_type text,
  resource_id uuid,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create table if not exists usage_records (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  session_id uuid references collaboration_sessions(id) on delete set null,
  provider text,
  model text,
  input_tokens integer,
  output_tokens integer,
  estimated_cost numeric,
  status text not null,
  created_at timestamptz not null default now()
);

-- RLS must be enabled and policies added before exposing tables to clients.
alter table profiles enable row level security;
alter table workspaces enable row level security;
alter table projects enable row level security;
alter table tasks enable row level security;
alter table mist_states enable row level security;
alter table collaboration_sessions enable row level security;
alter table approval_requests enable row level security;
alter table agent_messages enable row level security;
alter table evidence_items enable row level security;
alter table decisions enable row level security;
alter table memories enable row level security;
alter table artifacts enable row level security;
alter table audit_logs enable row level security;
alter table usage_records enable row level security;

-- Example owner policies; validate joins and service-role behavior before production.
create policy "profiles_select_own" on profiles for select using (id = auth.uid());
create policy "profiles_update_own" on profiles for update using (id = auth.uid()) with check (id = auth.uid());
create policy "workspaces_owner_all" on workspaces for all using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy "projects_owner_all" on projects for all using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy "tasks_owner_all" on tasks for all using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy "mist_states_owner_all" on mist_states for all using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy "sessions_owner_all" on collaboration_sessions for all using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy "approvals_owner_all" on approval_requests for all using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy "messages_owner_all" on agent_messages for all using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy "evidence_owner_all" on evidence_items for all using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy "decisions_owner_all" on decisions for all using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy "memories_owner_all" on memories for all using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy "artifacts_owner_all" on artifacts for all using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy "audit_owner_select" on audit_logs for select using (owner_id = auth.uid());
create policy "usage_owner_select" on usage_records for select using (owner_id = auth.uid());
