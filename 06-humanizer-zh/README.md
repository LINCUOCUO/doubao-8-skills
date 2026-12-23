# ⑥ Humanizer-zh —— 把 AI 味洗掉

> 组别：后 4 个 · 让 AI 替你出手
> 上游：[op7418/Humanizer-zh](https://github.com/op7418/Humanizer-zh)

## 它干什么

改稿不是重写：保住你的意思和事实，把空话、重复、模板化的 AI 腔换成人话。周报、公众号、给客户的说明最需要。默认输出最终改写稿；没问题的句子可以不改。

## 视频要点

- 用法是改稿不是重写：保住意思和事实，只把 AI 腔换成人话

## 上游核实（2026-12-23）

| 项 | 值 |
|---|---|
| 仓库 | op7418/Humanizer-zh（25.5k ★） |
| 技能路径 | 仓库根目录就是技能：`SKILL.md`（约 20 KB） |
| 授权 | MIT |
| 核实 commit | `f4518a8eab` |
| 注意 | 它是编辑指导，不是 AI 检测器，不保证通过任何检测 |

## 安装

```bash
./install.sh humanizer-zh
```

官方方法：

```bash
npx skills add https://github.com/op7418/Humanizer-zh.git
# 或
git clone https://github.com/op7418/Humanizer-zh.git ~/.claude/skills/humanizer-zh
```

## 注意

- 2026-09-23 更新过一版规则：普通的排比、破折号和连接词不再一律改。
- 用法：把文字或文件丢给它，说「请用 humanizer-zh 润色」；只要建议不改文件，就明说「给出建议，不修改文件」。