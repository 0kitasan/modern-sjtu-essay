// modern-sjtu-essay: 上海交通大学研究生思政课与通识类课程论文 Typst 模板
// 格式依据：上海交通大学研究生思政课结业论文通用格式规范
// 建议 Typst 版本 >= 0.13

// 字体回退列表：使用 covers: "latin-in-cjk" 避免西文字体抢占中文引号、破折号等共用标点；
// 优先使用 Windows/macOS 常见宋体、黑体、楷体，Linux 下自动回退至 Liberation + 思源字体
#let songti = (
  (name: "Times New Roman", covers: "latin-in-cjk"),
  (name: "Liberation Serif", covers: "latin-in-cjk"),
  "SimSun", "Songti SC", "STSong", "Noto Serif CJK SC",
)
#let heiti = (
  (name: "Arial", covers: "latin-in-cjk"),
  (name: "Liberation Sans", covers: "latin-in-cjk"),
  "SimHei", "Heiti SC", "STHeiti", "Noto Sans CJK SC",
)
#let kaiti = (
  (name: "Times New Roman", covers: "latin-in-cjk"),
  "KaiTi", "STKaiti", "Kaiti SC", "FangSong", "Noto Serif CJK SC",
)

// 中文字号对照
#let zihao = (
  erhao: 22pt,      // 二号
  xiaoer: 18pt,     // 小二
  sanhao: 16pt,     // 三号（标题要求）
  xiaosan: 15pt,    // 小三
  sihao: 14pt,      // 四号
  xiaosi: 12pt,     // 小四（正文要求）
  wuhao: 10.5pt,    // 五号
  xiaowu: 9pt,      // 小五（脚注常用）
)

