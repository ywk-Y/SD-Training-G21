# SD-Training-G21

> 第 21 组的《软件开发项目实训》项目仓库。把 `G03` 和「第 21 组」改成你们自己的组号。

**选题一句话**：班级共享自习工位预约工具——班委放工位，同学按 30 分钟时段预约，同一格同一时段只允许一个人约上，取消即释放。

## 组员

| 姓名 | GitHub 用户名 | 角色 | 负责范围 |
|---|---|---|---|
| 袁文康 | @ywk-Y | 组长 | 需求、架构、review |
| zsh66-ZD | @zsh66-ZD | 组员 | 实现、测试 |

> 每人只用自己的 GitHub 账号，绝不共号；提交前确认 `git config user.email` 与 GitHub 验证邮箱一致，否则 commit 不归到自己名下。

## 快速开始

```bash
pnpm install       # 装依赖
pnpm verify        # 类型检查 + lint + 全部测试（CI 跑同一条）
pnpm dev           # tsx watch src/server.ts -> http://127.0.0.1:3000
```

环境要求：Node ≥ 22.19、pnpm、Git。

## 目录

```
AGENTS.md               给 AI 的项目约定（Pi 自动加载）
docs/
  grill/                盘问记录（/topic、/needs 的产物）
  spec/                 （旧位置，保留空目录）
  plan/                 （旧位置，保留空目录）
  adr/                  架构决策记录
  需求文档.md            PRD（AC-n.m 唯一来源）
  整体迭代计划.md        5 轮路线
  选题说明.md            一页选题说明
src/                    源码
tests/                  测试
.grill.json             课程流程开关（组号 / 阶段 / autopr）
.github/workflows/ci.yml 课程三道闸：gate / plan / verify
```

## 课程流程

`/topic` → `/needs` → `/tdd` → `/gate` → `/approve` → 开 PR（PR 描述里贴本轮判据）

- 每轮产物命名带组号与轮次：`docs/grill/group-21-*.md`
- `tools/gate-check.mjs`、`tools/plan-check.mjs` 由课程安装器铺进来，不要手写替代品

## 安全

`.env`、`*.key`、`data/*.db` 一律不进仓库；模型 key 放 GitHub **Secrets**，不写进代码、不写进 README。

