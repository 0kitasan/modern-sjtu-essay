# AGENTS.md — modern-sjtu-essay

本文件为 AI 编程/排版助手提供项目约定与修改边界。

## 项目定位与架构

- **项目名称**：`modern-sjtu-essay`
- **适用范围**：上海交通大学研究生思政课、人文社科及通识类课程结业论文（区别于学位论文 `thesis` 与工科实验报告 `report`）。
- **架构原则**：严格保持**内容与模板分离**，Typst 源文件统一放在 `src/` 目录：
  - `src/template.typ`：仅维护排版规则、字体配置、封面布局、标题/脚注/参考文献样式。
  - `src/main.typ`：仅存放论文元信息与具体文章内容。
  - `src/refs.bib`：存放 BibTeX 参考文献条目。
  - `src/assets/`：存放校徽及正文插图资源。

## 核心格式红线（修改 `src/template.typ` 时须保持兼容）

1. **Typst 版本**：面向 Typst `>= 0.13`（使用 `first-line-indent: (amount: 2em, all: true)` 等现代特性）。
2. **页面与字号**：
   - A4 纸张，封面页按官方《研究生课程论文封面》边距（上 `3.2cm`、下 `2.0cm`、左右 `2.7cm`）且无页码；正文页常规边距（上下 `2.54cm`、左右 `3.17cm`），从第 1 页起居中编号。
   - 论文题目：黑体三号（`16pt`）居中。
   - 正文：宋体小四（`12pt`），通过 `top-edge: 0.8em, bottom-edge: -0.2em` 锁定字形外框高度为 `1em`，由 `line-spacing`（默认 `1.25`，兼容倍数与固定值如 `20pt`）自动换算 `par.leading`，首行缩进 2 字符。
   - 引注：页下脚注（`#footnote[...]`），宋体小五（`9pt`）。
3. **跨平台字体回退与中文排版规范（遵循 `typst-author-chinese`）**：
   - 西文字体必须通过 `(name: "...", covers: "latin-in-cjk")` 限定覆盖范围，防止抢占中文引号、破折号等共用标点。
   - 必须保留 Windows（`SimSun`/`SimHei`/`KaiTi`/`Times New Roman`）、macOS（`Songti SC`/`Heiti SC`/`STKaiti`）与 Linux（`Noto Serif CJK SC`/`Noto Sans CJK SC`/`Liberation Serif`/`Liberation Sans`）的完整回退链，正文显式声明 `weight: "regular"` 避免可变字体落到细字重。
   - 封面静态字体（`SimSun`/`KaiTi`）加粗使用轻量描边（`stroke`）离线模拟，不强依赖需联网下载的第三方包；表格单元格与图表题注须局部重置 `first-line-indent: 0pt`。
   - 本仓库默认不内置 `fonts/` 目录与商业字体文件。

## 修改与验证规范

- 修改 `src/template.typ` 或 `src/main.typ` 后，若环境中有 `typst` 命令，应运行 `typst compile src/main.typ /tmp/test.pdf` 验证编译无报错并关注非字体类 warning（如 `no text within stars`）；交付前应渲染 PDF/PNG 逐页目检。
