set shell := ["bash", "-cu"]

default:
    @just --list

# Live-reload dev server at http://127.0.0.1:1111
serve:
    zola serve

# Build site to public/ (gitignored)
build:
    zola build

# Validate links and config without building
check:
    zola check

markdownlint:
    npx --yes markdownlint-cli@0.45.0 "content/**/*.md"

new-blog slug title='' description='':
    #!/usr/bin/env bash
    set -euo pipefail

    slug={{ quote(slug) }}
    post_title={{ quote(title) }}
    post_description={{ quote(description) }}

    if [[ ! "$slug" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
      echo "slug must contain lowercase letters, numbers, and single hyphens" >&2
      exit 1
    fi

    file="content/blog/${slug}.md"
    if [[ -e "$file" ]]; then
      echo "$file already exists" >&2
      exit 1
    fi

    if [[ -z "$post_title" ]]; then
      post_title="$(printf '%s' "$slug" | tr '-' ' ' | sed -E 's/(^|[[:space:]])([[:alpha:]])/\1\U\2/g')"
    fi

    post_date="$(date +%F)"
    toml_title="$(printf '%s' "$post_title" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g')"
    toml_description="$(printf '%s' "$post_description" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g')"

    printf '%s\n' \
      '+++' \
      "title = \"$toml_title\"" \
      "date = $post_date" \
      "description = \"$toml_description\"" \
      'draft = true' \
      '+++' \
      '' > "$file"

    printf 'Created %s\n' "$file"

# --- CV PDF ---

build_dir := ".build"

# Build static/cv.pdf from content/cv/_index.md via pandoc + typst.
# Requires: pandoc 3.x (with typst writer), typst.
cv-pdf:
    bash scripts/build-cv.sh

# Remove the generated PDF and intermediate cv.md output.
clean-cv-pdf:
    rm -rf {{build_dir}}
    rm -f static/cv.pdf
