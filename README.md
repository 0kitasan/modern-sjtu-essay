# modern-sjtu-essay

适用于上海交通大学（SJTU）**研究生思政课、人文社科及通识类课程结业论文**的轻量级 Typst 模板，采用**内容与模板分离**的架构设计。

> 定位说明：区别于学位论文（`modern-sjtu-thesis`）与工科实验报告（`modern-sjtu-report`），本项目专注于以论述文体、中文摘要、关键词与页下脚注为核心的课程结业论文。

## 目录结构

```text
modern-sjtu-essay/
├── template.typ        # 模板层：页面、字体、封面、标题编号、页下脚注、参考文献样式
├── main.typ            # 内容层：论文元信息、摘要、关键词与正文（写作时只需修改此文件）
├── refs.bib            # 参考文献库（可选，支持 GB/T 7714-2015 自动排版）
├── assets/
│   └── sjtu-logo.png   # 封面校徽校名图（可按需替换或留空回退为纯文字校名）
├── README.md           # 项目说明
└── AGENTS.md           # AI 协作规范与项目约束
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
  - 参考文献支持手动条目（`#references(...)`）或 `refs.bib` + `#bibliography(..., style: "gb-7714-2015-numeric")`；若全文确无引用，可直接删除参考文献部分。

## 快速开始

### 环境要求

- Typst `>= 0.13`（已在 `Typst 0.15.1` 编译与视觉验收通过；命令行工具、VS Code `Tinymist Typst` 插件或 Typst Web App 均可）。

### 编写与编译

1. 编辑 `main.typ`，填写封面信息、摘要、关键词和正文内容。
2. 编译导出 PDF（提交时请按课程要求命名，如 `学号-姓名-结课论文.pdf`）：

```bash
typst compile main.typ "学号-姓名-结课论文.pdf"
```

如需实时预览，可使用 VS Code 的 `Tinymist Typst` 插件，或运行：

```bash
typst watch main.typ
```

## 字体说明

模板在 `template.typ` 中配置了跨平台字体回退链：

- **正文宋体**：`Times New Roman` → `Liberation Serif` → `SimSun` → `Songti SC` → `STSong` → `Noto Serif CJK SC`
- **标题黑体**：`Arial` → `Liberation Sans` → `SimHei` → `Heiti SC` → `STHeiti` → `Noto Sans CJK SC`

在 Linux 环境下若未安装 Windows 字体（`SimSun` / `SimHei` / `Times New Roman`），会自动回退至 `Liberation` 与思源宋体/黑体。如需严格使用 Windows 字体，可将字体文件安装到 `~/.local/share/fonts/` 后执行 `fc-cache -fv`，或在编译时通过 `--font-path` 指定字体目录。

## AI 协作与 Typst Skills

### 本项目使用的 AI、Agent 与 Skill

