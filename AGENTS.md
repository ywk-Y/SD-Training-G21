# AGENTS.md — SD-Training-G21

> Pi 在本项目下会自动加载本文件，不需要额外 trust。**只写 Pi 自己查文档查不到的约定**，别把通用常识抄进来。
> 标记 `【待填】` 的地方必须换成真实内容，否则模型只能瞎猜。

## 项目一句话

【待填：做什么系统、给谁用、解决哪个痛点。例如「实验室设备借用系统：让研究生在网页上查空闲设备并预约，不再靠群里喊话」。】

## 命令

- 安装依赖：`pnpm install`
- 运行测试：`pnpm test`
- 构建 / 启动：`pnpm dev`（【待填：确认真实启动命令】）
- 代码检查：`pnpm verify`（= typecheck + lint + test，CI 跑的就是这一条）

## 约定

- 包管理器：**只用 pnpm**，不要用 npm / yarn 混装，也不要在仓库里提交 `package-lock.json`
- 测试框架：【待填，如 `node --test` / vitest】；新测试一律放 `tests/`，文件名 `<模块名>.test.ts`
- 分支与提交：主干 `main` **禁止直接 push**，一律开分支 `feat/<简述>` 后提 PR；提交信息用 conventional commits（`feat:` `fix:` `test:` `docs:` `chore:`）
- 禁止事项：不要提交 `.env`、`*.key`、`node_modules/`；不要改 `.github/workflows/`（改 CI 会绕过闸门，需老师同意）；不要用 `git push --force` 覆盖 main

## 文档位置

- 领域词汇表与决策记录：`docs/`、`docs/adr/`
- 需求与验收标准（PRD、`AC-?.?`）：`docs/spec/`
- 盘问记录（课程流程产物）：`docs/grill/<组号>-*.md`
- 迭代计划：`docs/plan/`

## 环境

- Node 版本：`>= 22.19`（Pi 与 pnpm 都跑在它上面）
- 需要的环境变量（只写名字，不写值）：`API_BASE_URL`、`API_KEY`
