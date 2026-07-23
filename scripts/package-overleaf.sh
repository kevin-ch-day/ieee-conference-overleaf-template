#!/usr/bin/env bash
# Create a clean Overleaf-ready ZIP with main.tex at the archive root.
set -euo pipefail

ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
cd "$ROOT"

if ! command -v zip >/dev/null 2>&1; then
  echo "error: zip is required to create the Overleaf package" >&2
  exit 1
fi
if ! command -v unzip >/dev/null 2>&1; then
  echo "error: unzip is required to verify the Overleaf package" >&2
  exit 1
fi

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
  commands.tex
  references.bib
  latexmkrc
  README.md
  LICENSE
  CHANGELOG.md
  config
  preliminary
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

# Normalize permissions on LaTeX sources (class copied executable from some kits).
find "$STAGE" -type f \( -name '*.cls' -o -name '*.tex' -o -name '*.bib' -o -name '*.md' -o -name latexmkrc \) -exec chmod a-x {} +
find "$STAGE/scripts" -type f -name '*.sh' -exec chmod a+x {} + 2>/dev/null || true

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

REQUIRED=(
  main.tex
  IEEEtran.cls
  commands.tex
  references.bib
  preliminary/00-title.tex
  preliminary/01-authors.tex
  preliminary/02-abstract.tex
  preliminary/03-keywords.tex
  sections/05-discussion.tex
  sections/06-conclusion.tex
)
FORBIDDEN=(
  metadata.tex
  preliminary/01-abstract.tex
  preliminary/02-keywords.tex
  sections/00-abstract.tex
  sections/06-limitations.tex
  sections/07-conclusion.tex
)
echo
echo "Verifying required archive members:"
# Read the full member list first. Piping unzip directly to grep -q can SIGPIPE
# under `set -o pipefail` when grep exits early on a match.
mapfile -t ZIP_MEMBERS < <(unzip -Z1 "$ZIP_PATH")
for req in "${REQUIRED[@]}"; do
  found=0
  for member in "${ZIP_MEMBERS[@]}"; do
    if [[ "$member" == "$req" ]]; then
      found=1
      break
    fi
  done
  if [[ "$found" -eq 1 ]]; then
    echo "  OK  $req"
  else
    echo "  MISSING  $req" >&2
    exit 1
  fi
done

echo
echo "Verifying obsolete paths are absent:"
for bad in "${FORBIDDEN[@]}"; do
  found=0
  for member in "${ZIP_MEMBERS[@]}"; do
    if [[ "$member" == "$bad" ]]; then
      found=1
      break
    fi
  done
  if [[ "$found" -eq 0 ]]; then
    echo "  OK  absent $bad"
  else
    echo "  UNEXPECTED  $bad" >&2
    exit 1
  fi
done

echo
echo "Verifying main.tex inputs match packaged preliminary files:"
for needle in \
  'preliminary/00-title' \
  'preliminary/01-authors' \
  'preliminary/02-abstract' \
  'preliminary/03-keywords'
do
  if grep -Fq "\\input{${needle}}" main.tex; then
    echo "  OK  main.tex inputs ${needle}"
  else
    echo "  MISSING input  ${needle}" >&2
    exit 1
  fi
done
if grep -Fq '\input{metadata}' main.tex; then
  echo "  UNEXPECTED  main.tex still inputs metadata" >&2
  exit 1
fi

rm -rf "$STAGE"
echo "Overleaf package ready: $ZIP_PATH"
