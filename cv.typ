// The two-page PDF CV. All text comes from data/cv.toml, which the website reads too.
// Build it with `just cv-pdf`. The build fails if a check at the bottom fails.

#let cv = toml("data/cv.toml")
#let me = cv.contact
#let accent = rgb("1f6f78")
#let muted = rgb("57606a")
#let rule = line(length: 100%, stroke: 0.65pt + rgb("d0d7de"))

#set document(author: me.name, title: me.name + ", CV")
#set page(paper: "a4", margin: (x: 0.62in, y: 0.56in), numbering: "1 / 1", number-align: right)
#set text(size: 9.6pt, font: "DejaVu Sans", lang: "en", region: "GB")
#set par(leading: 0.6em, spacing: 0.75em)
#set list(indent: 0.5em, body-indent: 0.45em, spacing: 0.6em)
#show link: set text(fill: rgb("6f42c1"))
#show heading.where(level: 1): set text(size: 21pt, weight: 500)
#show heading.where(level: 2): it => block(above: 1.35em, below: 0.85em, sticky: true, grid(
  columns: (auto, 1fr), column-gutter: 0.7em, align: horizon,
  text(size: 11pt, weight: 700, fill: accent, it.body), rule,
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

#let in-pdf(entries) = entries.filter(e => e.at("pdf", default: true))

// Software and talks keep `org` on the title line, which saves a line each.
#let entry(e, org-inline: false) = block(above: 1.15em, breakable: false, {
  grid(
    columns: (1fr, auto), column-gutter: 1em,
    strong(e.title) + if org-inline { h(0.8em) + text(size: 8.8pt, fill: muted, e.org) },
    text(size: 8.8pt, fill: muted, e.when),
  )
  if "org" in e and not org-inline { block(above: 0.55em, text(size: 8.8pt, fill: muted, e.org)) }
  if "note" in e { block(above: 0.65em, md(e.note)) }
  if "points" in e { block(above: 0.65em, list(..e.points.map(md))) }
})

#let section(title, body) = { heading(level: 2, title); body }

#grid(
  columns: (1fr, auto), align: horizon,
  {
    heading(level: 1, me.name)
    set text(size: 8.8pt)
    let site(host, label) = link("https://" + host, label)
    let row(..items) = items.pos().join(h(1.3em))
    row(me.location, link("tel:" + me.phone.replace(" ", ""), me.phone), link("mailto:" + me.email, me.email))
    linebreak()
    row(site(me.site, me.site), site(me.github, "GitHub"), site("www." + me.linkedin, "LinkedIn"), site("orcid.org/" + me.orcid, "ORCID"))
  },
  box(clip: true, radius: 50%, stroke: 0.8pt + rgb("d0d7de"), fill: rgb("f6f8fa"), image("static/images/mossa-avatar-normal.png", width: 5.6em)),
)
#rule
#md(cv.summary)

#section("Experience", in-pdf(cv.experience).map(entry).join())
#section("Education", in-pdf(cv.education).map(entry).join())
#section("Publications", list(..in-pdf(cv.publications).map(p => [#strong(p.title). #p.venue. #link(p.url, p.link)])))
#section("Software", in-pdf(cv.software).map(entry.with(org-inline: true)).join())
#section("Teaching", in-pdf(cv.teaching).map(entry).join())
#section("Talks", in-pdf(cv.talks).map(entry.with(org-inline: true)).join())
#section("Grants, roles, and awards", list(..cv.recognition.map(r => md(r.text))))
#section("Skills", cv.skills + ".")

// --- Checks ---

#assert(
  not read("data/cv.toml").contains(regex("\d{6}-\d{4}")),
  message: "data/cv.toml contains something that looks like a CPR number",
)
#context {
  let end = here().position()
  assert(end.page <= 2, message: "the CV runs to " + str(end.page) + " pages, and the limit is 2")
}
