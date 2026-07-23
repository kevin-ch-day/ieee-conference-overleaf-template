#!/usr/bin/env bash
# Create a clean Overleaf-ready ZIP with main.tex at the archive root.
set -euo pipefail

ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
cd "$ROOT"

OUT_DIR="${ROOT}/dist"
ZIP_NAME="ieee-conference-overleaf-template.zip"
ZIP_PATH="${OUT_DIR}/${ZIP_NAME}"
STAGE="${OUT_DIR}/.overleaf-stage"

rm -rf "$STAGE"
mkdir -p "$OUT_DIR" "$STAGE"

# Required and supporting project files (relative paths from repo root).
INCLUDE_PATHS=(
  main.tex
  IEEEtran.cls
  metadata.tex
  commands.tex
  references.bib
  latexmkrc
  README.md
  LICENSE
  CHANGELOG.md
  config
  sections
  figures
  tables
  examples
  docs
  scripts
)

for path in "${INCLUDE_PATHS[@]}"; do
  if [[ ! -e "$path" ]]; then
    echo "error: missing required path: $path" >&2
    exit 1
  fi
  cp -a "$path" "$STAGE/"
done

# Drop build artifacts and editor debris from the staged tree.
find "$STAGE" \( \
  -name '*.aux' -o -name '*.bbl' -o -name '*.blg' -o \
  -name '*.fdb_latexmk' -o -name '*.fls' -o -name '*.log' -o \
  -name '*.out' -o -name '*.synctex.gz' -o -name '*.toc' -o \
  -name '*.pdf' -o -name '*~' -o -name '.DS_Store' \
\) -type f -delete

# Exclude packaging/report/test material not needed on Overleaf.
rm -rf "$STAGE/tests" "$STAGE/dist" 2>/dev/null || true
rm -f "$STAGE/BUILD_REPORT.md" 2>/dev/null || true

# Ensure no nested .git is copied (should not exist under listed paths).
rm -rf "$STAGE/.git" 2>/dev/null || true

rm -f "$ZIP_PATH"
(
  cd "$STAGE"
  # Portable ZIP: store files at archive root (no parent folder wrapper).
  zip -r -q "$ZIP_PATH" .
)

echo "Created: $ZIP_PATH"
echo "ZIP contents:"
unzip -l "$ZIP_PATH"

REQUIRED=(main.tex IEEEtran.cls metadata.tex commands.tex references.bib)
echo
echo "Verifying required root entries:"
for req in "${REQUIRED[@]}"; do
  if unzip -l "$ZIP_PATH" | awk '{print $4}' | grep -qx "$req"; then
    echo "  OK  $req"
  else
    echo "  MISSING  $req" >&2
    exit 1
  fi
done

rm -rf "$STAGE"
echo "Overleaf package ready: $ZIP_PATH"
