# ⑦ ppt-master —— 出真 PPTX

> 组别：后 4 个 · 让 AI 替你出手（要 Python 环境）
> 上游：[hugohe3/ppt-master](https://github.com/hugohe3/ppt-master)

## 它干什么

生成可编辑的原生 `.pptx`（不是截图）：原生形状、切换动画、图表、讲稿音频，能套自己的 `.pptx` 模板和品牌字体。

## 视频要点

- 生成的是可编辑的原生 PPTX，不是截图；能套公司模板、品牌色和字体
- 要 Python 和 pandoc，Windows 还有额外步骤——装之前先确认环境

## 上游核实（2026-12-23）

| 项 | 值 |
|---|---|
| 仓库 | hugohe3/ppt-master（86.5k ★） |
| 技能路径 | `skills/ppt-master/`（约 83 MB、1.3 万个文件） |
| 授权 | MIT |
| 核实 commit | `080a7fcf28` |
| 依赖 | **Python 3.10–3.14** + `pip install -r requirements.txt`；**pandoc 仅在 `.doc/.odt/.rtf/.tex` 等旧格式时才要**（`.docx/.html/.pptx` 原生支持，不需要）；Windows 有单独安装指引 `docs/windows-installation.md` |

## 安装

```bash
./install.sh ppt-master      # 稀疏克隆，只拉 skills/ppt-master
cd skills/ppt-master
python3 -m pip install -r requirements.txt
```

或官方整仓安装：

```bash
git clone https://github.com/hugohe3/ppt-master.git
cd ppt-master
pip install -r requirements.txt
```

## 注意

- 豆包纯对话窗口跑不了：需要本地 Python 执行能力，装到 WorkBuddy / Codex 或 Claude Code 里用。
- 生图可走「Agent 自带生图工具」回退（无需单独配图床 API Key），也可在 `.env` 配置图像服务。
- 仓库很大（整仓 149 MB），所以脚本只稀疏拉 `skills/ppt-master`。