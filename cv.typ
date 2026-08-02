// Pandoc typst template for the CV.
//
// Source: content/cv/_index.md -> pandoc --template=pandoc-cv.typ -> typst
// Do not edit the generated .typ file directly; edit the markdown and
// rebuild via `just cv-pdf`.


#let cv-font = "DejaVu Sans"
#let cv-accent = rgb("1f6f78")
#let cv-link = rgb("6f42c1")
#let cv-muted = rgb("57606a")
#let cv-border = rgb("d0d7de")

#let skill-chip(name) = box(
  fill: rgb("f6f8fa"),
  stroke: 0.45pt + cv-border,
  inset: (x: 6pt, y: 3pt),
  radius: 4pt,
  outset: (y: 1.8pt),
)[#name]

#set page(
  paper: "a4",
  margin: (x: 0.58in, y: 0.54in),
  numbering: "1 / 1",
  number-align: right,
)
#set document(author: "Mossa Merhi Reimert", title: "Mossa Merhi Reimert")
#set smartquote(enabled: false)
#set text(size: 10.25pt, font: cv-font, lang: "en", ligatures: false)
#set par(justify: true, leading: 0.54em)
#set list(indent: 0.72em, body-indent: 0.36em, spacing: 0.32em)

#show link: set text(fill: cv-link)
#show strong: set text(weight: 700)

#show heading.where(level: 2): it => block(above: 0.7em, below: 0.32em)[
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.7em,
    align: horizon,
    [#text(size: 10.5pt, weight: 500, fill: cv-accent)[#smallcaps(it.body)]],
    [#line(length: 100%, stroke: 0.65pt + cv-border)],
  )
]

#show heading.where(level: 3): it => block(above: 0.58em, below: 0.16em)[
  #text(size: 10.45pt, weight: 500, fill: cv-accent)[#it.body]
]

#let field(value) = {
  if value == none or value == "" { [] } else { value }
}

#let has-field(value) = value != none and value != ""

#let contact-item(value, prefix: none, url: none) = {
  if value == none or value == "" {
    none
  } else if url == none or url == "" {
    value
  } else if prefix == none {
    link(url)[#value]
  } else {
    link(url)[#prefix#value]
  }
}

#let contact-icon(path) = box(
  width: 0.9em,
  height: 0.9em,
  baseline: 16%,
  image(path, width: 0.9em, height: 0.9em),
)

#let contact-with-icon(path, body) = box[
  #contact-icon(path)#h(0.22em)#body
]

#let entry(title: none, dates: none, company: none, location: none) = block(
  above: 0.52em,
  below: 0.12em,
)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    align: (left, right + top),
    [
      #if has-field(title) [
        #text(size: 10.6pt, weight: 500)[#title]
      ]
      #if has-field(company) or has-field(location) [
        #v(-0.8em)
        #text(size: 9.3pt, fill: cv-muted)[
          #if has-field(company) [#company]
          #if has-field(company) and has-field(location) [ #h(0.32em)·#h(0.32em) ]
          #if has-field(location) [#emph[#location]]
        ]
      ]
    ],
    [#if has-field(dates) [#text(size: 9.15pt, fill: cv-muted)[#dates]]],
  )
]

#let edu(
  institution: none,
  dates: none,
  degree: none,
  gpa: none,
  location: none,
  consistent: false,
) = entry(
  title: degree,
  dates: dates,
  company: institution,
  location: location,
)

#let work(
  title: none,
  dates: none,
  company: none,
  location: none,
) = entry(
  title: title,
  dates: dates,
  company: company,
  location: location,
)

#let generic-two-by-two(
  top-left: none,
  top-right: none,
  bottom-left: none,
  bottom-right: none,
) = entry(
  title: top-left,
  dates: top-right,
  company: bottom-left,
  location: bottom-right,
)

#let course-group(title, dates, body) = block(
  above: 0.42em,
  below: 0.15em,
)[
  #set par(leading: 0.5em, justify: true)
  #text(size: 8.4pt)[
    #text(weight: 500)[#title]
    #h(0.22em)#text(fill: cv-muted)[#dates]
    #h(0.38em)#text(fill: cv-muted)[#body]
  ]
]

#let link-icon(path, body) = box[
  #box(baseline: 16%, image(path, height: 0.85em))#h(0.22em)#body
]

