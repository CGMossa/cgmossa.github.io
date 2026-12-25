# CLAUDE.md

Mossa Merhi Reimert's personal website. Read `README.md` first: it has the commands and says which file holds what.

## How it fits together

- `data/cv.toml` is the only place CV facts live. `templates/cv.html` and `cv.typ` both read it. Never put CV text in either of them.
- Text fields in `data/cv.toml` take links, bold, italic, and code. `cv.typ` has its own small parser for those (`md`), so nothing else works in the PDF.
- `data/projects.toml` holds the project cards. Entries with a `short` text are on the front page too.
- `cv.typ` fails to compile if the CV is over two pages or if the data contains something shaped like a CPR number.
- Zola 0.23 has no shortcodes. Reusable markup is a Tera 2 component, as in `templates/cv.html`.
- The Blog link appears once `content/blog/` has a published post.
- Links and assets within the site are root-relative (`/cv/`), because two domains serve the same pages. Keep `get_url` for what must be absolute, like the `og:` tags.
- The PDF uses DejaVu Sans from `fonts/`, so it is the same on every machine and CI installs no fonts.
- `versions.env` pins Zola and Typst for CI. Change it when the local versions move.
- `public/` is build output. Don't edit it. To test a build, use `zola build --output-dir <somewhere else>`.

## Writing

- Plain first person, in Mossa's voice. Say the specific thing: "how African swine fever spreads between wild boar and domestic pigs", not "applied modelling across domains".
- Keep the personal lines (vibe coding, the kids, the keyboards, the angry avatar). Earlier rewrites polished them away, and Mossa found the result too sanitised.
- No em-dashes.
- Don't add claims. Mossa's role in extendr is "core maintainer": the repository dates from April 2020, and Mossa joined that autumn.

## Leave alone

- The layout: sticky header, hero with buttons, project cards, and on the CV the contents list at the side, the blue bar along each entry, and the skill chips. The same goes for the PDF: teal headings with a line, dates on the right, DejaVu Sans, chips. Both were redesigned once and Mossa wanted them back. Improve details, but don't replace them unasked.
- `ministats.dev` is a real domain. Netlify proxies it to GitHub Pages (`netlify.toml`), and it is the site link in the PDF. `base_url` stays `https://cgmossa.github.io`.
- The arXiv link in `data/cv.toml` points at v2 on purpose. Later versions have a different title and author list.
