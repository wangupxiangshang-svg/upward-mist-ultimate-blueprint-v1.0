# 03｜系统总体架构

## 1. 架构原则

- 模块化单体优先，先建立清晰边界，不在早期拆微服务。
- 前后端分离；浏览器不持有供应商密钥。
- 模型供应商经统一网关接入，适配器可替换。
- 授权检查是调用链强制关卡，不是 UI 提示。
- 数据持久化与外部调用分离；每项记忆/文件保存可单独授权。
- 所有关键动作可审计。

## 2. 推荐技术栈（提案）

| 层 | 技术 | 状态 |
|---|---|---|
| Web/PWA | React + TypeScript + Vite | 建议 |
| API | Python + FastAPI | 骨架提供 |
| Auth/DB/Storage | Supabase | 待创建项目与配置 |
| DB | PostgreSQL | Schema 草案提供 |
| AI Gateway | 可替换网关/自建适配层 | 待实现 |
| Hosting | 托管平台 | 待选择与部署 |
| CI/CD | GitHub Actions | TODO |

## 3. 八大引擎

1. 迷雾感知：状态判断、任务诊断、动态定位。
2. 联想探索：自由联想、跨域连接、创意发散。
3. 多方协作：多模型、动态角色、独立讨论。
4. 逻辑验证：反方挑战、证据审计、逻辑检验。
5. 知识记忆：项目记忆、知识关联、决策历史。
6. 创意生成：文本、图像、代码、方案与原型。
7. 成果执行：任务分解、工具调用、成果交付。
8. 民主治理：授权、隐私、模型选择、用户主权。

## 4. 四项基础设施

- AI 模型网关：供应商适配、模型目录、限流、成本记录。
- 数据与记忆：用户、项目、任务、文件、记忆、版本。
- 工具与插件：受控工具目录、参数校验、执行审批。
- 安全与监控：鉴权、RLS、授权、审计、用量与异常监测。

## 5. 核心请求路径

Browser → API Auth → Task/Orchestration → Approval Gate → Model Gateway → Provider Adapter → Provider

任何外部调用必须经过：
1. 生成待发送请求预览；
2. 创建一次性授权请求；
3. 用户明确批准；
4. 后端核对授权状态、用户、接收方、内容摘要、数据范围和有效期；
5. 执行单次调用；
6. 记录审计与用量。

## 6. 部署拓扑

- 前端：静态托管，启用 HTTPS 与 PWA。
- 后端：托管容器/应用服务。
- 数据：Supabase PostgreSQL/Auth/Storage。
- 密钥：仅托管平台 Secret/环境变量。
- 监控：结构化日志、错误追踪、调用成本与限额。

## 7. 模块边界

`auth`, `workspace`, `project`, `task`, `mist_core`, `agent`, `orchestration`, `model_gateway`, `approval`, `memory`, `evidence`, `artifact`, `tools`, `audit`, `evaluation`, `usage`。
