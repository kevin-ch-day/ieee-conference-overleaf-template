# Build Report

## Date and environment

| Item | Value |
| --- | --- |
| Final audit date (UTC) | 2026-07-23T02:38:38Z |
| Host OS | Linux fedora 7.1.4-100.fc43.x86_64 |
| pdfLaTeX | pdfTeX 3.141592653-2.6-1.40.25 (TeX Live 2023) |
| latexmk | 4.88 (9 March 2026) |
| BibTeX | 0.99d (TeX Live 2023) |

## Repository

| Item | Value |
| --- | --- |
| Path | `/home/secadmin/Laughlin/GitHub/ieee-conference-overleaf-template` |
| Branch | `main` |
| Starting commit | `c09101a Initial commit` |
| Starting working-tree state | Tracked `LICENSE` + minimal `README.md` only; no unexpected dirty files |

## Hostile pre-commit audit

### Commands executed

```bash
git status --short
git diff -- README.md
git diff --stat
find . -maxdepth 3 -type f | sort

./scripts/clean.sh
./scripts/build.sh
latexmk -pdf -outdir=tests tests/smoke-test.tex

./scripts/package-overleaf.sh
rm -rf /tmp/ieee-overleaf-audit
mkdir -p /tmp/ieee-overleaf-audit
unzip -q dist/ieee-conference-overleaf-template.zip -d /tmp/ieee-overleaf-audit
cd /tmp/ieee-overleaf-audit && latexmk -pdf main.tex

sha256sum \
  /home/secadmin/Downloads/IEEE-CARS-2026-LaTeX-v3/IEEEtran.cls \
  ./IEEEtran.cls
cmp -s \
  /home/secadmin/Downloads/IEEE-CARS-2026-LaTeX-v3/IEEEtran.cls \
  ./IEEEtran.cls

grep -RInE \
  'IEEE-CARS|CARS 2026|Conference Paper Title|fig1\.png|addtolength.*topmargin|addtolength.*textheight|usepackage\{geometry\}|usepackage\{caption\}|usepackage\{subcaption\}|usepackage\{titlesec\}|usepackage\{setspace\}|usepackage\{minted\}|/home/secadmin/' \
  --include='*.tex' --include='*.bib' --include='*.cls' .
```

### Defects found and fixed during audit

1. **Commented margin-adjustment lines in `config/preamble.tex`** matched the prohibited-content grep. Removed those commented commands from the active preamble; documentation remains in `docs/SOURCE_AUDIT.md` and `docs/CONFERENCE_ADAPTATION.md`.
2. **Absolute local paths in packaged `docs/SOURCE_AUDIT.md`** would have violated the ZIP absolute-path rule. Rewrote source-location rows to describe the kit without embedding `/home/secadmin/...` paths.
3. **Licensing clarity:** appended an explicit third-party notice to `LICENSE` and strengthened the README licensing section so the MIT grant does not appear to claim ownership of `IEEEtran.cls` or `IEEEtran_HOWTO.pdf`.

### Artifact / source-control checks

- Generated files (`main.pdf`, `tests/smoke-test.pdf`, `*.aux`, `*.log`, `*.bbl`, `*.blg`, `*.fls`, `*.fdb_latexmk`, `*.synctex.gz`) are covered by `.gitignore`.
- `dist/` is gitignored; the Overleaf ZIP is **not** versioned.
- After `./scripts/clean.sh`, no generated PDFs remain in the working tree intended for commit.
- `git check-ignore` confirmed ignore rules for PDFs, aux files, and `dist/`.

### Production build

- **Result:** success (`./scripts/build.sh`)
- **Output:** `main.pdf` (1 page) before final clean
- Final logs: no LaTeX errors, undefined references/citations, missing files, multiply-defined labels, serious overfull boxes, absolute paths, or shell-escape requirements

### Smoke test

- **Result:** success (`latexmk -pdf -outdir=tests tests/smoke-test.tex`)
- **Output:** `tests/smoke-test.pdf` (1 page) before final clean
- Final logs clean for the same failure classes listed above

### Overleaf ZIP validation

