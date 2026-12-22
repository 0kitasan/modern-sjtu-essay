# modern-sjtu-essay

适用于上海交通大学（SJTU）**研究生思政课、人文社科及通识类课程结业论文**的轻量级 Typst 模板，采用**内容与模板分离**的架构设计。

> 定位说明：区别于学位论文（`modern-sjtu-thesis`）与工科实验报告（`modern-sjtu-report`），本项目专注于以论述文体、中文摘要、关键词与页下脚注为核心的课程结业论文。

## 效果预览

| 封面页 | 正文页 |
| :---: | :---: |
| ![封面页预览](./docs/preview-cover.png) | ![正文页预览](./docs/preview-body.png) |

## 目录结构

```text
modern-sjtu-essay/
├── src/
│   ├── template.typ        # 模板层：页面、字体、封面、标题编号、页下脚注、参考文献样式
│   ├── main.typ            # 内容层：论文元信息、摘要、关键词与正文（写作时只需修改此文件）
│   ├── refs.bib            # 参考文献库（可选，支持 GB/T 7714-2015 自动排版）
│   └── assets/             # 图片资源目录（封面校徽及正文插图）
├── docs/
│   ├── PROMPT.md           # AI 写作 Prompt 模板（一键成稿 / 分步协作）
│   ├── REFERENCES.md       # AI 协作说明、Typst Skills 与其他 SJTU 模板参考
│   └── preview-*.png       # 模板渲染预览图
├── README.md               # 项目说明
└── AGENTS.md               # AI 协作规范与项目约束
```

## 默认排版规范

- **纸张与页边距**：A4，常规页边距（上下 `2.54cm`，左右 `3.17cm`）；封面不计页码，正文从第 1 页起底部居中编号。
- **封面信息**：校徽/校名、副标题、课程名称、报告题目、姓名、学号、院系、专业、任课教师、日期。
- **标题与正文**：
  - 论文题目：黑体、三号（`16pt`）、居中。
  - 正文：宋体、小四（`12pt`）、1.25 倍行距（`leading: 0.65em`）、中文首行缩进 2 字符。
  - 标题层级自动编号：一级 `一、`（黑体四号）、二级 `（一）`（黑体小四）、三级 `1.`（宋体小四加粗）。
- **结构与引注**：
  - 支持中文摘要、中文关键词。
  - 使用 `#footnote[...]` 生成**页下脚注**（带圈数字 `①②③`，宋体小五）。
  - 参考文献支持手动条目（`#references(...)`）或 `src/refs.bib` + `#bibliography(..., style: "gb-7714-2015-numeric")`；若全文确无引用，可直接删除参考文献部分。

## 快速开始

### 环境要求

- Typst `>= 0.13`（已在 `Typst 0.15.1` 编译与视觉验收通过；命令行工具、VS Code `Tinymist Typst` 插件或 Typst Web App 均可）。

### 编写与编译

1. 编辑 `src/main.typ`，填写封面信息、摘要、关键词和正文内容（如需让 AI 按模板协助写作，可直接参考 [docs/PROMPT.md](./docs/PROMPT.md)）。
2. 编译导出 PDF（提交时请按课程要求命名，如 `学号-姓名-结课论文.pdf`）：

```bash
typst compile src/main.typ "学号-姓名-结课论文.pdf"
```

如需实时预览，可使用 VS Code 的 `Tinymist Typst` 插件，或运行：

```bash
typst watch src/main.typ
```

## 字体说明

模板在 `src/template.typ` 中配置了跨平台字体回退链：

- **正文宋体**：`Times New Roman` → `Liberation Serif` → `SimSun` → `Songti SC` → `STSong` → `Noto Serif CJK SC`
- **标题黑体**：`Arial` → `Liberation Sans` → `SimHei` → `Heiti SC` → `STHeiti` → `Noto Sans CJK SC`

在 Linux 环境下若未安装 Windows 字体（`SimSun` / `SimHei` / `Times New Roman`），会自动回退至 `Liberation` 与思源宋体/黑体。如需严格使用 Windows 字体，可将字体文件安装到 `~/.local/share/fonts/` 后执行 `fc-cache -fv`，或在编译时通过 `--font-path` 指定字体目录。

## 参考与构建说明

本项目使用 **Google Antigravity**（`gemini-4-neon`）配合 [claude-skill-typst](https://github.com/lucifer1004/claude-skill-typst) 辅助构建与排版验收。更多 Typst Agent Skills 及其他 SJTU Typst 模板对比见 [docs/REFERENCES.md](./docs/REFERENCES.md)。
