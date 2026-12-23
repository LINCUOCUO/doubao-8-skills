# ② self-improving —— AI 的错题本

> 组别：前 4 个 · 让 AI 变聪明
> 上游：[pskoett/self-improving-agent](https://github.com/pskoett/self-improving-agent)

## 它干什么

把你纠正过的地方记下来，下次遇到类似任务先翻一遍，减少重复犯错。收益是滞后的：用满两周左右才开始显出价值。

## 视频要点

- 自己用没问题；放进付费课程或给客户交付前，先想清楚授权
- 安装入口（ClawHub）：打开 clawhub.ai

## 上游核实（2026-12-23）

| 项 | 值 |
|---|---|
| 仓库 | pskoett/self-improving-agent（807 ★） |
| 技能路径 | `self-improving-agent/`（`SKILL.md` + `assets/` `references/` `scripts/` `hooks/`，共 15 个文件、约 216 KB） |
| 授权 | **仓库没有 LICENSE 文件 → 授权不明**。本仓库不收录原文，只由脚本从上游拉取 |
| 核实 commit | `e958afb5bf` |
| 特别说明 | 这个仓库是 **OpenClaw 专版**（README 明说）。Claude Code / Codex / GitHub Copilot 等要用原版：`pskoett/pskoett-ai-skills` → `skills/self-improvement` |

## 安装

```bash
./install.sh self-improving     # 只拷技能子目录 self-improving-agent/，不是仓库根
```

或 ClawHub / OpenClaw：

```bash
openclaw skills install @pskoett/self-improving-agent
# 或
clawhub install @pskoett/self-improving-agent
```

非 OpenClaw 的 Agent（Claude Code、Codex 等）：

```bash
git clone --depth 1 https://github.com/pskoett/pskoett-ai-skills.git
# 取 skills/self-improvement/
```

## 注意

- **无 LICENSE**：自用可以；二次分发、收费课程、客户交付前先评估授权风险。
- OpenClaw 专版自带 `hooks/openclaw/`，其他 Agent 用不上 hook。
- 它是把经验写入 `.learnings/` 类文件的工作流，第一次用需要先跑起来积累。