#grid(
  columns: (1fr, auto),
  column-gutter: 1em,
  align: horizon,
  [
    #text(size: 21pt, weight: 500)[Mossa Merhi Reimert]
    #v(0.24em)
    #text(size: 8.35pt, fill: cv-muted)[
      #grid(
        columns: (auto, auto, auto, auto),
        column-gutter: 1em,
        row-gutter: 0.28em,
        align: left + horizon,
        contact-item([+45 25 71 13 42], url: "tel:+4525711342"),
        [Copenhagen, Denmark],
        contact-item(contact-with-icon("/static/icons/mail.svg", [#("mossa@a2-ai.com")]), url: "mailto:mossa@a2-ai.com"),
        contact-item([cgmossa.github.io], url: "https://cgmossa.github.io"),
        contact-item(contact-with-icon("/static/icons/github.svg", [GitHub]), url: "https://github.com/cgmossa"),
        contact-item(contact-with-icon("/static/icons/linkedin.svg", [LinkedIn]), url: "https://linkedin.com/in/cgmossa"),
        contact-item(
          contact-with-icon("/static/icons/orcid.svg", [ORCID]),
          url: "https://orcid.org/0009-0007-9297-1523",
        ),
        [],
      )
    ]
  ],
  [
    #box(
      clip: true,
      radius: 4em,
      stroke: 0.8pt + cv-border,
      fill: rgb("f6f8fa"),
      image("/static/images/mossa-avatar-normal.png", width: 6em),
    )
  ],
)
#v(0.4em)
#line(length: 100%, stroke: 0.65pt + cv-border)
#v(0.58em)

== Summary
<summary>
I am a Senior Scientific Software Engineer at #link("https://a2-ai.com")[A2-Ai], working where statistical modelling, research software, and product engineering meet. I founded and maintain #link("https://github.com/extendr/extendr")[extendr], the R/Rust bridge, and build open-source infrastructure that turns mathematical models and research prototypes into software other people can run, inspect, and extend. My background includes a PhD in Veterinary Epidemiology, an MSc in Statistics, and more than a decade of scientific computing, research, and teaching.

== Highlights
<highlights>

#[#set list(spacing: 0.7em)
- Founded and maintain extendr and related R/Rust package infrastructure
- Turn statistical and mathematical models into tested, maintainable
  software
- Combine probability, statistics, and scientific computing with
  practical engineering constraints
- Communicate across researchers, developers, students, and
  international collaborators
]
== Experience
<experience>

#block[#work(
  title: "Senior Scientific Software Engineer",
  dates: "2025–Present",
  company: "A2-Ai",
)]
- Design scientific software that turns statistical and mathematical models into maintainable product workflows
- Translate research prototypes into tested, documented systems across implementation, architecture, and cross-disciplinary collaboration

#block[#work(
  title: "Postdoctoral Researcher",
  dates: "2024–2025",
  company: "University of Copenhagen",
)]
- Specialised in computational modelling of disease spread, surveillance, and control in an economic context
- Developed modelling software and R packages for applied epidemiological research

#block[#work(
  title: "External Lecturer",
  dates: "Copenhagen · Spring 2025",
  company: "DIS Study Abroad",
)]
- Taught \"Artificial Neural Networks and Deep Learning\"

#block[#work(
  title: "Research Assistant",
  dates: "2021–2022",
  company: "University of Copenhagen",
)]
- Worked on the NordForsk-funded DigiVet project on facilitating registry data between authorities, stakeholders, and citizens
- Coordinated data requirements across multiple stakeholders and improved data quality in research workflows

#block[#work(
  title: "Data Scientist",
  dates: "2015–2016",
  company: "SHFT ApS",
)]
- Transformed inertial motion sensor data into KPIs describing running technique
- Worked with MATLAB, signal processing, sensor fusion, visualisation, and C\# / Xamarin

== Education
<education>

#block[#edu(
  institution: "University of Copenhagen",
  dates: "2019–2024",
  degree: "PhD in Veterinary Epidemiology",
)]
- Modelled the spread of African Swine Fever between wild boar and domestic pigs
- Worked on simulator-based inference, ordinary differential equations, and wildlife-livestock interface problems

#block[#edu(
  institution: "University of Copenhagen",
  dates: "2016–2018",
  degree: "MSc in Statistics",
)]
== Publications
<publications>
=== Peer-reviewed
<peer-reviewed>

#[#set list(spacing: 0.78em)
#set par(leading: 0.62em)
- #strong[Modelling PRRS transmission between pig herds in Denmark and
  prediction of interventions impact] (2025).
  #link("https://doi.org/10.1016/j.prevetmed.2025.106692")[doi:10.1016/j.prevetmed.2025.106692]
