# ieee-conference-overleaf-template

Reusable **IEEE conference** LaTeX template for local pdfLaTeX builds and
direct Overleaf ZIP upload.

**Repository:** [https://github.com/kevin-ch-day/ieee-conference-overleaf-template](https://github.com/kevin-ch-day/ieee-conference-overleaf-template)

> Always compare this reusable project against the official author kit supplied by the target conference. Conference-specific instructions override this generic template.

This project provides an IEEE conference starting point. It does **not**
guarantee compliance with every IEEE conference’s formatting, margin, page
limit, anonymization, or submission-portal rules.

## Purpose

- Maintain a clean IEEE conference paper skeleton in GitHub
- Clone it for future IEEE conference submissions
- Upload a packaged ZIP to Overleaf
- Compile locally with standard TeX Live / MiKTeX tooling
- Adapt manually when a specific conference kit requires changes

This template targets **IEEE conference** mode only (`IEEEtran` with the
`conference` option). It is not an ACM, Springer, or USENIX template.

## Source-template origin

Constructed by auditing a supplied IEEE conference example author kit (and its
ZIP archive), then removing conference-specific sample text and tutorial prose.
See `docs/SOURCE_AUDIT.md` for filenames, checksums, and removed content.

The bundled `IEEEtran.cls` is **IEEEtran V1.8b (2015/08/26)**, copied unchanged
from the author kit (third-party; LPPL). Conference-specific margin tweaks from
that kit are documented but **not enabled** in the active template.

## Repository structure

```text
main.tex                 # Assembles the paper
IEEEtran.cls             # Third-party class (do not reformat)
preliminary/
├── 00-title.tex         # Paper title and optional title footnote
├── 01-authors.tex       # Authors, affiliations, emails, ORCIDs
├── 02-abstract.tex      # Abstract
└── 03-keywords.tex      # IEEE index terms / keywords
commands.tex             # User macros
references.bib           # BibTeX database
config/preamble.tex      # Packages and conservative settings
sections/
├── 01-introduction.tex
├── 02-background.tex
├── 03-methodology.tex
├── 04-results.tex
├── 05-discussion.tex   # includes Limitations subsection
└── 06-conclusion.tex
figures/                 # Image assets
tables/                  # Optional table notes/snippets
examples/                # Figure, table, equation, author examples
docs/                    # Audit, Overleaf, adaptation guides
scripts/                 # build, clean, Overleaf packaging
tests/smoke-test.tex     # Independent compile check
latexmkrc                # pdfLaTeX latexmk config
```

Title and author definitions are loaded before `\maketitle`. The abstract and
keywords are inserted afterward.

## Local build

Requirements: `pdflatex`, and preferably `latexmk` and `bibtex` (TeX Live).

```bash
./scripts/build.sh
```

Or:

```bash
latexmk -pdf main.tex
```

Clean artifacts:

```bash
./scripts/clean.sh
```

## Overleaf upload

```bash
./scripts/package-overleaf.sh
```

Then upload `dist/ieee-conference-overleaf-template.zip` as a new Overleaf
project. Set the main document to `main.tex` and the compiler to **pdfLaTeX**.
Full steps: `docs/OVERLEAF_SETUP.md`.

## Files users normally edit

| File / path | Purpose |
| --- | --- |
| `preliminary/00-title.tex` | Paper title and optional title footnote |
| `preliminary/01-authors.tex` | Authors, affiliations, emails, and optional ORCIDs |
| `preliminary/02-abstract.tex` | Paper abstract |
| `preliminary/03-keywords.tex` | IEEE index terms or keywords |
| `sections/*.tex` | Numbered paper body |
| `references.bib` | Verified BibTeX records |
| `commands.tex` | Paper-specific macros |
| `figures/` | Image files |
| `config/preamble.tex` | Extra packages (add sparingly) |

## Files users should not edit

| File | Reason |
| --- | --- |
| `IEEEtran.cls` | Third-party class; replace only with an official kit copy |
| `LICENSE` | Project license for this repository’s original content |
| Generated `*.aux`, `*.log`, `*.pdf`, … | Build outputs (ignored by git) |

## How to change the title and authors

Edit the title in `preliminary/00-title.tex`. Edit authors and affiliations in
`preliminary/01-authors.tex`. Both files are loaded before `\maketitle`.
Additional author-block patterns (one author, shared affiliations, six authors,
anonymous review, …) are in `examples/author-layouts.tex`.

## How to add sections

Preliminary material (title, authors, abstract, keywords) belongs in
`preliminary/`. The abstract is front matter, not a numbered body section.

Limitations and threats to validity belong as the final subsection of
`sections/05-discussion.tex`, not as a standalone section. Methodology may
still note study-design scope when those choices are introduced.

For numbered body content:

1. Create `sections/0N-name.tex` with a `\section{...}` and `\label{...}`.
2. `\input{sections/0N-name}` from `main.tex` in the desired order.

## How to add figures

1. Place the image under `figures/` (relative path only).
2. Use a `figure` or `figure*` float; caption below; label after caption.
3. Cite with `Fig.~\ref{...}`.

See `examples/figure-example.tex` and `figures/README.md`.

## How to add tables

1. Prefer `booktabs` tables in a section file or `table` / `table*` float.
2. Caption above; label after caption; cite with `Table~\ref{...}`.

See `examples/table-example.tex`.

## How to add verified references

1. Add authoritative BibTeX entries to `references.bib`.
2. Cite with `\cite{key}` from section files (keep at least one citation while
   `\bibliography{references}` remains active).
3. Recompile (`latexmk` or pdflatex → bibtex → pdflatex → pdflatex).

Do not invent DOIs, author lists, or venues.

With IEEEtran, an active bibliography and **zero** citations yields an empty
reference list and a LaTeX `missing \item` error. Either keep a citation or
temporarily comment out `\bibliographystyle` / `\bibliography` in `main.tex`.
The starter cite to the IEEEtran HOWTO in the Introduction exists only to keep
the default project compiling; remove it when you add real references.

## Anonymous review copies

Manually replace identifying author blocks, emails, ORCIDs, acknowledgments,
and self-revealing text as required by the conference. Example patterns are
commented in `examples/author-layouts.tex`. This repository does not ship a
large conditional anonymization system.

## Camera-ready copies

Restore full author information, add any required copyright or publication
identification text from the author kit, and verify page limits and PDF eXpress
settings when applicable.

## Package for Overleaf

```bash
./scripts/package-overleaf.sh
```

Produces `dist/ieee-conference-overleaf-template.zip` with `main.tex` and
`IEEEtran.cls` at the ZIP root.

## Conference adaptation

See `docs/CONFERENCE_ADAPTATION.md` for a checklist (class version, margins,
page limits, EDAS, PDF eXpress, anonymization, and more).

Apply conference-specific changes manually and document them. Do not silently
embed one conference’s margin hacks into the shared default.

## Licensing

- **This repository’s original files** (template structure, documentation, and
  scripts authored for this project) are under the MIT License in `LICENSE`.
- **`IEEEtran.cls`** is third-party material governed by its own embedded
  LaTeX Project Public License (LPPL) terms and copyright notices. This
  repository’s MIT license does **not** claim ownership of `IEEEtran.cls`.
  Do not reformat it, strip its headers, or claim authorship over it.
- **`IEEEtran_HOWTO.pdf`** from the upstream author kit is also third-party
  documentation and is **not** bundled in this repository.

## Smoke test

```bash
latexmk -pdf -outdir=tests tests/smoke-test.tex
```

## Further documentation

- `docs/SOURCE_AUDIT.md` — what was inspected and what was removed
- `docs/OVERLEAF_SETUP.md` — upload and compile on Overleaf
- `docs/CONFERENCE_ADAPTATION.md` — adapting to a specific IEEE conference
- `BUILD_REPORT.md` — validation record for the template construction
- `CHANGELOG.md` — project history
