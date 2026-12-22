# AGENTS.md — modern-sjtu-essay

本文件为 AI 编程/排版助手提供项目约定与修改边界。

## 项目定位与架构

- **项目名称**：`modern-sjtu-essay`
- **适用范围**：上海交通大学研究生思政课、人文社科及通识类课程结业论文（区别于学位论文 `thesis` 与工科实验报告 `report`）。
- **架构原则**：严格保持**内容与模板分离**：
  - `template.typ`：仅维护排版规则、字体配置、封面布局、标题/脚注/参考文献样式。
  - `main.typ`：仅存放论文元信息与具体文章内容。
  - `refs.bib`：存放 BibTeX 参考文献条目。
  - `assets/`：存放校徽及正文插图资源。

## 核心格式红线（修改 `template.typ` 时须保持兼容）

1. **Typst 版本**：面向 Typst `>= 0.13`（使用 `first-line-indent: (amount: 2em, all: true)` 等现代特性）。
2. **页面与字号**：
   - A4 纸张，封面无页码，正文从第 1 页起居中编号。
   - 论文题目：黑体三号（`16pt`）居中。
   - 正文：宋体小四（`12pt`），1.25 倍行距（`leading: 0.65em`），首行缩进 2 字符。
   - 引注：页下脚注（`#footnote[...]`），宋体小五（`9pt`）。
3. **跨平台字体回退**：
   - 修改字体列表时，必须保留 Windows（`SimSun`/`SimHei`/`Times New Roman`）、macOS（`Songti SC`/`Heiti SC`）与 Linux（`Noto Serif CJK SC`/`Noto Sans CJK SC`/`Liberation Serif`/`Liberation Sans`）的完整回退链。
   - 本仓库默认不内置 `fonts/` 目录与商业字体文件。

## 协作与学术规范边界

- 课程结业论文通常明确要求**严禁 AI 写作**。协助用户时，聚焦于**排版模板维护、格式调试、结构提纲建议、文献格式规范**等技术与辅助工作，不要代写论文正文内容。
- 修改 `template.typ` 后，若环境中有 `typst` 命令，应运行 `typst compile main.typ /tmp/test.pdf` 验证编译无报错；若环境中无 `typst`，须人工仔细核对语法与作用域。
