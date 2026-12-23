# ⑤ baoyu-skills —— 内容创作全家桶

> 组别：后 4 个 · 让 AI 替你出手
> 上游：[JimLiu/baoyu-skills](https://github.com/JimLiu/baoyu-skills)

## 它干什么

一套（22 个子技能）不是单个：封面图、信息图、PPT、翻译、文章写作、小红书图、公众号排版、播客/视频总结等，按当下的活挑。

## 22 个子技能一览

| 子技能 | 干什么 |
|---|---|
| `baoyu-cover-image` | 文章封面图：5 维度（类型/配色/渲染/文字/氛围），11 色盘 × 7 渲染风格 |
| `baoyu-infographic` | 信息图：21 种布局 × 22 种视觉风格，自动推荐组合 |
| `baoyu-xhs-images` | 小红书图文卡片：12 风格 / 8 布局 / 3 配色，拆 1–10 张 |
| `baoyu-comic` | 知识漫画：多画风与语气，多格布局 |
| `baoyu-article-illustrator` | 文章配图：分析结构、定位插图位置 |
| `baoyu-diagram` | 技术/概念图表，支持深浅主题 |
| `baoyu-image-gen` | AI 生图：多家后端（GPT Image、Azure、Google、OpenRouter、DashScope、GLM-Image、MiniMax、即梦、Seedream、Replicate 等） |
| `baoyu-compress-image` | 图片压缩（WebP / PNG） |
| `baoyu-slide-deck` | 幻灯片图片：出大纲 + 风格说明 + 逐页生图 |
| `baoyu-format-markdown` | Markdown 排版：frontmatter、标题、摘要、列表、代码块 |
| `baoyu-markdown-to-html` | Markdown → 公众号兼容 HTML（代码高亮、公式、Mermaid、PlantUML） |
| `baoyu-translate` | 翻译 |
| `baoyu-url-to-markdown` | 任意 URL → Markdown（X、YouTube 等内置适配） |
| `baoyu-youtube-transcript` | YouTube 字幕/封面下载，多语言、翻译、章节 |
| `baoyu-podcast-summary` | 播客/访谈文字稿总结 |
| `baoyu-wechat-summary` | 微信群聊要点摘要（需 wx-cli） |
| `baoyu-post-to-wechat` | 发微信公众号（API 或 Chrome CDP） |
| `baoyu-post-to-weibo` | 发微博 |
| `baoyu-post-to-x` | 发 X（Twitter） |
| `baoyu-danger-gemini-web` | 逆向 Gemini Web API 生文/生图（名字带 danger，风险自担） |
| `baoyu-danger-x-to-markdown` | 逆向 X API 把推文/文章转 markdown |
| `baoyu-electron-extract` | 从 Electron 应用 `.asar` 提取资源与 JS |

## 上游核实（2026-12-23）

| 项 | 值 |
|---|---|
| 仓库 | JimLiu/baoyu-skills（28.7k ★） |
| 技能路径 | `skills/` 下 22 个目录，共约 4 MB |
| 授权 | MIT |
| 核实 commit | `bf1ff076e2` |
| 依赖 | Node.js，能跑 `npx bun`；部分子技能要配 API Key 或 Chrome |

## 安装

```bash
./install.sh baoyu-skills     # 全部 22 个（装完建议只留要用的）
BAOYU_PICK=baoyu-cover-image,baoyu-infographic ./install.sh baoyu-skills   # 只装指定的
```

官方推荐：

```bash
npx skills add jimliu/baoyu-skills
```

## 注意

- 官方 README 也建议：**别全量装**，22 个全装会给每次调用加很多上下文开销；挑当下要用的。
- 部分子技能需要外部服务：生图/生文类要 API Key 或登录；发公众号/微博/X 要用浏览器 CDP。