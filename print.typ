#set page(numbering: "1", number-align: center)
#show link: set text(fill: rgb("#0969da"))
#show link.where(dest: "https://github.com/cheesekelseyx/qml-2026-group7-childes"): underline
#show link.where(dest: "https://cheesekelseyx.github.io/qml-2026-group7-childes/"): underline
#show raw.where(block: true): set text(size: 8pt)
#show raw.where(block: true): set block(breakable: true, fill: luma(247), inset: 7pt)
#show raw.where(block: true): set par(justify: false, leading: 0.32em)
#show table: it => {
  set text(size: 9pt)
  block(breakable: false, it)
}
#let original-skylighting = Skylighting
#let Skylighting(fill: none, number: false, start: 1, sourcelines) = {
  block(breakable: sourcelines.len() > 35)[
    #original-skylighting(fill: fill, number: number, start: start, sourcelines)
  ]
}
