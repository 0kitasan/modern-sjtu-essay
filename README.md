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
│   ├── WRITING_GUIDE.md    # 中文课程论文通用写作规范与去“AI 味”自查清单
│   ├── REFERENCES.md       # AI 协作说明、Typst Skills 与其他 SJTU 模板参考
│   └── preview-*.png       # 模板渲染预览图
├── README.md               # 项目说明
└── AGENTS.md               # AI 协作规范与项目约束
```

## 默认排版规范

- **纸张与页边距**：A4；封面页按官方《研究生课程论文封面》边距（上 `3.2cm`、下 `2.0cm`、左右 `2.7cm`）且不计页码；正文页采用 Word 常规页边距（上下 `2.54cm`，左右 `3.17cm`），从第 1 页起底部居中编号。
- **封面信息**：严格对齐上海交通大学《研究生课程论文封面》布局，含校徽校名、主标题（`研究生课程论文`）、论文题目、课程名称、任课教师、姓名、学号、专业、类别、上课时间（起止年月）。
- **标题与正文**：
  - 论文题目：黑体、三号（`16pt`）、居中。
  - 正文：宋体、小四（`12pt`）、Word 风格 **1.25 倍行距**（参数 `line-spacing: 1.25`）、中文首行缩进 2 字符。
  - 标题层级自动编号：一级 `一、`（黑体四号）、二级 `（一）`（黑体小四）、三级 `1.`（宋体小四加粗）。
- **结构与引注**：
  - 支持中文摘要、中文关键词。
  - 使用 `#footnote[...]` 生成**页下脚注**（带圈数字 `①②③`，宋体小五）。
  - 参考文献支持手动条目（`#references(...)`）或 `src/refs.bib` + `#bibliography(..., style: "gb-7714-2015-numeric")`；若全文确无引用，可直接删除参考文献部分。

## 行距换算说明（Typst vs. Word）

Typst 的 `par(leading)` 表示**相邻两行字形外框之间的纯空白**，而 Word 的“行距”表示**基线间距（行高）**；且 Typst 默认按西文习惯取 `top-edge: "cap-height"`、`bottom-edge: "baseline"`，直接写 `leading: 0.65em` 在 12pt 宋体下实际基线距仅 `16.0pt`，明显小于 Word 的 1.25 倍行距（实测 `19.44pt`，因 Word 宋体单倍行高约为 `1.3 × 字号`）。

为此，本模板在 `src/template.typ` 中采用**锁定字形外框 + 参数化换算**方案（原理参考 [Typst 中文社区行距 FAQ](https://typst-doc-cn.github.io/guide/FAQ/par-leading.html)）：

1. 显式设置 `text(top-edge: 0.8em, bottom-edge: -0.2em)`，使字形外框高度恒等于 `1em`，避免跨平台/换字体引起的行高漂移。
2. 提供语义化参数 `line-spacing`（默认 `1.25`）与 `word-single-factor`（默认 `1.3`）：
   - **Word 多倍行距**（传数值，如 `line-spacing: 1.25` 或 `1.5`）：自动按 `(line-spacing * word-single-factor - 1.0) * 1em` 计算 `leading`。12pt 下 `1.25` 对应基线距 `19.50pt`，与 Word 实测 `19.44pt` 误差仅 `0.06pt`。
   - **Word 固定值行距**（传长度，如 `line-spacing: 20pt`）：自动按 `line-spacing - body-size` 计算 `leading`，精确锁定基线距为 `20pt`。
   - 如需直接指定底层 Typst 空白值，也可传 `leading: 0.65em` 覆盖自动计算。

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

模板在 `src/template.typ` 中配置了跨平台字体回退链，并使用 `covers: "latin-in-cjk"` 限制西文字体仅覆盖拉丁字母与数字，避免中文引号、破折号等共用标点被西文字体抢占：

- **正文宋体**：`Times New Roman`（`latin-in-cjk`）→ `Liberation Serif`（`latin-in-cjk`）→ `SimSun` → `Songti SC` → `STSong` → `Noto Serif CJK SC`
- **标题黑体**：`Arial`（`latin-in-cjk`）→ `Liberation Sans`（`latin-in-cjk`）→ `SimHei` → `Heiti SC` → `STHeiti` → `Noto Sans CJK SC`
- **封面楷体**：`Times New Roman`（`latin-in-cjk`）→ `KaiTi` → `STKaiti` → `Kaiti SC` → `FangSong` → `Noto Serif CJK SC`

正文显式声明 `weight: "regular"`，避免 Linux 下回退至可变字体（如 `Noto Serif CJK SC`）时取到过细字重；封面中 `SimSun`/`KaiTi` 的加粗效果通过轻量描边（`stroke`）离线模拟，零外部包依赖。

在 Linux 环境下若未安装 Windows 字体（`SimSun` / `SimHei` / `KaiTi` / `Times New Roman`），会自动回退至 `Liberation` 与思源字体。如需严格使用 Windows 字体，可将字体文件安装到 `~/.local/share/fonts/` 后执行 `fc-cache -fv`，或在编译时通过 `--font-path` 指定字体目录。

## 参考与构建说明

本项目使用 **Google Antigravity** 辅助构建与逐页视觉验收；Typst 排版 Skill 已由最初的 [claude-skill-typst](https://github.com/lucifer1004/claude-skill-typst)（`/typst`）切换为更契合中文论文场景的 **`typst-author-chinese`**（解决了中西文标点抢占、Word 行距精确换算与静态字体伪粗体等问题）。更多 Typst Agent Skills 及其他 SJTU Typst 模板对比见 [docs/REFERENCES.md](./docs/REFERENCES.md)。
