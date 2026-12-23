# ④ proactive-agent —— 从「问一句答一句」到「自己找活」

> 组别：前 4 个 · 让 AI 变聪明（门槛最高，豆包装不了）
> 上游：[thunlp/ProactiveAgent](https://github.com/thunlp/ProactiveAgent)

## 它干什么

按你设好的规则主动处理任务：整理日报、盯着异常、到点提醒。清华 THUNLP 的研究项目（ICLR 2025），带论文、数据集、环境模拟器和微调模型。

## 视频要点

- 门槛最高：要 `conda` 建 `python=3.10` 环境再装依赖，不是丢个文件就能跑
- 豆包这种纯对话环境装不了，得换到能跑 Python 的 Agent（WorkBuddy、Codex 这类）

## 上游核实（2026-12-23）

| 项 | 值 |
|---|---|
| 仓库 | thunlp/ProactiveAgent（706 ★，Python） |
| 授权 | Apache-2.0 |
| 形态 | **研究代码仓库，不是 SKILL.md 格式的技能包**——没有能被豆包直接加载的技能文件 |
| 环境 | `conda create -n activeagent python=3.10` → `pip install -r requirements.txt`；还依赖 ActivityWatcher 采集环境 |
| 核实 commit | `3fcf9beebe` |

## 能不能在豆包跑

**不能。** 豆包纯对话环境没有本地 Python 执行能力；要装到能跑 Python 的 Agent（WorkBuddy、Codex 等）或单独跑。

## 安装（手工，脚本不代装）

```bash
git clone --depth 1 https://github.com/thunlp/ProactiveAgent.git
cd ProactiveAgent
conda create -n activeagent python=3.10
conda activate activeagent
pip install -r requirements.txt
```

## 注意

- 它是研究项目，不是开箱即用的插件：README 里是论文复现、数据生成、评测流程；真要「主动找活」需要按文档配置模型与运行环境。
- 没有 GPU / 没配环境的话，建议先用 ① find-skills 找更轻的现成方案。