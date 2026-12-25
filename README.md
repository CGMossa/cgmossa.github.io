# cgmossa.github.io

My website. It is built with [Zola](https://www.getzola.org/), and the PDFs of my CV with [Typst](https://typst.app). A push to `main` puts it on <https://cgmossa.github.io>, which <https://ministats.dev> proxies.

```sh
just serve     # look at it on http://127.0.0.1:1111 while you edit
just check     # before you push
just links     # try the external links too
```

## Where to change things

| To change | Edit |
|---|---|
| The CV, both the page and the PDFs | `data/cv.toml` |
| The front page | `content/_index.md` |
| Projects | `data/projects.toml` |
| How the CV page looks | `templates/cv.html` |
| How the PDFs look | `cv/software.typ`, `cv/academic.typ`, and what they share in `cv/common.typ` |
| The contents list next to the CV | `templates/cv.html` |
| Colours and layout | `sass/style.scss` |

There are two PDFs: `/cv.pdf` for software jobs, which has to fit on two pages, and `/cv-academic.pdf`, which can be as long as it likes. The website shows every entry, and an entry is in both PDFs unless it has one of these:

| In `data/cv.toml` | Where the entry shows up |
|---|---|
| `pdf = "software"` | the website and the software PDF |
| `pdf = "academic"` | the website and the academic PDF |
| `pdf = false` | the website only |

## Writing a post

```sh
just new-blog my-slug "My title"
zola serve --drafts
```

Remove `draft = true` when it is done. The Blog link in the menu and the feed show up with the first published post.

## Updating Zola and Typst

Homebrew updates both on its own, and a new Zola can break the templates. `just check` tells you when your versions differ from the ones in `versions.env`, which is what CI installs. Build with the new version, look at the site, and put the new number in that file.
