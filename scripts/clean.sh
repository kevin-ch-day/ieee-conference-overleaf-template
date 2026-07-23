#!/usr/bin/env bash
# Remove generated LaTeX artifacts. Does not delete source or documentation.
set -euo pipefail

ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
cd "$ROOT"

EXTS=(aux bbl blg fdb_latexmk fls log out synctex.gz toc lof lot nav snm vrb bcf run.xml dvi ps xdv)

remove_in() {
  local dir="$1"
  local ext
  for ext in "${EXTS[@]}"; do
    find "$dir" -maxdepth 1 -type f -name "*.${ext}" -print -delete 2>/dev/null || true
  done
  # Synctex variants
  find "$dir" -maxdepth 1 -type f -name '*.synctex.gz' -print -delete 2>/dev/null || true
}

echo "Cleaning LaTeX artifacts under ${ROOT}"

# Root and common build directories (do not recurse into docs/ for PDFs).
remove_in "$ROOT"
remove_in "$ROOT/tests"
remove_in "$ROOT/sections"
remove_in "$ROOT/examples"
remove_in "$ROOT/config"

# Generated PDFs at repository root and tests only (never docs/).
find "$ROOT" -maxdepth 1 -type f -name '*.pdf' -print -delete 2>/dev/null || true
find "$ROOT/tests" -maxdepth 1 -type f -name '*.pdf' -print -delete 2>/dev/null || true

# latexmk leftover lists at root
rm -f "$ROOT/main.fdb_latexmk" "$ROOT/main.fls" 2>/dev/null || true

echo "Clean complete."
