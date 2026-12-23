# ① find-skills —— 不知道该装什么，先装它

> 组别：前 4 个 · 让 AI 变聪明
> 上游：[vercel-labs/skills](https://github.com/vercel-labs/skills) → `skills/find-skills/`

## 它干什么

说清你想完成什么任务，它从技能库里挑合适的给你，省得自己翻榜单。底层是 Vercel Labs 的 Skills CLI（`npx skills`），支持 70+ 种 Agent（Claude Code、Codex、Cursor、OpenCode 等）。

## 视频要点

- 不知道该装什么，先装它
- 用 `npx skills find <关键词>` 搜索、`npx skills add <包>` 安装

## 上游核实（2026-12-23）

| 项 | 值 |
|---|---|
| 仓库 | vercel-labs/skills（44.8k ★） |
| 技能路径 | `skills/find-skills`（整个技能只有 1 个 `SKILL.md`） |
| 授权 | MIT |
| 核实 commit | `cf40f6eb93` |
| 依赖 | 跑 `npx skills` 需 Node.js ≥ 22.20；`SKILL.md` 本身是纯文本 |

## 安装

```bash
./install.sh find-skills          # 脚本从上游拉最新版
```

手动：

```bash
npx skills add vercel-labs/skills --skill find-skills
```

## 注意

- 这个技能只教 Agent「怎么用 skills CLI 找技能、装技能」；真正搜索、安装时需要本机有 Node 和网络。
- 上游仓库本身也是一个通用 skills 管理工具，装了它之后 `npx skills find` / `npx skills add` 就能直接用。