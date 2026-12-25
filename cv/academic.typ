// The academic CV: the long one, in the style of the website. It becomes static/cv-academic.pdf.
// The text comes from data/cv.toml. Build it with `just cv-pdf`.

#import "common.typ": *

#let version = "academic"

#set document(title: me.name + ", academic CV", author: me.name)
#set page(
  paper: "a4",
  margin: (x: 1.8cm, top: 1.6cm, bottom: 1.6cm),
  footer: context {
    set text(size: 8.5pt, fill: muted)
    grid(columns: (1fr, auto), me.name, counter(page).display("1 / 1", both: true))
  },
)
#set text(font: "Source Sans 3", size: 10pt, fill: ink, lang: "en", region: "GB")
#set par(leading: 0.6em, spacing: 0.8em)
#set list(body-indent: 0.45em, spacing: 0.6em)
#show link: set text(fill: purple)

#show heading.where(level: 2): it => block(
  width: 100%,
  above: 1.9em,
  below: 1.1em,
  sticky: true,
  stroke: (bottom: 1.3pt + purple),
  inset: (bottom: 0.4em),
  text(font: serif, size: 14.5pt, weight: 700, fill: purple, it.body),
)
#show heading.where(level: 3): it => block(above: 1.4em, below: 0.9em, sticky: true, text(font: serif, size: 11pt, weight: 700, fill: purple, it.body))

#let entry(e) = block(width: 100%, above: 1.25em, breakable: false, stroke: (left: 2pt + blue), inset: (left: 0.35cm, y: 1pt), {
  grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    {
      text(font: serif, size: 10.6pt, weight: 700, e.title)
      if "org" in e { text(fill: muted, "  ·  " + org(e)) }
    },
    text(size: 9.3pt, fill: muted, details(e, "role", "where", "when")),
  )
  if "note" in e { block(above: 0.6em, md(e.note)) }
  if "points" in e { block(above: 0.65em, list(..e.points.map(md))) }
  if "courses" in e { block(above: 0.7em, text(size: 9pt, fill: muted, [*Courses:* #e.courses.join("; ").])) }
})
#let section(entries) = pick(entries, version).map(entry).join()

#let paper(e) = block(above: 1.1em, breakable: false, grid(
  columns: (3em, 1fr),
  text(fill: rgb("3b6fd1"), weight: 700, e.at("when", default: "")),
  {
    strong(e.title)
    linebreak()
    if "authors" in e {
      show "M. M. Reimert": strong
      e.authors + "."
      linebreak()
    }
    emph(e.org)
    if "at" in e [ #e.at]
    [.]
    if "link" in e [ #box(link(e.url, e.link))]
    if "note" in e [ #md(e.note)]
  },
))

// --- The CV ---

#grid(
  columns: (1fr, auto),
  column-gutter: 1cm,
  align: horizon,
  {
    text(font: display, size: 31pt, weight: 700, me.name)
    v(-0.55em)
    text(size: 11.8pt, fill: muted, cv.headline_academic)
    v(0.3em)
    set par(leading: 0.85em)
    set text(size: 9.2pt)
    contacts.map(((name, label, url)) => box(icon(name, purple) + h(0.35em) + maybe-link(url, label))).join(h(1.3em, weak: true))
  },
  avatar(2.9cm, 1.4pt + hairline),
)
#line(length: 100%, stroke: 0.8pt + hairline)
#v(0.2em)
#md(cv.summary_academic)

== Experience
#section(cv.experience)

== Education
#section(cv.education)

== Publications
=== Peer-reviewed
#pick(cv.publications, version).map(paper).join()
=== Preprints and manuscripts
#pick(cv.preprints, version).map(paper).join()

== Teaching
#section(cv.teaching)

== Talks and conferences
#section(cv.talks)

== Grants, roles, and awards
#section(cv.recognition)

== Software
#section(cv.software)

== Skills
#chips(rgb("eee6f0"), purple, 9.2pt)

== Online courses
#list(..cv.online.map(o => md(o.text)))
