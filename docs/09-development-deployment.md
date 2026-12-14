# 09｜开发与部署手册

## 1. 开发顺序

- P0：Blueprint 与工程基线（本版本）。
- P1：登录、工作空间、任务、MIST 诊断、模型目录、逐次授权、项目保存/导出。
- P2：多模型网关、角色独立分析、交叉讨论、证据与分歧管理。
- P3：项目记忆、知识检索、决策历史、版本管理。
- P4：创意生成、文件处理、受控工具与执行审批。
- P5：质量评估、成本优化、恢复机制、可配置工作流与扩展生态。

## 2. 外部账号与密钥

未来部署至少可能需要：
- GitHub：代码仓库（用户已表示仓库已创建）。
- Supabase：数据库、认证与存储项目。
- 前端托管平台：部署 PWA。
- 后端托管平台：部署 FastAPI。
- 模型供应商：仅在准备接入真实模型时配置 API Key。

**用户不需要把任何 API Key 发到聊天中。** 应由用户在托管平台的 Secret/Environment Variables 页面自行粘贴。

## 3. 环境变量（示例）

Backend `.env`：
```env
APP_ENV=development
APP_SECRET=replace-with-long-random-secret
SUPABASE_URL=
SUPABASE_SERVICE_ROLE_KEY=
MODEL_GATEWAY_BASE_URL=
```
不要提交 `.env`。真实部署时使用平台密钥管理。

## 4. 发布前检查

- HTTPS 已启用。
- CORS 仅允许正式前端域名。
- 数据库迁移已备份并复核。
- RLS 策略通过跨用户访问测试。
- 未授权请求无法到达 Provider。
- 限额、超时、重试和成本保护已启用。
- 日志不泄露密钥或不必要的个人数据。
