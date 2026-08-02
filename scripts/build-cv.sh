#!/usr/bin/env bash
set -euo pipefail

build_dir=".build"
source_markdown="content/cv/_index.md"
typst_source="cv.typ"
output_pdf="static/cv.pdf"
max_pages="${CV_MAX_PAGES:-2}"

for required_command in pandoc typst pdfinfo pdftotext; do
  if ! command -v "$required_command" >/dev/null 2>&1; then
    printf 'Required command not found: %s\n' "$required_command" >&2
    exit 1
  fi
done

mkdir -p "$build_dir"

# Pandoc does not understand Zola's TOML frontmatter. Margin photographs are
# web-only and are removed before Pandoc parses the document.
sed -e '/^+++$/,/^+++$/d' \
    -e '/<figure class="cv-margin-photo"/,/<\/figure>/d' \
    "$source_markdown" > "$build_dir/cv.md"

if grep -Eq '[0-9]{6}-[0-9]{4}' "$build_dir/cv.md"; then
  printf 'Refusing to build: the CV source contains a CPR-like number.\n' >&2
  exit 1
fi

pandoc "$build_dir/cv.md" -o "$typst_source" -t typst \
  --template=templates/pandoc-cv.typ \
  --lua-filter=scripts/cv-shortcodes.lua \
  --from=markdown-smart \
  --standalone --wrap=none \
  -V author="Mossa Merhi Reimert" \
  -V location="Copenhagen, Denmark" \
  -V email="mossa@a2-ai.com" \
  -V phone="+45 25 71 13 42" \
  -V phone-url="tel:+4525711342" \
  -V github="github.com/cgmossa" \
  -V linkedin="linkedin.com/in/cgmossa" \
  -V personal-site="cgmossa.github.io" \
  -V orcid="0009-0007-9297-1523" \
  -V avatar="/static/images/mossa-avatar-normal.png"

typst compile --root . "$typst_source" "$output_pdf"

page_count="$(pdfinfo "$output_pdf" | awk '/^Pages:/ { print $2 }')"
if [[ ! "$page_count" =~ ^[0-9]+$ ]]; then
  printf 'Could not determine CV page count.\n' >&2
  exit 1
fi
if (( page_count > max_pages )); then
  printf 'CV is %s pages; maximum allowed is %s.\n' "$page_count" "$max_pages" >&2
  exit 1
fi

pdf_text="$(pdftotext -layout "$output_pdf" -)"
if grep -Eq '[0-9]{6}-[0-9]{4}' <<< "$pdf_text"; then
  printf 'Refusing to keep PDF: rendered output contains a CPR-like number.\n' >&2
  exit 1
fi

final_page_chars="$(pdftotext -f "$page_count" -l "$page_count" "$output_pdf" - | tr -d '[:space:]' | wc -c | tr -d ' ')"
if (( final_page_chars < 500 )); then
  printf 'CV final page is nearly empty (%s non-whitespace characters).\n' "$final_page_chars" >&2
  exit 1
fi

printf '%s, %s pages, %s\n' \
  "$output_pdf" \
  "$page_count" \
  "$(du -h "$output_pdf" | cut -f1 | tr -d ' ')"