- **AI 模型**：Gemini（Google DeepMind）
- **Agent**：Google Antigravity
- **Skill**：[lucifer1004/claude-skill-typst](https://github.com/lucifer1004/claude-skill-typst)（安装于工作区 `.agents/skills/typst/`，用于 Typst 0.15+ 语法规范检查、模板最佳实践审查与编译验证）

> 说明：AI 与 Agent 仅用于本模板的架构设计、样式代码维护与排版验收；课程论文正文须由作者独立完成，遵守相关课程的学术规范与原创性要求。

### 其他 Typst Agent Skills 参考

| 项目 | Stars | 维护状态（最近提交 / 月活跃度） | 定位与特点 |
| :--- | :---: | :---: | :--- |
| [apcamargo/typst-skills](https://github.com/apcamargo/typst-skills) | ![Stars](https://img.shields.io/github/stars/apcamargo/typst-skills?style=flat-square) | ![Last Commit](https://img.shields.io/github/last-commit/apcamargo/typst-skills?style=flat-square) ![Activity](https://img.shields.io/github/commit-activity/m/apcamargo/typst-skills?style=flat-square) | 含 `typst-author`（文档）与 `touying-author`（PPT），内置本地官方文档镜像 |
| [lucifer1004/claude-skill-typst](https://github.com/lucifer1004/claude-skill-typst) | ![Stars](https://img.shields.io/github/stars/lucifer1004/claude-skill-typst?style=flat-square) | ![Last Commit](https://img.shields.io/github/last-commit/lucifer1004/claude-skill-typst?style=flat-square) ![Activity](https://img.shields.io/github/commit-activity/m/lucifer1004/claude-skill-typst?style=flat-square) | 模块化拆分最细，自动同步 API/包索引，覆盖写作、模板与包开发 |
| [ChanMeng666/chanmeng-typst](https://github.com/ChanMeng666/chanmeng-typst) | ![Stars](https://img.shields.io/github/stars/ChanMeng666/chanmeng-typst?style=flat-square) | ![Last Commit](https://img.shields.io/github/last-commit/ChanMeng666/chanmeng-typst?style=flat-square) ![Activity](https://img.shields.io/github/commit-activity/m/ChanMeng666/chanmeng-typst?style=flat-square) | 偏向即用模板（报告/论文/简历）+ 语法与 CLI 速查 |
| [statzhero/typst-skill](https://github.com/statzhero/typst-skill) | ![Stars](https://img.shields.io/github/stars/statzhero/typst-skill?style=flat-square) | ![Last Commit](https://img.shields.io/github/last-commit/statzhero/typst-skill?style=flat-square) ![Activity](https://img.shields.io/github/commit-activity/m/statzhero/typst-skill?style=flat-square) | 精简通用 Typst 写作与语法规则 |
| [MoYeRanqianzhi/typst-skill](https://github.com/MoYeRanqianzhi/typst-skill) | ![Stars](https://img.shields.io/github/stars/MoYeRanqianzhi/typst-skill?style=flat-square) | ![Last Commit](https://img.shields.io/github/last-commit/MoYeRanqianzhi/typst-skill?style=flat-square) ![Activity](https://img.shields.io/github/commit-activity/m/MoYeRanqianzhi/typst-skill?style=flat-square) | 轻量级 Typst Skill 封装 |
| [EmileBrunelle/vitae-agent-skill](https://github.com/EmileBrunelle/vitae-agent-skill) | ![Stars](https://img.shields.io/github/stars/EmileBrunelle/vitae-agent-skill?style=flat-square) | ![Last Commit](https://img.shields.io/github/last-commit/EmileBrunelle/vitae-agent-skill?style=flat-square) ![Activity](https://img.shields.io/github/commit-activity/m/EmileBrunelle/vitae-agent-skill?style=flat-square) | 专攻 Typst 简历，带页数/版面填充自动质检流程 |

## 其他 SJTU Typst 模板参考

| 项目 | Stars | 维护状态（最近提交 / 月活跃度） | 定位与特点 |
| :--- | :---: | :---: | :--- |
| [sjtug/modern-sjtu-thesis](https://github.com/sjtug/modern-sjtu-thesis) | ![Stars](https://img.shields.io/github/stars/sjtug/modern-sjtu-thesis?style=flat-square) | ![Last Commit](https://img.shields.io/github/last-commit/sjtug/modern-sjtu-thesis?style=flat-square) ![Activity](https://img.shields.io/github/commit-activity/m/sjtug/modern-sjtu-thesis?style=flat-square) | 上海交通大学本硕博学位论文模板（SJTUG 维护），支持盲审与双面打印（`@preview/modern-sjtu-thesis`） |
| [StellarLane/modern-sjtu-report](https://github.com/StellarLane/modern-sjtu-report) | ![Stars](https://img.shields.io/github/stars/StellarLane/modern-sjtu-report?style=flat-square) | ![Last Commit](https://img.shields.io/github/last-commit/StellarLane/modern-sjtu-report?style=flat-square) ![Activity](https://img.shields.io/github/commit-activity/m/StellarLane/modern-sjtu-report?style=flat-square) | 上海交通大学工科课程实验报告 / 课业作业模板（`@preview/modern-sjtu-report`） |
| [sjtug/touying-sjtu](https://github.com/sjtug/touying-sjtu) | ![Stars](https://img.shields.io/github/stars/sjtug/touying-sjtu?style=flat-square) | ![Last Commit](https://img.shields.io/github/last-commit/sjtug/touying-sjtu?style=flat-square) ![Activity](https://img.shields.io/github/commit-activity/m/sjtug/touying-sjtu?style=flat-square) | 基于 Touying 框架的 SJTU 幻灯片与答辩演示模板（`@preview/touying-simpl-sjtu`） |
| [zh1-z/SJTU-Master-Midterm-Typst-Template](https://github.com/zh1-z/SJTU-Master-Midterm-Typst-Template) | ![Stars](https://img.shields.io/github/stars/zh1-z/SJTU-Master-Midterm-Typst-Template?style=flat-square) | ![Last Commit](https://img.shields.io/github/last-commit/zh1-z/SJTU-Master-Midterm-Typst-Template?style=flat-square) ![Activity](https://img.shields.io/github/commit-activity/m/zh1-z/SJTU-Master-Midterm-Typst-Template?style=flat-square) | 硕士研究生学位论文中期检查报告模板（`@preview/std-sjtu-master-midterm-report`） |
| [zh1-z/SJTU-Bachelor-Thesis-Proposal-Typst-Template](https://github.com/zh1-z/SJTU-Bachelor-Thesis-Proposal-Typst-Template) | ![Stars](https://img.shields.io/github/stars/zh1-z/SJTU-Bachelor-Thesis-Proposal-Typst-Template?style=flat-square) | ![Last Commit](https://img.shields.io/github/last-commit/zh1-z/SJTU-Bachelor-Thesis-Proposal-Typst-Template?style=flat-square) ![Activity](https://img.shields.io/github/commit-activity/m/zh1-z/SJTU-Bachelor-Thesis-Proposal-Typst-Template?style=flat-square) | 本科生毕业设计（论文）开题报告模板（`@preview/std-sjtu-bachelor-thesis-proposal`） |
| [zh1-z/SJTU-Bachelor-Thesis-Midterm-Typst-Template](https://github.com/zh1-z/SJTU-Bachelor-Thesis-Midterm-Typst-Template) | ![Stars](https://img.shields.io/github/stars/zh1-z/SJTU-Bachelor-Thesis-Midterm-Typst-Template?style=flat-square) | ![Last Commit](https://img.shields.io/github/last-commit/zh1-z/SJTU-Bachelor-Thesis-Midterm-Typst-Template?style=flat-square) ![Activity](https://img.shields.io/github/commit-activity/m/zh1-z/SJTU-Bachelor-Thesis-Midterm-Typst-Template?style=flat-square) | 本科生毕业设计（论文）中期检查报告模板（`@preview/std-sjtu-bachelor-thesis-midterm`） |
