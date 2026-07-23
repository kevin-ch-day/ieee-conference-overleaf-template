#!/usr/bin/env bash
# Build the IEEE conference template with pdfLaTeX (via latexmk when available).
set -euo pipefail

ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
cd "$ROOT"

PDF_PATH="${ROOT}/main.pdf"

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
  if grep -q '\\bibliography{' main.tex \
     && { grep -q '\\cite{' sections/*.tex main.tex 2>/dev/null \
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