/// 上海交通大学研究生思政课与通识类课程论文主模板。
///
/// - subtitle (str): 封面副标题，默认为 "研究生课程结业论文"
/// - course (str): 课程名称
/// - title (str | none): 论文题目
/// - author (str | none): 作者姓名
/// - student-id (str): 学号
/// - department (str): 院系
/// - major (str): 专业
/// - instructor (str): 任课教师
/// - date (str): 日期
/// - logo (content | none): 封面校徽图片，为 none 时回退为纯文字“上海交通大学”
/// - show-cover (bool): 是否渲染封面页，默认 true
/// - abstract (content | none): 中文摘要
/// - keywords (array): 中文关键词数组
/// - font-song (str | array): 正文宋体字体或回退链
/// - font-hei (str | array): 标题黑体字体或回退链
/// - body-size (length): 正文字号，默认小四 (12pt)
/// - line-spacing (float | int | length): Word 风格行距；传数值（默认 1.25）表示 Word 多倍行距，传长度（如 20pt）表示固定值行距
/// - word-single-factor (float): Word 单倍行距相对字号的系数（中文宋体默认约 1.3，实测 1.296）
/// - leading (length | auto): 可选底层 Typst par.leading 覆盖；默认 auto 由 line-spacing 自动计算
/// - body (content): 正文内容
#let paper(
  subtitle: "研究生课程论文",
  course: "研究生思政课（科技）",
  title: "论文题目",
  author: "你的姓名",
  student-id: "你的学号",
  department: "所在院系",
  major: "所学专业",
  category: "硕士研究生",
  instructor: "任课教师",
  start-year: "2026",
  start-month: "9",
  end-year: "2026",
  end-month: "12",
  date: "2026年12月",
  logo: none,
  show-cover: true,
  abstract: none,
  keywords: (),
  font-song: songti,
  font-hei: heiti,
  font-kai: kaiti,
  body-size: zihao.xiaosi,
  line-spacing: 1.25,
  word-single-factor: 1.3,
  leading: auto,
  body,
) = {
  // 通过锁定 top-edge / bottom-edge 使字形外框高度恒为 1em (0.8em - (-0.2em))，
  // 从而避免不同平台/字体 cap-height 差异导致的行距漂移，并用公式精确换算 Word 行距
  // （原理参见 Typst 中文社区 FAQ: https://typst-doc-cn.github.io/guide/FAQ/par-leading.html）：
  // - 倍数行距 (如 1.25)：基线距 = line-spacing * word-single-factor * 1em -> leading = 基线距 - 1em
  //   例：12pt 宋体 1.25 倍行距 -> 1.25 * 1.3 * 12pt = 19.50pt（Word 实测 19.44pt，误差仅 0.06pt）
  // - 固定值行距 (如 20pt)：基线距 = line-spacing -> leading = line-spacing - body-size
  let resolved-leading = if leading != auto {
    leading
  } else if type(line-spacing) == length {
    line-spacing - body-size
  } else {
    (line-spacing * word-single-factor - 1.0) * 1em
  }
  // 文档元信息（兼容 title / author 为 none 的边界情况）
  set document(
    title: if title != none { title } else { "" },
    author: if author != none { (author,) } else { () },
  )

  // 基础页面设置：A4 纸，Word 常规页边距
  set page(
    paper: "a4",
    margin: (top: 2.54cm, bottom: 2.54cm, left: 3.17cm, right: 3.17cm),
    numbering: if show-cover { none } else { "1" },
    number-align: center,
  )

  // 基础文字与段落设置：宋体小四，显式 regular 避免可变字体取到细字重，锁定字形外框高度为 1em
  set text(
    font: font-song,
    size: body-size,
    weight: "regular",
    top-edge: 0.8em,
    bottom-edge: -0.2em,
    lang: "zh",
    region: "cn",
  )
  set par(
    justify: true,
    leading: resolved-leading,
    spacing: resolved-leading,
    first-line-indent: (amount: 2em, all: true),
  )

  // ==================== 封面页（严格对齐《研究生课程论文封面.docx》） ====================
  if show-cover {
    page(
      paper: "a4",
      margin: (top: 3.2cm, bottom: 2.0cm, left: 2.7cm, right: 2.7cm),
      numbering: none,
    )[
      #set par(first-line-indent: 0pt)
      #align(center)[
        #if logo != none {
          logo
        } else {
          text(font: font-hei, size: zihao.erhao, weight: "bold")[上海交通大学]
        }
      ]

      #v(2.2cm)
      #align(center)[
        // SimSun/KaiTi 静态字体无原生粗体，用轻量描边模拟 Word 伪粗体（零外部依赖，离线可用）
        #text(font: font-song, size: 32pt, weight: "bold", stroke: 0.032em + black, tracking: 2.5pt)[#subtitle]
      ]
      #v(1.55cm)

      #let lbl(s) = align(left + bottom)[
        #text(font: font-kai, size: zihao.sanhao, weight: "bold", stroke: 0.028em + black)[#s]
      ]
      #let val(s, align-h: center, pad-left: 0pt, pad-right: 0pt) = block(
        width: 100%,
        stroke: (bottom: 0.625pt + black),
        inset: (left: pad-left, right: pad-right, bottom: 2pt),
      )[
        #set align(align-h + bottom)
        #set par(leading: 0.6em, first-line-indent: 0pt)
        #text(font: font-kai, size: zihao.sihao)[#s]
      ]

      #align(center)[
        #grid(
          columns: (2.9cm, 3.2cm, 0.7cm, 1.2cm, 0.7cm, 0.4cm, 0.5cm, 0.2cm, 1.9cm, 0.7cm, 0.1cm, 1.1cm, 2.0cm),
          rows: (1.9cm,) * 5,
          align: bottom,
          // Row 1: 论文题目
          lbl("论文题目："),
          grid.cell(colspan: 12, val(title)),
          // Row 2: 课程名称 + 任课教师
          lbl("课程名称："),
          grid.cell(colspan: 5, val(course)),
          [],
          grid.cell(colspan: 4, lbl("任课教师：")),
          grid.cell(colspan: 2, val(instructor)),
          // Row 3: 姓名 + 学号
          lbl("姓　　名："),
          grid.cell(colspan: 5, val(author)),
          [],
          grid.cell(colspan: 4, lbl("学　　号：")),
          grid.cell(colspan: 2, val(student-id)),
          // Row 4: 专业 + 类别
          lbl("专　　业："),
          grid.cell(colspan: 5, val(major)),
          [],
          grid.cell(colspan: 4, lbl("类　　别：")),
          grid.cell(colspan: 2, val(category)),
          // Row 5: 上课时间（左右各留 1.3cm 对称下划线余白，使起止年份均在 1.9cm 内居中）
          lbl("上课时间："),
          val(start-year, pad-left: 1.3cm),
          val("年"),
          val(start-month),
          val("月"),
          grid.cell(colspan: 3, val("至")),
          val(end-year),
          val("年"),
          grid.cell(colspan: 2, val(end-month)),
          val("月", pad-right: 1.3cm),
        )
      ]
    ]
  }

  // ==================== 正文页设置 ====================
  // 注意：set page 须在 counter(page).update(1) 之前，避免产生多余空白页
  set page(
    numbering: "1",
    number-align: center,
  )
  if show-cover {
    counter(page).update(1)
  }

  // 脚注（页下注）设置：带圈数字编号，宋体小五
  set footnote(numbering: "①")
  set footnote.entry(
    separator: line(length: 35%, stroke: 0.5pt + black),
    clearance: 0.8em,
    gap: 0.4em,
    indent: 0pt,
  )
  show footnote.entry: it => {
    set text(font: font-song, size: zihao.xiaowu)
    set par(leading: 0.55em, first-line-indent: 0pt)
    it
  }

  // 标题编号与样式设置
  set heading(numbering: (..nums) => {
    let pos = nums.pos()
    if pos.len() == 1 {
      numbering("一、", pos.at(0))
    } else if pos.len() == 2 {
      numbering("（一）", pos.at(1))
    } else if pos.len() == 3 {
      numbering("1. ", pos.at(2))
    }
  })

  show heading.where(level: 1): it => {
    set text(font: font-hei, size: zihao.sihao, weight: "regular")
    set par(first-line-indent: 0pt)
    block(sticky: true, above: 1.3em, below: 0.75em)[
      #if it.numbering != none { counter(heading).display(it.numbering) }#it.body
    ]
  }

  show heading.where(level: 2): it => {
    set text(font: font-hei, size: body-size, weight: "regular")
    set par(first-line-indent: 0pt)
    block(sticky: true, above: 1.0em, below: 0.55em)[
      #if it.numbering != none { counter(heading).display(it.numbering) }#it.body
    ]
  }

  show heading.where(level: 3): it => {
    set text(font: font-song, size: body-size, weight: "bold")
    set par(first-line-indent: 0pt)
    block(sticky: true, above: 0.8em, below: 0.45em)[
      #if it.numbering != none { counter(heading).display(it.numbering) }#it.body
    ]
  }

  // 表格单元格、图表题注、行内代码与行内公式的中文排版重置（遵循 typst-author-chinese 规范）
  show table.cell: set par(first-line-indent: 0pt, justify: false)
  show figure.caption: it => {
    set par(first-line-indent: 0pt)
    set text(font: font-song, size: zihao.wuhao)
    it
  }
  show raw: set text(font: (
    (name: "Consolas", covers: "latin-in-cjk"),
    "SimSun", "Songti SC", "Noto Serif CJK SC",
  ))
  show math.equation.where(block: false): it => {
    h(0.25em, weak: true) + it + h(0.25em, weak: true)
  }

  // 原生 bibliography 样式微调（使用 refs.bib 时生效）
  show bibliography: it => {
    v(1em)
    set par(first-line-indent: 0pt, leading: resolved-leading, spacing: 0.45em)
    set text(font: font-song, size: body-size)
    it
  }

  // ==================== 论文题目（黑体三号居中） ====================
  if title != none {
    align(center)[
      #set par(first-line-indent: 0pt, leading: resolved-leading)
      #text(font: font-hei, size: zihao.sanhao)[#title]
    ]
    v(0.8em)
  }

  // ==================== 中文摘要与关键词 ====================
  if abstract != none {
    block(inset: (x: 0pt, y: 2pt))[
      #set par(first-line-indent: 0pt, leading: resolved-leading)
      #text(font: font-hei, size: body-size)[摘要：]#abstract
    ]
  }

  if keywords.len() > 0 {
    v(0.3em)
    block(inset: (x: 0pt, y: 2pt))[
      #set par(first-line-indent: 0pt, leading: resolved-leading)
      #text(font: font-hei, size: body-size)[关键词：]#keywords.join("；")
    ]
  }

  v(0.8em)

  // ==================== 正文内容 ====================
  body
}

/// 手动参考文献区域辅助函数（若全文确无引用，可不使用）
///
/// - items (array): 参考文献字符串或内容数组
/// - font-song (str | array): 参考文献字体
#let references(items, font-song: songti) = {
  v(1em)
  heading(level: 1, numbering: none)[参考文献]
  set par(first-line-indent: 0pt, hanging-indent: 2em, leading: 0.625em, spacing: 0.45em)
  set text(font: font-song, size: zihao.xiaosi)
  for (i, item) in items.enumerate(start: 1) {
    par[\[#i\] #item]
  }
}
