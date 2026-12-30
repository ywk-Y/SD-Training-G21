# AGENTS.md — SD-Training-G21

> Pi 在本项目下会自动加载本文件，不需要额外 trust。**只写 Pi 自己查文档查不到的约定**，别把通用常识抄进来。

## 项目一句话

班级共享自习工位预约工具：班委在后台放工位，同学按 30 分钟时段查空闲并预约，同一格同一时段只允许一个人约上，取消即释放——不再靠微信群喊话。

- 用户角色只有两种：**学生**（约 / 取消 / 看自己的）、**值班管理员**（新增 / 停用工位）。
- 核心实体只有两个：`desk`（工位）、`booking`（预约）。
- 需求与验收标准（`AC-n.m`）的唯一来源：`docs/需求文档.md`。**不要发明 PRD 里没有的需求。**

## 命令

- 安装依赖：`pnpm install`
- 运行测试：`pnpm test`（Vitest）
- 构建 / 启动：`pnpm dev`（`tsx watch src/server.ts`，默认 `http://127.0.0.1:3000`）
- 代码检查：`pnpm verify`（= typecheck + lint + test，CI 跑的就是这一条）

## 约定

- 包管理器：**只用 pnpm**，不要用 npm / yarn 混装，也不要在仓库里提交 `package-lock.json`
- 测试框架：**Vitest**；新测试一律放 `tests/`，文件名 `<模块名>.test.ts`；走 Fastify `inject()` 打真实请求，不塞终态对象
- 校验：**Zod**，schema 先写、测试跟着 schema 写（schema 即判据）
- 数据库：SQLite（`better-sqlite3`），本地文件 `data/app.db`（不入库）；同一工位同一时段用 `UNIQUE(desk_id, start_at)` 兜底并发
- 分支与提交：主干 `main` **禁止直接 push**，一律开分支 `feat/<简述>` 后提 PR；提交信息用 conventional commits（`feat:` `fix:` `test:` `docs:` `chore:`）
- 禁止事项：不要提交 `.env`、`*.key`、`node_modules/`、`data/*.db`；不要改 `.github/workflows/`（改 CI 会绕过闸门，需老师同意）；不要用 `git push --force` 覆盖 main

## 文档位置

- 需求文档（PRD，`AC-n.m` 唯一来源）：`docs/需求文档.md`
- 整体迭代计划：`docs/整体迭代计划.md`
- 选题说明（一页）：`docs/选题说明.md`
- 盘问记录（课程流程产物）：`docs/grill/group-21-topic-2026-12-30.md`
- 每轮判据闸门与证据：`docs/iter-N/gate.md`、`docs/iter-N/evidence.md`
- 架构决策记录：`docs/adr/`

## 环境

- Node 版本：`>= 22.19`（Pi 与 pnpm 都跑在它上面）；本机实测 Node 22.24.0 / pnpm 12.31.0 / pi 1.12.0
- 需要的环境变量（只写名字，不写值）：`API_BASE_URL`、`API_KEY`
- 组号：`21`（`.grill.json` 里 `group=21`，交付物带两位组号）
