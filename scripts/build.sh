#!/usr/bin/env bash
# Build the IEEE conference template with pdfLaTeX (via latexmk when available).
set -euo pipefail

ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
cd "$ROOT"

PDF_PATH="${ROOT}/main.pdf"

REQUIRED_PRELIM=(
  preliminary/00-title.tex
  preliminary/01-authors.tex
  preliminary/02-abstract.tex
  preliminary/03-keywords.tex
)
for prelim in "${REQUIRED_PRELIM[@]}"; do
  if [[ ! -f "$prelim" ]]; then
    echo "error: missing required front-matter file: $prelim" >&2
    exit 1
  fi
done
for needle in \
  'preliminary/00-title' \
  'preliminary/01-authors' \
  'preliminary/02-abstract' \
  'preliminary/03-keywords'
do
  if ! grep -Fq "\\input{${needle}}" main.tex; then
    echo "error: main.tex must \\input{${needle}}" >&2
    exit 1
  fi
done
if grep -Fq '\input{metadata}' main.tex; then
  echo "error: main.tex still references removed metadata.tex" >&2
  exit 1
fi

if command -v latexmk >/dev/null 2>&1; then
  echo "Using latexmk -pdf main.tex"
  latexmk -pdf main.tex
else
  echo "latexmk not found; using pdflatex fallback"
  if ! command -v pdflatex >/dev/null 2>&1; then
    echo "error: pdflatex is required" >&2
    exit 1
  fi

  pdflatex -interaction=nonstopmode -file-line-error main.tex

  # Run BibTeX when the document uses a bibliography and either citations or
  # BibTeX entries are present. Do not swallow BibTeX failures.
  shopt -s nullglob
  cite_files=(main.tex sections/*.tex preliminary/*.tex)
  shopt -u nullglob
  if grep -q '\\bibliography{' main.tex \
     && { grep -q '\\cite{' "${cite_files[@]}" 2>/dev/null \
          || grep -qE '^[[:space:]]*@' references.bib 2>/dev/null; }; then
    if ! command -v bibtex >/dev/null 2>&1; then
      echo "error: bibtex is required for the bibliography" >&2
      exit 1
    fi
    bibtex main
  fi

  pdflatex -interaction=nonstopmode -file-line-error main.tex
  pdflatex -interaction=nonstopmode -file-line-error main.tex
fi

if [[ ! -f "$PDF_PATH" ]]; then
  echo "error: expected PDF not found: $PDF_PATH" >&2
  exit 1
fi

echo "Build succeeded: $PDF_PATH"
