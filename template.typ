// modern-sjtu-essay: 上海交通大学研究生思政课与通识类课程论文 Typst 模板
// 格式依据：上海交通大学研究生思政课结业论文通用格式规范
// 建议 Typst 版本 >= 0.13

// 字体回退列表：优先使用 Windows/macOS 常见宋体、黑体，Linux 下自动回退至 Liberation + 思源宋体/黑体
#let songti = ("Times New Roman", "Liberation Serif", "SimSun", "Songti SC", "STSong", "Noto Serif CJK SC")
#let heiti = ("Arial", "Liberation Sans", "SimHei", "Heiti SC", "STHeiti", "Noto Sans CJK SC")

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

// 封面信息行辅助函数（使用 block 而非 inline box，避免 Typst 0.15+ 基线对齐偏移及多行换行错位）
#let cover-field(label, value, font-hei: heiti, font-song: songti) = (
  text(font: font-hei, size: zihao.sihao)[#label：],
  block(
    width: 100%,
    stroke: (bottom: 0.75pt + black),
    inset: (x: 4pt, bottom: 3pt),
  )[
    #set align(center)
    #set par(leading: 0.6em, first-line-indent: 0pt)
    #text(font: font-song, size: zihao.sihao)[#value]
  ],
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
/// - leading (length): 正文行距，默认 0.65em（约对应 Word 1.25 倍行距）
/// - body (content): 正文内容
#let paper(
  subtitle: "研究生课程结业论文",
  course: "研究生思政课（科技）",
  title: "论文题目",
  author: "你的姓名",
  student-id: "你的学号",
  department: "所在院系",
  major: "所学专业",
  instructor: "任课教师",
  date: "2026年12月",
  logo: none,
  show-cover: true,
  abstract: none,
  keywords: (),
  font-song: songti,
  font-hei: heiti,
  body-size: zihao.xiaosi,
  leading: 0.65em,
  body,
) = {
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

  // 基础文字与段落设置：宋体小四，1.25 倍行距，中文首行缩进 2 字符
  // 注：Word 中宋体小四 1.25 倍行距约对应 Typst 中 leading: 0.65em
  set text(
    font: font-song,
    size: body-size,
    lang: "zh",
    region: "cn",
  )
  set par(
    justify: true,
    leading: leading,
    spacing: leading,
    first-line-indent: (amount: 2em, all: true),
  )

  // ==================== 封面页 ====================
  if show-cover {
    set par(first-line-indent: 0pt)
    v(1.8cm)
    align(center)[
      #if logo != none {
        logo
        v(0.8cm)
      } else {
        text(font: font-hei, size: zihao.erhao, weight: "bold")[上海交通大学]
        v(0.6cm)
      }
      #text(font: font-hei, size: zihao.xiaoer)[#subtitle]
    ]

    v(2.6cm)

    align(center)[
      #grid(
        columns: (auto, 240pt),
        row-gutter: 18pt,
        column-gutter: 8pt,
        align: (right + bottom, center + bottom),
        ..cover-field("课程名称", course, font-hei: font-hei, font-song: font-song),
        ..cover-field("报告题目", title, font-hei: font-hei, font-song: font-song),
        ..cover-field("姓　　名", author, font-hei: font-hei, font-song: font-song),
        ..cover-field("学　　号", student-id, font-hei: font-hei, font-song: font-song),
        ..cover-field("院　　系", department, font-hei: font-hei, font-song: font-song),
        ..cover-field("专　　业", major, font-hei: font-hei, font-song: font-song),
        ..cover-field("任课教师", instructor, font-hei: font-hei, font-song: font-song),
      )
    ]

    v(1fr)
    align(center)[
      #text(font: font-song, size: zihao.sihao)[#date]
    ]
    v(1.2cm)

    pagebreak()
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

  // 原生 bibliography 样式微调（使用 refs.bib 时生效）
  show bibliography: it => {
    v(1em)
    set par(first-line-indent: 0pt, leading: leading, spacing: 0.45em)
    set text(font: font-song, size: body-size)
    it
  }

  // ==================== 论文题目（黑体三号居中） ====================
  if title != none {
    align(center)[
      #set par(first-line-indent: 0pt, leading: leading)
      #text(font: font-hei, size: zihao.sanhao)[#title]
    ]
    v(0.8em)
  }

  // ==================== 中文摘要与关键词 ====================
  if abstract != none {
    block(inset: (x: 0pt, y: 2pt))[
      #set par(first-line-indent: 0pt, leading: leading)
      #text(font: font-hei, size: body-size)[摘要：]#abstract
    ]
  }

  if keywords.len() > 0 {
    v(0.3em)
    block(inset: (x: 0pt, y: 2pt))[
      #set par(first-line-indent: 0pt, leading: leading)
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
  set par(first-line-indent: 0pt, hanging-indent: 2em, leading: 0.65em, spacing: 0.45em)
  set text(font: font-song, size: zihao.xiaosi)
  for (i, item) in items.enumerate(start: 1) {
    par[\[#i\] #item]
  }
}
