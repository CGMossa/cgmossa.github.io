// The two-page PDF CV. All text comes from data/cv.toml, which the website reads too.
// Build it with `just cv-pdf`. The build fails if a check at the bottom fails.

#let cv = toml("data/cv.toml")
#let me = cv.contact

// The website's light colours, from sass/style.scss.
#let ink = rgb("1a1a2e")
#let muted = rgb("5b6270")
#let purple = rgb("511660")
#let hairline = 0.6pt + rgb("dcdee4")

#set document(author: me.name, title: me.name + ", CV")
#set page(
  paper: "a4",
  margin: (x: 1.8cm, top: 1.5cm, bottom: 1.7cm),
  footer: context text(size: 9pt, fill: muted)[#me.name #h(1fr) #counter(page).display("1 / 1", both: true)],
)
// Libertinus Serif is built into Typst, so the PDF is the same on every machine.
#set text(size: 10.2pt, font: "Libertinus Serif", fill: ink, lang: "en", region: "GB")
#set par(leading: 0.55em, spacing: 0.6em)
#set list(indent: 0pt, body-indent: 0.5em, spacing: 0.5em, marker: text(fill: muted, "•"))
#show link: set text(fill: purple)
#show heading.where(level: 1): set text(size: 25pt, weight: 700)
#show heading.where(level: 2): it => block(above: 1.35em, below: 0.75em, width: 100%, sticky: true, stroke: (bottom: hairline), inset: (bottom: 0.4em),
  text(size: 13pt, weight: 700, fill: purple, it.body))

// The inline Markdown that data/cv.toml uses: links, bold, code, italic.
#let md(source) = {
  let source = source.replace("'", "’")
  let pattern = regex("\[([^\]]+)\]\(([^)]+)\)|\*\*([^*]+)\*\*|`([^`]+)`|\*([^*]+)\*")
  let end = 0
  for m in source.matches(pattern) {
    source.slice(end, m.start)
    let (label, url, bold, code, italic) = m.captures
    if url != none { link(url, label) } else if bold != none { strong(bold) } else if code != none { raw(code) } else { emph(italic) }
    end = m.end
  }
  source.slice(end)
}

// Dates and places on the left, everything else on the right, as on the website.
#let row(left, right) = block(above: 0.95em, breakable: false, grid(
  columns: (2.9cm, 1fr), column-gutter: 0.4cm,
  { set par(leading: 0.45em); text(size: 9.5pt, fill: muted, left) },
  right,
))

#let entry(e) = row(
  (e.at("when", default: none), e.at("where", default: e.at("role", default: none))).filter(x => x != none).join(linebreak()),
  {
    strong(e.title)
    if "link" in e { linebreak(); e.org + ", " + link(e.url, e.link) } else if "url" in e { ", " + link(e.url, e.org) } else if "org" in e { ", " + e.org }
    if "note" in e { block(above: 0.55em, md(e.note)) }
    if "points" in e { block(above: 0.6em, list(..e.points.map(md))) }
  },
)

#let section(title, entries) = {
  heading(level: 2, title)
  entries.filter(e => e.at("pdf", default: true)).map(entry).join()
}

#grid(
  columns: (1fr, auto), align: horizon, column-gutter: 1em,
  {
    heading(level: 1, me.name)
    set text(size: 9.8pt)
    let site(address) = link("https://" + address, address)
    let line(..items) = block(above: 0.6em, items.pos().join(text(fill: muted, "  ·  ")))
    v(0.3em)
    line(me.location, link("tel:" + me.phone.replace(" ", ""), me.phone), link("mailto:" + me.email, me.email), site(me.site))
    line(site(me.github), site(me.linkedin), site("orcid.org/" + me.orcid))
  },
  box(clip: true, radius: 50%, stroke: hairline, image("static/images/mossa-avatar-normal.png", width: 2.3cm, alt: "Cartoon of Mossa")),
)
#block(above: 1.1em, md(cv.summary))

#section("Experience", cv.experience)
#section("Education", cv.education)
#section("Publications", cv.publications)
#section("Software", cv.software)
#section("Teaching", cv.teaching)
#section("Talks", cv.talks)
#section("Grants, roles, and awards", cv.recognition)
== Skills
#row(none, cv.skills + ".")

// --- Checks ---

#assert(
  not read("data/cv.toml").contains(regex("\d{6}-\d{4}")),
  message: "data/cv.toml contains something that looks like a CPR number",
)
#context {
  let end = here().position()
  assert(end.page <= 2, message: "the CV runs to " + str(end.page) + " pages, and the limit is 2")
}
