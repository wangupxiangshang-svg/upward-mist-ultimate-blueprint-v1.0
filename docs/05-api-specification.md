# 05｜API 接口规范（草案）

Base path: `/api/v1`

## Tasks
- `POST /tasks` 创建任务。
- `GET /tasks/{task_id}` 获取任务。
- `PATCH /tasks/{task_id}` 更新任务状态/标题。

## MIST
- `POST /mist/diagnose` 生成阶段建议、置信度、线索与下一步。
- `GET /mist/states/{task_id}` 查询状态历史。

## Collaboration
- `POST /collaborations` 创建协作会话与角色配置。
- `GET /collaborations/{session_id}` 查询会话。
- `POST /collaborations/{session_id}/rounds` 创建下一轮待授权调用计划。

## Models
- `GET /models` 获取可用模型目录与能力/费用元数据。
- `GET /models/providers` 获取已配置供应商状态（不得返回密钥）。

## Approval
- `POST /approvals` 创建待批准请求。
- `POST /approvals/{approval_id}/decision` 批准或拒绝。
- `GET /approvals/{approval_id}` 查看请求详情。

## Projects & Artifacts
- `GET /projects`
- `POST /projects`
- `GET /artifacts`
- `POST /artifacts`

## Audit & Usage
- `GET /audit`
- `GET /usage`

## API 约束

- 所有写操作必须鉴权。
- 所有资源查询必须验证 owner。
- 外部调用执行端点必须要求有效的一次性授权 ID。
- 拒绝、过期、已使用、内容摘要不匹配的授权不得执行。
- 错误响应使用统一结构：`{ "error": { "code": "...", "message": "...", "request_id": "..." } }`。
- 任何 API 都不得向客户端返回 provider secret。
