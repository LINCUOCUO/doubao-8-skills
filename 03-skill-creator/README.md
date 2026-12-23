# ③ skill-creator —— 把重复的活固化成技能

> 组别：前 4 个 · 让 AI 变聪明
> 上游：[anthropics/skills](https://github.com/anthropics/skills) → `skills/skill-creator/`

## 它干什么

某件事你做到第三次，就该固化了：把流程描述清楚，它帮你做成一个可复用的 skill——写草稿、生成评测 prompt、跑评估、按反馈改写、优化触发描述。

## 视频要点

- 它在 anthropics/skills 大仓库里，同仓库还有文档处理等一批官方技能，装的时候可以只挑要的

## 上游核实（2026-12-23）

| 项 | 值 |
|---|---|
| 仓库 | anthropics/skills（211k ★） |
| 技能路径 | `skills/skill-creator/`（18 个文件、约 272 KB：`SKILL.md`、`scripts/`、`references/`、`agents/`、`assets/`、`eval-viewer/`、`LICENSE.txt`） |
| 授权 | 子目录内 `LICENSE.txt` = Apache-2.0（整个大仓库没有统一 LICENSE） |
| 核实 commit | `719bc4d770` |

## 安装

```bash
./install.sh skill-creator
```

手动：

```bash
npx skills add anthropics/skills --skill skill-creator
```

## 注意

- 它自带的评估脚本需要 Python 环境（能跑代码的 Agent 用起来更顺；豆包对话里能读 `SKILL.md`，但跑不了评测脚本）。
- 同仓库的 ⑧ pdf / docx / xlsx 也在本仓库有单独说明。