- #strong[Choice of landscape discretisation method affects the inferred
  rate of spread in wildlife disease spread models] (2025).
  #link("https://doi.org/10.1016/j.jtbi.2024.111963")[doi:10.1016/j.jtbi.2024.111963]
- #strong[extendr: Frictionless bindings for R and Rust] (2024).
  #link("https://doi.org/10.21105/joss.06394")[doi:10.21105/joss.06394]
]
== Research Software
<research-software>

#block[#work(
  title: "extendr",
  dates: "Core maintainer · 2020–Present",
  company: "github.com/extendr/extendr",
)]
Frictionless bindings between R and Rust. Core maintainer of the project and the wider tooling around the R-Rust bridge. Published in JOSS (#link("https://doi.org/10.21105/joss.06394")[doi:10.21105/joss.06394]) and supported by an R Consortium ISC grant for modern OOP tooling.

#block[#work(
  title: "miniextendr",
  dates: "Author · 2024–Present",
  company: "github.com/a2-ai/miniextendr",
)]
A Rust-R interoperability framework for building R packages with Rust backends. Includes ExternalPtr wrappers, ALTREP support, and CRAN-ready packaging.

#block[#work(
  title: "hexscape",
  dates: "Co-author",
  company: "R package",
)]
Spatial discretisation and anonymisation in R using CORINE land cover data. Companion to the submitted Preventive Veterinary Medicine manuscript.

== Grants
<grants>
- Accepted by the R Consortium Infrastructure Steering Committee (ISC) for #strong[\"extendr: Modern OOP tools\"] (2025), covering the `vctrs/S3 Support` and `S7 Support` milestones

== Conferences
<conferences>

#grid(
  columns: 1,
  gutter: 1em,
  [

#block[#work(
  title: "Cascadia R Conf 2025",
  dates: "Portland, OR · 20 June 2025",
  company: "cascadiarconf.org",
)]
Co-authored
#link("https://josiahparry.github.io/2025-cascadia-rust-for-r-devs/")[workshop material]
with Josiah Parry for two workshops:
\"#link("https://cascadiarconf.org/2025/workshop/rust1/")[Intro to Rust for R Developers]\"
and
\"#link("https://cascadiarconf.org/2025/workshop/rust2/")[Building Rust based R Packages]\"
using extendr.
  ],
  [

#block[#work(
  title: "Scientific Computing in Rust 2024",
  dates: "18 July 2024 · Online",
  company: "scientificcomputing.rs",
)]
Talk: \"extendr: Frictionless bindings for R and Rust.\" Live and online
presentation (10 min). Hosted by organisers from University College
London (UK) and University of Colorado Boulder (USA).
  ],
  [

#block[#work(
  title: "GeoVet 2023",
  dates: "20 September 2023",
  company: "Silvi Marina, Teramo, Italy",
)]
Senior oral presentation (20 min + 5 min discussion): \"Choice of
Landscape Discretisation Affects the Rate of Spread in Wildlife Disease
Models.\" International Conference of Spatial Epidemiology,
Geostatistics and GIS applied to animal health, public health, and food
safety.
  ],
)
== External Roles
<external-roles>
- Partner-sponsored developer at A2-Ai in the RSMF-backed project #link("https://blog.r-project.org/2025/12/17/rsmf-enabling-the-next-generation-of-contributors-to-r/")[Enabling the Next Generation of Contributors to R]

== Awards
<awards>
- Member of the winning team at Aarhus\' COVID-19 Datathon (2021), a weekend-long data-analysis challenge hosted jointly by MIT, Imperial College London, and Aarhus University

== Skills
<skills>

#skill-chip("R") #h(0.4em) #skill-chip("Rust") #h(0.4em) #skill-chip("Foreign Function Interface (FFI)") #h(0.4em) #skill-chip("Git & GitHub Actions") #h(0.4em) #skill-chip("MATLAB") #h(0.4em) #skill-chip("Python") #h(0.4em) #skill-chip("PyTorch") #h(0.4em) #skill-chip("C#") #h(0.4em) #skill-chip("C / C++") #h(0.4em) #skill-chip("Bash") #h(0.4em) #skill-chip("Typst") #h(0.4em) #skill-chip("Statistical modelling") #h(0.4em) #skill-chip("Scientific computing") #h(0.4em) #skill-chip("Technical teaching")
