# 豆包 8 个技能 · 配置仓库（doubao-8-skills）

整理自抖音「老白AI拆解局」《豆包这8个技能，前4个先让AI变聪明》（2026-11-18）。8 个技能已于 2026-12-23 逐个对照 GitHub 上游仓库核实（Star、授权、路径、依赖），每个文件夹都有一份核实说明。

同样的 8 个技能装进豆包：**前 4 个解决「让它变聪明」，后 4 个解决「让它替你干活」**。顺序别搞反。

## 8 个技能总表

| # | 技能 | 作用 | 上游仓库 | Star | 授权 | 豆包直接跑 | 说明 |
|---|---|---|---|---|---|---|---|
| ① | [find-skills](01-find-skills/README.md) | 不知道装什么，按任务帮你找、装技能 | [vercel-labs/skills](https://github.com/vercel-labs/skills) | 44.8k | MIT | ✅ 需 Node ≥ 22 | `skills/find-skills` |
| ② | [self-improving](02-self-improving/README.md) | AI 的错题本：记住你纠正过的地方 | [pskoett/self-improving-agent](https://github.com/pskoett/self-improving-agent) | 807 | 无 LICENSE | ✅ 仅 OpenClaw 专版 | 其他 Agent 用原版 `pskoett-ai-skills` |
| ③ | [skill-creator](03-skill-creator/README.md) | 把重复的活固化成技能 | [anthropics/skills](https://github.com/anthropics/skills) | 211k | Apache-2.0（子目录） | ✅ | `skills/skill-creator` |
| ④ | [proactive-agent](04-proactive-agent/README.md) | 按规则主动找活干 | [thunlp/ProactiveAgent](https://github.com/thunlp/ProactiveAgent) | 706 | Apache-2.0 | ❌ 需 conda + Python 3.10 | 研究项目，非 SKILL.md |
| ⑤ | [baoyu-skills](05-baoyu-skills/README.md) | 内容创作全家桶（22 个子技能） | [JimLiu/baoyu-skills](https://github.com/JimLiu/baoyu-skills) | 28.7k | MIT | ✅ 需 Node + bun | `skills/` 下 22 个目录 |
| ⑥ | [humanizer-zh](06-humanizer-zh/README.md) | 去 AI 味，改稿不重写 | [op7418/Humanizer-zh](https://github.com/op7418/Humanizer-zh) | 25.5k | MIT | ✅ | 根目录即 SKILL.md |
| ⑦ | [ppt-master](07-ppt-master/README.md) | 出可编辑的原生 PPTX | [hugohe3/ppt-master](https://github.com/hugohe3/ppt-master) | 86.5k | MIT | ❌ 需 Python 3.10–3.14 | 技能目录约 83 MB |
| ⑧ | [doc-skills](08-doc-skills/README.md) | pdf / docx / xlsx 办公三件套 | [anthropics/skills](https://github.com/anthropics/skills) | 同上 | Apache-2.0（子目录） | ✅ | `skills/pdf`、`docx`、`xlsx` |

## 一键安装

**macOS / Linux / Git Bash**

```bash
git clone https://github.com/LINCUOCUO/doubao-8-skills.git
cd doubao-8-skills
bash install.sh --list                                                # 看可装项
bash install.sh find-skills skill-creator humanizer-zh doc-skills     # 按 id 装
bash install.sh --dest /你的/Agent/技能目录 skill-creator              # 指定目录
BAOYU_PICK=baoyu-cover-image,baoyu-infographic bash install.sh baoyu-skills   # baoyu 只装指定的
# 也可以先 chmod +x install.sh，之后 ./install.sh 一样用
```

**Windows PowerShell**

```powershell
git clone https://github.com/LINCUOCUO/doubao-8-skills.git
cd doubao-8-skills
.\install.ps1 -List
.\install.ps1 find-skills, skill-creator, humanizer-zh, doc-skills
.\install.ps1 -All
.\install.ps1 -Dest "$HOME\.claude\skills" skill-creator
```

> 脚本只是从上游 `git clone --depth 1` 后把对应技能目录拷到目标目录（默认 `./skills`），不修改上游文件。
> 各技能目录 README 里的 `./install.sh` 用法相同，没执行权限时写成 `bash install.sh` 即可。
> Windows 若提示「禁止运行脚本」，改用 `powershell -ExecutionPolicy Bypass -File .\install.ps1 -List`；PowerShell 5.1 若中文乱码，用 PowerShell 7（`pwsh`）或 Git Bash 跑 `install.sh`。
> ④ proactive-agent 需要 conda 环境，脚本不代装，只打印安装步骤。

### 视频里的两条路（不跑脚本也行）

- **走 GitHub**：把仓库地址发给 Agent（豆包、WorkBuddy、Codex 都行），说一句「帮我安装一下」。
- **走网盘**：把网盘压缩包下载到本地，拖进 Agent 对话框，说「帮我安装这个压缩包」。

## 装之前必须知道的三条（视频原话整理）

1. **有些技能要独立运行环境，豆包里跑不了。** proactive-agent 要 Python 3.10 环境；ppt-master 要 Python（旧格式才要 pandoc）。豆包这类纯对话窗口没有本地执行能力，这两个得装到 WorkBuddy、Codex 这种能在你电脑上跑代码的 Agent 上。
2. **授权状态不是都清楚。** self-improving 的仓库没有 LICENSE 文件，授权不明（自用没问题，放进付费课程或给客户交付前先想清楚）。skill-creator 所在的大仓库没有统一 LICENSE（实测每个技能子目录内自带 LICENSE.txt，为 Apache-2.0）。
3. **8 个一起装会互相打架。** 你说「帮我写个东西」，可能同时有三四个技能想接。建议只留最贴日常的那一两个，其余真有需要再加。技能不是越多越强，是越多越乱。

## 核实中发现的 3 处出入

1. **② self-improving 是 OpenClaw 专版**：上游 README 明说这一版只给 OpenClaw 用；Claude Code / Codex / Copilot 等要改用原版 `pskoett/pskoett-ai-skills` 的 `skills/self-improvement`。
2. **⑦ pandoc 不是必需**：官方说明只有 `.doc/.odt/.rtf/.tex` 等旧格式才要 pandoc，`.docx/.html/.pptx` 原生支持；但 Python 必须是 3.10–3.14。
3. **③⑧ 的 Apache-2.0 在技能子目录内**（每个技能自带 LICENSE.txt），不是整个 anthropics/skills 仓库的统一授权；视频说「大仓库没有统一 LICENSE」属实。

## 仓库结构

```
doubao-8-skills/
├── README.md               ← 你在这里
├── manifest.json           ← 机器可读清单（含核实 commit、Star、授权）
├── install.sh              ← macOS / Linux / Git Bash
├── install.ps1             ← Windows PowerShell
├── 01-find-skills/README.md
├── 02-self-improving/README.md
├── 03-skill-creator/README.md
├── 04-proactive-agent/README.md
├── 05-baoyu-skills/README.md
├── 06-humanizer-zh/README.md
├── 07-ppt-master/README.md
└── 08-doc-skills/README.md
```

## 核实快照（2026-12-23）

| 上游仓库 | 最新 commit | 许可 |
|---|---|---|
| vercel-labs/skills | `cf40f6eb93` | MIT |
| pskoett/self-improving-agent | `e958afb5bf` | 无 LICENSE |
| anthropics/skills | `719bc4d770` | 子目录 Apache-2.0 |
| thunlp/ProactiveAgent | `3fcf9beebe` | Apache-2.0 |
| JimLiu/baoyu-skills | `bf1ff076e2` | MIT |
| op7418/Humanizer-zh | `f4518a8eab` | MIT |
| hugohe3/ppt-master | `080a7fcf28` | MIT |

## 来源

- 视频（抖音）：https://v.douyin.com/2EWBKi4Bi8A/ （老白AI拆解局，2026-11-18）
- 文字版：https://laobai.kmduneng.top/blog/2026-11-18-doubao-eight-skills
- 本仓库只做整理与安装脚本，技能版权归各上游作者所有；授权不明的按各目录说明处理。