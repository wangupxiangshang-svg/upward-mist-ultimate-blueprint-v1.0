# 04｜数据库设计说明

## 1. 设计原则

所有用户业务数据必须带有 owner/user 归属；项目数据必须可关联工作空间；重要记录带创建/更新时间与版本；授权记录必须可关联具体外部请求；模型调用必须可审计。

## 2. 核心实体

- profiles：用户资料。
- workspaces：工作空间。
- projects：项目。
- tasks：任务。
- mist_states：任务的 MIST 状态快照。
- collaboration_sessions：协作会话。
- agent_messages：角色消息。
- approval_requests：逐次授权请求。
- evidence_items：证据与来源。
- decisions：用户决策记录。
- memories：经授权保存的记忆。
- artifacts：成果文件/文本。
- audit_logs：审计事件。
- usage_records：调用用量与成本。

## 3. 权限要求

- Supabase RLS 必须启用并逐表验证。
- 服务端使用最小权限。
- 前端不能绕过后端授权闸门直接访问模型供应商。
- 不以隐藏按钮代替服务端鉴权。
- P0 SQL 是起始草案，正式上线前需要迁移管理、RLS 策略、索引和安全测试。

## 4. 数据生命周期

输入数据 → 临时任务上下文 → 经逐次授权发送到外部服务 → 生成结果 → 用户决定是否保存 → 若保存，再按单项授权进入项目记忆/文件库。

不得默认把所有聊天内容永久写入记忆。
