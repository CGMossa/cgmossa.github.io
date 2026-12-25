set shell := ["bash", "-cu"]
set dotenv-filename := "versions.env"
set dotenv-load

default:
    @just --list

# Live-reload dev server at http://127.0.0.1:1111
serve: cv-pdf
    zola serve --extra-watch-path data

# Build the PDFs and the site into public/
build: cv-pdf
    zola build

# Build the two CV PDFs from data/cv.toml: software (cv.pdf) and academic (cv-academic.pdf)
cv-pdf:
    typst compile --root . --ignore-system-fonts --font-path fonts cv/software.typ static/cv.pdf
    typst compile --root . --ignore-system-fonts --font-path fonts cv/academic.typ static/cv-academic.pdf

# Run before you push: tool versions, the PDFs, templates and internal links
check: versions cv-pdf
    zola check --skip-external-links

# Try the external links. Publishers often answer 403 to scripts, so open those yourself.
links:
    zola check
    @echo "Links in data/ that did not answer 200:"
    @grep -ohE 'https?://[^") ]+' data/*.toml | sort -u | xargs -P 8 -I{} curl -sL -o /dev/null -m 20 -w '%{http_code} {}\n' {} | grep -v '^200' || echo none

# Compare your Zola and Typst with the versions CI uses
versions:
    #!/usr/bin/env bash
    ok=true
    compare() {
      if [[ "$2" != "$3" ]]; then
        echo "$1: you have $2, CI uses $3"
        ok=false
      fi
    }
    compare zola "$(zola --version | cut -d' ' -f2)" "$ZOLA_VERSION"
    compare typst "$(typst --version | cut -d' ' -f2)" "$TYPST_VERSION"
    if ! $ok; then
      echo "Run 'just build'. If the site still looks right, put your version in versions.env."
      exit 1
    fi

markdownlint:
    npx --yes markdownlint-cli@0.45.0 "content/**/*.md"

# Start a post: just new-blog my-slug "My title"
new-blog slug title:
    #!/usr/bin/env bash
    set -euo pipefail
    file="content/blog/{{ slug }}.md"
    [[ ! -e "$file" ]] || { echo "$file already exists" >&2; exit 1; }
    title={{ quote(title) }}
    printf '+++\ntitle = "%s"\ndate = %s\ndescription = ""\ndraft = true\n+++\n\n' "${title//\"/\\\"}" "$(date +%F)" > "$file"
    echo "Created $file"