| Check | Result |
| --- | --- |
| ZIP path | `dist/ieee-conference-overleaf-template.zip` (ignored by git) |
| `main.tex` at ZIP root | Yes |
| `IEEEtran.cls` at ZIP root | Yes |
| Required root companions | `metadata.tex`, `commands.tex`, `references.bib` present |
| Inputs referenced by `main.tex` | Included (`config/`, `commands.tex`, `metadata.tex`, `sections/`, `references.bib`, `IEEEtran.cls`) |
| `.git` data | Not included |
| Build artifacts / test outputs | Not included |
| `~/Downloads` source assets (`fig1.png`, sample PDF, HOWTO) | Not included |
| Absolute paths in packaged tree | None (`rg` over extracted ZIP tree clean) |
| Standalone compile outside repo (`/tmp/ieee-overleaf-audit`) | Success; does not depend on repository-only paths |

Complete ZIP member list (37 entries including directories):

```text
CHANGELOG.md
commands.tex
config/
config/preamble.tex
docs/
docs/CONFERENCE_ADAPTATION.md
docs/OVERLEAF_SETUP.md
docs/SOURCE_AUDIT.md
examples/
examples/author-layouts.tex
examples/equation-example.tex
examples/figure-example.tex
examples/table-example.tex
figures/
figures/README.md
IEEEtran.cls
latexmkrc
LICENSE
main.tex
metadata.tex
README.md
references.bib
scripts/
scripts/build.sh
scripts/clean.sh
scripts/package-overleaf.sh
sections/
sections/00-abstract.tex
sections/01-introduction.tex
sections/02-background.tex
sections/03-methodology.tex
sections/04-results.tex
sections/05-discussion.tex
sections/06-limitations.tex
sections/07-conclusion.tex
tables/
tables/README.md
```

### IEEEtran.cls checksums (complete SHA-256)

| File | SHA-256 |
| --- | --- |
| `/home/secadmin/Downloads/IEEE-CARS-2026-LaTeX-v3/IEEEtran.cls` | `c972aca108fda004c3514d63658e02816da2e54d9a1451e870b9bd970e003f55` |
| `/home/secadmin/Laughlin/GitHub/ieee-conference-overleaf-template/IEEEtran.cls` | `c972aca108fda004c3514d63658e02816da2e54d9a1451e870b9bd970e003f55` |

`cmp` confirmed byte-for-byte identity. Class was not reformatted.

### Prohibited / conference-specific content scan

Active `*.tex` / `*.bib` / `*.cls` scan returned **no matches** for:

`IEEE-CARS`, `CARS 2026`, `Conference Paper Title`, `fig1.png`, margin `\addtolength` tweaks, or prohibited layout packages / `/home/secadmin/` paths.

Conference-source discussion remains only in documentation (`docs/SOURCE_AUDIT.md`, `docs/CONFERENCE_ADAPTATION.md`, this report).

### Bibliography review

`references.bib` contains a single verified `@manual` entry for Michael Shell’s IEEEtran HOWTO (V1.8b / 2015), matching the bundled class. No fabricated research papers, fake DOIs, or incomplete example entries.

### Placeholder paper review

- Title / authors / affiliations / emails are obvious placeholders (`Paper Title Goes Here`, `Author One`, `example.edu`)
- Section bodies are brief reusable placeholder guidance
- No fake experimental results, datasets, or unsupported research claims
- Compiled PDF is a short skeleton, not a completed research paper

### Script safety

| Script | Check | Result |
| --- | --- | --- |
| `clean.sh` | Does not delete docs PDFs or sources | Pass (probe `docs/should-not-delete.pdf` preserved) |
| `clean.sh` | Callable from outside repo | Pass |
| `build.sh` | Nonzero exit on compilation failure | Pass (exit `12` with forced undefined control sequence) |
| `build.sh` | Callable from repo; restores after failure test | Pass |
| `package-overleaf.sh` | No recursive `dist/` members in ZIP | Pass |
| `package-overleaf.sh` | Callable from outside repo | Pass |
| All scripts | Mode `0755` | Pass |

