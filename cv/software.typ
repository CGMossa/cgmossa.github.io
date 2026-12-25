// The CV for software jobs: two pages, with a sidebar. It becomes static/cv.pdf.
// The text comes from data/cv.toml. Build it with `just cv-pdf`.

#import "common.typ": *

#let version = "software"
#let side = 6.1cm
#let gap = 0.95cm
#let top-margin = 1.25cm
#let faint = white.transparentize(18%)

#set document(title: me.name + ", CV", author: me.name)
#set page(
  paper: "a4",
  margin: (left: side + gap, right: 1.2cm, top: top-margin, bottom: 1.1cm),
  background: place(left, rect(width: side, height: 100%, fill: gradient.linear(purple, rgb("33103f"), angle: 90deg))),
)
#set text(font: "Source Sans 3", size: 10pt, fill: ink, lang: "en", region: "GB")
#set par(leading: 0.58em, spacing: 0.7em)
#set list(marker: text(fill: blue, "•"), body-indent: 0.45em, spacing: 0.58em)
#show link: set text(fill: purple)

// --- The main column ---

#show heading.where(level: 2): it => block(above: 1.7em, below: 1em, sticky: true, grid(
  columns: (auto, 1fr),
  column-gutter: 0.7em,
  align: horizon,
  text(font: serif, size: 14pt, weight: 700, fill: purple, it.body),
  line(length: 100%, stroke: 0.7pt + purple.lighten(70%)),
))

#let entry(e) = block(above: 1.25em, breakable: false, {
  grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    text(size: 10.6pt, strong(e.title)), text(size: 9pt, fill: muted, details(e, "role", "where", "when")),
  )
  if "org" in e { block(above: 0.55em, text(fill: muted, org(e))) }
  if "note" in e { block(above: 0.6em, md(e.note)) }
  if "points" in e { block(above: 0.65em, list(..e.points.map(md))) }
})

#let paper(e) = block(above: 1em, breakable: false, grid(
  columns: (2.7em, 1fr),
  text(fill: rgb("3b6fd1"), weight: 700, e.when),
  {
    strong(e.title)
    linebreak()
    emph(e.org)
    [, ]
    box(link(e.url, e.link))
  },
))

// --- The sidebar ---

#let sidebar(body) = place(top + left, dx: -(side + gap), block(width: side, inset: (x: 0.75cm), {
  set text(size: 8.9pt, fill: white)
  show link: set text(fill: white)
  show heading.where(level: 2): it => block(above: 2em, below: 1em, {
    text(font: serif, size: 12pt, weight: 700, it.body)
    v(-0.5em)
    line(length: 1.1cm, stroke: 1.6pt + blue)
  })
  body
}))

// White links need an underline to look like links.
#let side-md(source) = {
  show link: underline.with(stroke: 0.4pt + white, offset: 1.5pt)
  md(source)
}

#let side-entry(e) = block(above: 1.2em, breakable: false, {
  strong(e.title)
  for line in (e.at("when", default: none), if "org" in e { org(e) }) {
    if line != none { linebreak() + text(size: 8.5pt, fill: faint, line) }
  }
  if "note" in e { linebreak() + text(size: 8.6pt, side-md(e.note)) }
})

// --- Page 1 ---

#text(font: display, size: 31pt, weight: 700, fill: purple, me.name)
#v(-0.55em)
#text(size: 11.3pt, fill: muted, cv.headline)

#sidebar({
  align(center, avatar(3.6cm, 3pt + white))
  [== Contact]
  for (name, label, url) in contacts {
    block(above: 0.8em, grid(columns: (1.7em, 1fr), align: horizon, icon(name, white), text(size: 8.5pt, maybe-link(url, label))))
  }
  [== Skills]
  chips(white.transparentize(84%), white, 8.4pt)
  [== Education]
  pick(cv.education, version).map(side-entry).join()
})

#v(0.6em)
#md(cv.summary)

== Experience
#pick(cv.experience, version).map(entry).join()

== Software
#pick(cv.software, version).map(entry).join()

// --- Page 2 ---

#pagebreak()
#sidebar({
  [== Grants, roles, and awards]
  pick(cv.recognition, version).map(side-entry).join()
  [== Online courses]
  for o in cv.online { block(above: 1.2em, side-md(o.text)) }
})

== Talks
#pick(cv.talks, version).map(entry).join()

== Teaching
#pick(cv.teaching, version).map(entry).join()

== Selected publications
#pick(cv.publications, version).map(paper).join()

#context {
  let end = here().position()
  assert(end.page <= 2, message: "the software CV is over two pages: put pdf = \"academic\" on an older entry in data/cv.toml")
}
