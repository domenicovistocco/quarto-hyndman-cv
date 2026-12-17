// hyndman-cv: a boxed header, sans-serif headings and dates on the left,
// after the CV of Rob J Hyndman (https://github.com/robjhyndman/CV).
#let serif = ("Libertinus Serif",)
#let sans = ("Fira Sans",)
#let gray = luma(95)
#let accent = rgb("$if(cv-accent)$$cv-accent$$else$000080$endif$".replace("\\", ""))
#let g = (left: 1.75cm, text: 17.5cm)

#let present(..x) = x.pos().filter(y => y != none)

// One reference, shared by all publication lists
#let cv-reference(p, with-year: false, bold-volume: false) = {
  p.authors
  if with-year [ (#p.year)]
  [. ]
  if p.type in ("book", "collection") { emph(p.title) } else { p.title }
  if p.type == "article" {
    if not p.title-closed [.]; [ ]; emph(p.venue)
    if p.status != none [, #p.status]
    if p.volume != none { [ ]; if bold-volume { strong(p.volume) } else { p.volume } }
    if p.number != none [ (#p.number)]
    if p.pages != none [, #box(p.pages)]
  } else {
    // books, chapters, proceedings, ...: only what is there
    let venue = if p.venue == none { none } else if p.type == "misc" { emph(p.venue) } else [In #emph(p.venue)]
    let vol = if p.volume != none [vol.~#p.volume]
    let pp = if p.pages != none [pp.~#box(p.pages)]
    let tail = present(venue, vol, p.publisher, pp)
    if tail.len() > 0 { if not p.title-closed [.]; [ ]; tail.join([, ]) }
  }
  // a publisher such as "Ltd." already has its full stop
  if not (p.pages == none and p.closed) [.]
  if p.note != none [ #p.note.]
}

// compact is accepted for compatibility with tufte-cv: here entries always are
#let cv-entries(entries, compact: true) = {
  let when(v) = text(number-type: "lining", if v.when != none { v.when })
  context {
    let w = calc.min(calc.max(..entries.map(v => measure(when(v)).width)), 3.4cm)
    for v in entries {
      block(breakable: false, above: 0.65em, below: 0.65em,
        grid(columns: (w, 1fr), column-gutter: 0.5cm, when(v), {
          (strong(v.what), ..present(v.with, v.where)).join([, ])
          if not v.closed [.]
          if v.note != none { [ ]; v.note; if not v.note-closed [.] }
        }))
    }
  }
}

#let cv-publications(list) = {
  set text(number-type: "lining")
  for (i, p) in list.enumerate() {
    block(breakable: false, above: 0.6em, below: 0.6em,
      grid(columns: (0.8cm, 1fr), column-gutter: 0.2cm,
        align(right)[#(i + 1).],
        { cv-reference(p, with-year: true, bold-volume: true)
          if p.doi != none { [ ]; box(link("https://doi.org/" + p.doi, text(font: sans, size: 7.5pt, p.doi))) } }))
  }
}

// The small graphics belong to tufte-cv. They are ignored here, so that the
// same .qmd file works with both styles.
#let cv-timeline(entries, adjacent: false) = none
#let cv-by-year(data, caption) = none

// ---------------------------------------------------------------- document
#let cv(name: none, role: none, contacts: (), date: none, lang: "en", doc) = {
  set document(title: "Curriculum Vitae", author: "$cv-name$")
  let header = context if counter(page).get().first() > 1 {
    set text(font: sans, size: 8pt, fill: gray)
    block(width: 100%, inset: (bottom: 0.4em), stroke: (bottom: 0.4pt + gray),
      { [Curriculum Vitae · #name]; h(1fr); counter(page).display() })
  }
  set page(paper: "a4", header: header, footer: none,
    margin: (left: g.left, right: 21cm - g.left - g.text, top: 2.2cm, bottom: 1.7cm))
  set text(font: serif, size: 10pt, lang: lang.split("-").first(), fill: luma(25), number-type: "lining")
  set par(leading: 0.58em, spacing: 0.9em, justify: false)
  set list(indent: 0em, body-indent: 0.6em, marker: [•])
  show heading.where(level: 1): it => block(above: 1.6em, below: 0.8em, sticky: true,
    text(font: sans, size: 1.2em, weight: 600, fill: accent, it.body))
  show heading.where(level: 2): it => block(above: 1.2em, below: 0.7em, sticky: true,
    text(font: sans, size: 1em, weight: 600, it.body))

  block(width: 100%, fill: luma(230), stroke: 0.6pt, inset: 0.45cm, below: 1.4em, {
    set text(font: sans, fill: accent)
    grid(columns: (1fr, 7.2cm), column-gutter: 0.5cm,
      { text(size: 17pt, weight: 600, name); v(0.1em); text(size: 13pt, weight: 600)[Curriculum Vitae]
        if role != [] { v(0.1em); text(size: 9pt, role) }
        if date != none { v(0.2em); text(size: 9pt, date) } },
      { set text(size: 8.5pt); set par(leading: 0.6em); contacts.join(linebreak()) })
  })
  doc
}