### Licensing review

- `LICENSE` remains MIT for this repository’s original content, with an added third-party notice stating that `IEEEtran.cls` is LPPL third-party material and that `IEEEtran_HOWTO.pdf` is not bundled/owned here.
- `README.md` licensing section matches that policy.

### Source Downloads untouched

Inspected only; not modified:

- `/home/secadmin/Downloads/IEEE-CARS-2026-LaTeX-v3`
- `/home/secadmin/Downloads/ieee_conference_latex_template.zip`

### Final Git state before commit

```text
 M LICENSE
 M README.md
?? .gitignore
?? BUILD_REPORT.md
?? CHANGELOG.md
?? IEEEtran.cls
?? commands.tex
?? config/
?? docs/
?? examples/
?? figures/
?? latexmkrc
?? main.tex
?? metadata.tex
?? references.bib
?? scripts/
?? sections/
?? tables/
?? tests/
```

Audit verdict: **all checks passed**. Proceeding to a single commit on `main` with message `Add reusable IEEE conference Overleaf template`. Generated PDFs, auxiliaries, and `dist/` are excluded from the commit.

---

## Preliminary front-matter migration (local, uncommitted)

Date (UTC): 2026-07-23

Starting point: clean `main` at `aaf8cd6` (prior bug fixes already committed). No destructive git operations used.

### Commands executed

```bash
./scripts/clean.sh
./scripts/build.sh
latexmk -pdf -outdir=tests tests/smoke-test.tex
./scripts/package-overleaf.sh
unzip -q dist/ieee-conference-overleaf-template.zip -d /tmp/ieee-prelim-zip
cd /tmp/ieee-prelim-zip && latexmk -pdf main.tex
sha256sum IEEEtran.cls
stat -c '%a %n' IEEEtran.cls
grep -RInF 'sections/00-abstract' . --exclude-dir=.git --exclude='*.pdf' --exclude='*.zip'
grep -n 'begin{IEEEkeywords}' main.tex
grep -n 'end{IEEEkeywords}' main.tex
```

### Results

| Check | Result |
| --- | --- |
| Production `./scripts/build.sh` | Success (`main.pdf`) |
| Smoke test | Success (`tests/smoke-test.pdf`) |
| Extracted ZIP compile | Success |
| Final logs (prod / smoke / ZIP) | No errors; no undefined refs/citations |
| `sections/00-abstract.tex` | Removed; absent from ZIP |
| Inline `IEEEkeywords` in `main.tex` | None |
| `main.tex` inputs `preliminary/{00-title,01-abstract,02-keywords}` | Present |
| PDF order | Title → authors → abstract → index terms → I. Introduction |
| ZIP members `preliminary/*.tex` | Verified present |
| `IEEEtran.cls` SHA-256 | `c972aca108fda004c3514d63658e02816da2e54d9a1451e870b9bd970e003f55` |
| `IEEEtran.cls` mode | `644` |
| Prior bug fixes preserved | minipage figures; no `bibtex \|\| true`; ZIP `mapfile` checks; smoke-test fixes |

Historical ZIP listings above that mention `sections/00-abstract.tex` describe the pre-migration tree and are superseded by this section.

---

## Authors into preliminary/ (local, uncommitted)

Date (UTC): 2026-07-23

Built on the previous uncommitted preliminary layout and committed fixes in `aaf8cd6`.

### Commands executed

```bash
./scripts/clean.sh
./scripts/build.sh
latexmk -pdf -outdir=tests tests/smoke-test.tex
./scripts/package-overleaf.sh
unzip -Z1 dist/ieee-conference-overleaf-template.zip
unzip -q dist/ieee-conference-overleaf-template.zip -d /tmp/ieee-auth-zip
cd /tmp/ieee-auth-zip && latexmk -pdf main.tex
sha256sum IEEEtran.cls
stat -c '%a %n' IEEEtran.cls
find preliminary -maxdepth 1 -type f -printf '%f\n' | sort
test ! -e metadata.tex
```

### Results

