// The two-page PDF CV. All text comes from data/cv.toml, which the website reads too.
// Build it with `just cv-pdf`. The build fails if a check at the bottom fails.

#let cv = toml("data/cv.toml")
#let me = cv.contact

#let accent = rgb("1f6f78")
#let violet = rgb("6f42c1")
#let muted = rgb("57606a")
#let hairline = 0.65pt + rgb("d0d7de")
#let pale = rgb("f6f8fa")

#set document(author: me.name, title: me.name + ", CV")
#set page(paper: "a4", margin: (x: 0.58in, y: 0.54in), numbering: "1 / 1", number-align: right)
// DejaVu Sans is in fonts/, so the PDF is the same on every machine.
#set text(size: 8.7pt, font: "DejaVu Sans", lang: "en", region: "GB", ligatures: false)
#set par(leading: 0.58em, spacing: 0.7em)
#set list(indent: 0.7em, body-indent: 0.45em, spacing: 0.55em)
#show link: set text(fill: violet)
#show heading.where(level: 1): set text(size: 21pt, weight: 400)
#show heading.where(level: 2): it => block(above: 1.5em, below: 0.85em, sticky: true, grid(
  columns: (auto, 1fr), column-gutter: 0.7em, align: horizon,
  text(size: 10pt, weight: 400, fill: accent, it.body),
  line(length: 100%, stroke: hairline),
))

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

#let small(body) = text(size: 0.9em, fill: muted, body)

// Title and organisation on the left, place and dates on the right.
#let entry(e) = block(above: 1.15em, breakable: false, {
  grid(columns: (1fr, auto), column-gutter: 1em,
    {
      text(size: 1.05em, e.title)
      if "org" in e { linebreak(); small(if "url" in e { link(e.url, e.org) } else { e.org }) }
    },
    small(("role", "where", "when").filter(k => k in e).map(k => e.at(k)).join(" · ")),
  )
  if "note" in e { block(above: 0.65em, md(e.note)) }
  if "points" in e { block(above: 0.65em, list(..e.points.map(md))) }
})

// Publications and awards are plain lists.
#let paper(e) = [*#e.title* (#e.when). _#(e.org)._ #box(link(e.url, e.link))]
#let award(e) = [*#e.title* (#e.at("when", default: e.at("org", default: none))). #md(e.note)]

#let on-paper(entries) = entries.filter(e => e.at("pdf", default: true))
#let section(title, entries) = {
  heading(level: 2, title)
  on-paper(entries).map(entry).join()
}

#let icon(name) = box(height: 0.95em, baseline: 16%, image("static/icons/" + name + ".svg")) + h(0.3em)
#let chip(name) = box(fill: pale, stroke: hairline, inset: (x: 5pt, y: 2.5pt), outset: (y: 1.5pt), radius: 4pt, upper(name.first()) + name.slice(1))

#grid(
  columns: (1fr, auto), align: horizon, column-gutter: 1em,
  {
    heading(level: 1, me.name)
    let site(address) = link("https://" + address, address)
    let row(..items) = block(above: 0.8em, items.pos().join(h(1.4em)))
    v(0.4em)
    small({
      row(me.location, link("tel:" + me.phone.replace(" ", ""), me.phone), icon("mail") + link("mailto:" + me.email, me.email), site(me.site))
      row(icon("github") + site(me.github), icon("linkedin") + site(me.linkedin), icon("orcid") + site("orcid.org/" + me.orcid))
    })
  },
  box(clip: true, radius: 50%, stroke: hairline, fill: pale, image("static/images/mossa-avatar-normal.png", width: 2.1cm, alt: "Cartoon of Mossa")),
)
#line(length: 100%, stroke: hairline)

== Summary
#md(cv.summary)

#section("Experience", cv.experience)
#section("Education", cv.education)
== Publications
#list(spacing: 0.85em, ..on-paper(cv.publications).map(paper))
#section("Software", cv.software)
#section("Teaching", cv.teaching)
#section("Talks", cv.talks)
== Grants, roles, and awards
#list(spacing: 0.85em, ..on-paper(cv.recognition).map(award))
== Skills
#par(leading: 1em, cv.skills.split(", ").map(chip).join(h(0.55em, weak: true)))

// --- Checks ---

#assert(
  not read("data/cv.toml").contains(regex("\d{6}-\d{4}")),
  message: "data/cv.toml contains something that looks like a CPR number",
)
#context {
  let end = here().position()
  assert(end.page <= 2, message: "the CV runs to " + str(end.page) + " pages, and the limit is 2")
}
