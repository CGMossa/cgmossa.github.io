// What the two CVs share: the text from data/cv.toml, the colours, and small helpers.

#let cv = toml("/data/cv.toml")
#let me = cv.contact

// The colours are the website's.
#let ink = rgb("1a1a2e")
#let muted = rgb("5b6270")
#let purple = rgb("511660")
#let blue = rgb("6495ed")
#let hairline = rgb("dfe2e8")

#let serif = "Source Serif 4"
#let display = "Source Serif 4 Display"

// The entries of a section that belong in this PDF. See the top of data/cv.toml.
#let pick(entries, version) = entries.filter(e => e.at("pdf", default: version) == version)

// Inline Markdown: [links](url), **bold**, *italic* and `code`. Nothing else.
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

#let maybe-link(url, body) = if url == none { body } else { link(url, body) }
#let org(e) = maybe-link(e.at("url", default: none), e.org)
#let details(e, ..keys) = keys.pos().filter(k => k in e).map(k => e.at(k)).join(" · ")

// An icon from static/icons, in any colour.
#let icon(name, fill) = {
  let svg = read("/static/icons/" + name + ".svg").replace("<svg", "<svg fill=\"" + fill.to-hex() + "\"")
  box(height: 1em, baseline: 15%, image(bytes(svg), height: 1em))
}

#let contacts = (
  ("place", me.location, none),
  ("phone", me.phone, "tel:" + me.phone.replace(" ", "")),
  ("mail", me.email, "mailto:" + me.email),
  ("web", me.site, "https://" + me.site),
  ("github", me.github, "https://" + me.github),
  ("linkedin", me.linkedin, "https://" + me.linkedin),
  ("orcid", "orcid.org/" + me.orcid, "https://orcid.org/" + me.orcid),
)

#let avatar(size, ring) = box(
  clip: true,
  radius: 50%,
  stroke: ring,
  fill: white,
  image("/static/images/mossa-avatar-normal.png", width: size, alt: "Cartoon of Mossa"),
)

// The skills as chips that wrap between chips, not inside them.
#let chips(fill, colour, size) = {
  set par(leading: 1em)
  cv
    .skills
    .split(", ")
    .map(s => box(fill: fill, inset: (x: 6pt), outset: (y: 3.2pt), radius: 8pt, text(size: size, fill: colour, upper(s.first()) + s.slice(1))))
    .join(h(0.45em, weak: true) + sym.zws)
}

#assert(
  not read("/data/cv.toml").contains(regex("\d{6}-\d{4}")),
  message: "data/cv.toml contains something that looks like a CPR number",
)