| Check | Result |
| --- | --- |
| Created `preliminary/01-authors.tex` | Yes |
| Renamed abstract → `02-abstract.tex` | Yes |
| Renamed keywords → `03-keywords.tex` | Yes |
| Deleted root `metadata.tex` | Yes |
| Production build | Success |
| Smoke test | Success (prior minipage / no orphan bst preserved) |
| Standalone ZIP compile | Success |
| PDF order | Title → authors → abstract → index terms → I. Introduction |
| Required ZIP members | All four `preliminary/*.tex` present |
| Forbidden ZIP members | `metadata.tex`, old preliminary names, `sections/00-abstract.tex` absent |
| `IEEEtran.cls` SHA-256 | `c972aca108fda004c3514d63658e02816da2e54d9a1451e870b9bd970e003f55` |
| `IEEEtran.cls` mode | `644` |
| Single active `\title` / `\author` / abstract / keywords | Confirmed in `preliminary/` only |

Historical report rows that still mention `metadata.tex` describe earlier repository states.

---

## High-ROI bug pass (local, uncommitted)

Date (UTC): 2026-07-23

### Issues found and fixed

1. **IEEEtran empty-bibliography footgun** — zero `\cite` with active `\bibliography` fails with `missing \item`. Documented in `README.md` and `references.bib`; kept starter HOWTO citation purpose explicit.
2. **`scripts/build.sh` citation scan** — fallback BibTeX trigger ignored `preliminary/*.tex`; now scans preliminary + sections with `nullglob`.
3. **Fragile front-matter wiring** — build and package now require the four `preliminary/` inputs in `main.tex` and reject leftover `\input{metadata}`.
4. **Outdated SOURCE_AUDIT design notes** — still claimed an empty `references.bib` / pre-preliminary layout; updated to match the current project.
5. **`algorithmic` comment** — clarified that the `algorithm` package is normally required as well.

### Validation re-run

- `./scripts/build.sh` success
- Missing `\input{preliminary/01-authors}` correctly fails build (exit 1)
- Smoke test success
- Overleaf ZIP membership + obsolete-path + main.tex input checks success
- Standalone ZIP compile success
- `IEEEtran.cls` SHA-256 `c972aca108fda004c3514d63658e02816da2e54d9a1451e870b9bd970e003f55`, mode `644`

---

## Limitations under Discussion (local, uncommitted)

Date (UTC): 2026-07-23

### Structural changes

- Deleted `sections/06-limitations.tex`
- Renamed `sections/07-conclusion.tex` → `sections/06-conclusion.tex`
- Added `\subsection{Limitations}` as the final subsection of
  `sections/05-discussion.tex`
- Updated `main.tex` body inputs to end with Discussion then Conclusion
- Updated packaging forbidden/required checks, README, Overleaf setup, and
  changelog

### Commands executed

```bash
./scripts/clean.sh
./scripts/build.sh
latexmk -pdf -outdir=tests tests/smoke-test.tex
./scripts/package-overleaf.sh
unzip -q dist/ieee-conference-overleaf-template.zip -d /tmp/ieee-lim-zip
cd /tmp/ieee-lim-zip && latexmk -pdf main.tex
grep -RInE '06-limitations|07-conclusion' . --exclude-dir=.git --exclude-dir=dist
find sections -maxdepth 1 -type f -printf '%f\n' | sort
```

### Results

| Check | Result |
| --- | --- |
| Production build | Success |
| Smoke test | Success |
| Standalone ZIP compile | Success |
| PDF section order | … → V. Discussion → A. Limitations → VI. Conclusion |
| Obsolete section files absent from ZIP | `06-limitations.tex`, `07-conclusion.tex` |
| Required `sections/05-discussion.tex` / `06-conclusion.tex` in ZIP | Present |
| `IEEEtran.cls` SHA-256 | `c972aca108fda004c3514d63658e02816da2e54d9a1451e870b9bd970e003f55` |
| `IEEEtran.cls` mode | `644` |

Historical BUILD_REPORT ZIP listings that still name `sections/06-limitations.tex` or `sections/07-conclusion.tex` describe earlier trees.
