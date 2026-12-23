# ⑧ 文档三件套 —— pdf / docx / xlsx

> 组别：后 4 个 · 让 AI 替你出手
> 上游：[anthropics/skills](https://github.com/anthropics/skills) → `skills/pdf`、`skills/docx`、`skills/xlsx`

## 它干什么

让 Agent 直接读写办公文档：PDF 提取文字表格 / 拆页合并 / 填表，Word 与 Excel 的创建、编辑、排版。最不起眼，但每周都会用一次。

## 上游核实（2026-12-23）

| 技能 | 路径 | 文件数 | 授权 |
|---|---|---|---|
| pdf | `skills/pdf` | 12 | Apache-2.0（`LICENSE.txt`） |
| docx | `skills/docx` | 61 | Apache-2.0 |
| xlsx | `skills/xlsx` | 53 | Apache-2.0 |
| （同仓库还有 `pptx`） | `skills/pptx` | 58 | Apache-2.0 |

- 仓库：anthropics/skills（211k ★），核实 commit `719bc4d770`
- 这几个就是 Claude 文档能力背后的官方技能，开源 Apache-2.0

## 安装

```bash
./install.sh doc-skills        # pdf + docx + xlsx
```

手动：

```bash
npx skills add anthropics/skills --skill pdf --skill docx --skill xlsx
```

## 注意

- 技能内含 Python 脚本（如 `scripts/` 下的处理脚本），需要 Python 环境和相应依赖才能跑；豆包对话能读 `SKILL.md` 的说明，脚本类操作要在能跑代码的 Agent 里做。
- 需要 `pptx` 的话：`git clone --depth 1 https://github.com/anthropics/skills.git` 后自行拷 `skills/pptx`。