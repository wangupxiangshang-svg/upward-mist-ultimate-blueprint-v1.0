# Upward MIST Ultimate — Blueprint v1.0

**向上的迷雾联想｜完整 AI 协作操作系统**

> 版本：v1.0 · 阶段：P0 Blueprint · 状态：工程基线，不代表完整产品已上线

## 1. 产品定位

以人类思考为中心，以多方 AI 协作为核心，以创造和执行为能力的智能协作系统。AI 扩展人的观察、联想、推理与行动能力；用户保留决策权、模型选择权和数据授权权。

## 2. 本版本交付内容

- `docs/`：PRD、方法论、系统架构、数据库、API、多模型协议、治理安全、UI/UX、部署、测试验收。
- `database/schema.sql`：初始 PostgreSQL/Supabase 数据模型草案。
- `backend/`：FastAPI 模块化单体骨架，含健康检查、任务接口和授权闸门示例。
- `frontend/`：Vite/React PWA 起步说明与最小页面骨架。
- `evaluations/`：验收清单和基础测试策略。
- `deployment/`：托管部署准备清单。

## 3. 状态标识

| 标识 | 含义 |
|---|---|
| DESIGN | 已形成设计，不等于代码已实现 |
| SKELETON | 已提供可继续开发的代码骨架 |
| TODO | 尚未实现 |
| EXTERNAL | 需要用户自行注册账号、配置密钥或第三方服务 |

## 4. 当前真实状态

- [x] P0 文档与工程结构基线：本 ZIP 内提供。
- [x] 数据库初始 Schema 草案：提供，尚未在用户 Supabase 项目执行。
- [x] FastAPI 最小骨架：提供，需本地安装依赖后运行。
- [x] 前端最小骨架：提供，需安装 Node.js 依赖后运行。
- [ ] 真实用户认证与 RLS 策略完整验证：TODO。
- [ ] 真实模型供应商接入：TODO / EXTERNAL。
- [ ] 多模型并行协作与流式输出：TODO。
- [ ] 云端部署与域名：TODO / EXTERNAL。
- [ ] 文件存储、记忆检索、工具执行：TODO。

**本版本不声称已经完成真实 AI 调用、云端部署或生产级安全审计。**

## 5. 本地启动（骨架）

### Backend
```bash
cd backend
python -m venv .venv
# Windows: .venv\\Scripts\\activate
# macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --reload
```
打开 `http://127.0.0.1:8000/docs`。

### Frontend
```bash
cd frontend
npm install
npm run dev
```

## 6. 安全底线

- Provider API Key 只能放在服务端环境变量或密钥管理服务中，绝不进入浏览器代码。
- 前端不得直接调用模型供应商 API。
- 每一次外部请求都必须绑定一个未过期、未使用、内容范围匹配的授权记录。
- 授权应展示：发送内容、接收方/模型、数据范围、预估费用（如可得）。
- 不把一次授权解释为后续轮次的持续授权。
- 发送后不能保证撤回，授权界面必须明确提示。

## 7. 下一步

先把本 ZIP 内容放入已创建的 GitHub 仓库；完成后再进入 P1：登录、工作空间、任务、MIST 诊断和逐次授权闭环。
