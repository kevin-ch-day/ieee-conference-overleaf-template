# Changelog

All notable changes to this project are documented in this file.

## Unreleased

### Changed

- Moved limitations into a final `\subsection{Limitations}` under Discussion
  and removed the standalone `sections/06-limitations.tex` body section.
- Renumbered the conclusion to `sections/06-conclusion.tex`.
- Reorganized `preliminary/` into logical paper order: title, authors,
  abstract, and keywords (`00`–`03`).
- Moved author and affiliation definitions from root-level `metadata.tex`
  into `preliminary/01-authors.tex` and removed `metadata.tex`.
- Renumbered abstract and keywords to `preliminary/02-abstract.tex` and
  `preliminary/03-keywords.tex`.
- Earlier in this unreleased work: introduced `preliminary/` for front matter,
  moved the abstract out of `sections/`, and split keywords out of `main.tex`.
- Updated Overleaf packaging checks and documentation for the new layout.

### Fixed

- Corrected brace errors in figure placeholder examples that caused
  `Extra }, or forgotten \endgroup` when examples were `\input`.
- Stopped `scripts/build.sh` from ignoring BibTeX failures (`|| true`).
- Fixed Overleaf ZIP membership checks that could false-fail under
  `set -o pipefail` when `grep -q` exited early (SIGPIPE).
- Normalized `IEEEtran.cls` file mode to non-executable (content unchanged).
- Removed incomplete lone `\bibliographystyle` from the smoke test.
- Made packaging require `zip`/`unzip` and normalize staged file modes.
- Documented the IEEEtran empty-bibliography `missing \item` failure mode and
  kept the starter HOWTO citation purpose explicit.
- Hardened `scripts/build.sh` to require the four preliminary inputs and to
  search `preliminary/` for citations in the pdfLaTeX fallback path.
- Corrected outdated SOURCE_AUDIT design notes that still described an empty
  `references.bib` / pre-`preliminary/` layout.
- Clarified that uncommenting `algorithmic` also needs the `algorithm` package.

### Added

- Reusable generic IEEE conference LaTeX template based on an audited author-kit
  source (`IEEEtran` conference mode).
- Modular section layout under `sections/` with concise placeholders.
- Separated `commands.tex`, `config/preamble.tex`, and `references.bib`.
- Example figure, table, equation, and author-layout snippets under `examples/`.
- Local build support via `scripts/build.sh`, `scripts/clean.sh`, and `latexmkrc`.
- Overleaf packaging via `scripts/package-overleaf.sh`.
- Documentation: README, source audit, Overleaf setup, and conference
  adaptation checklist.
- Independent `tests/smoke-test.tex` compile validation.
- Unmodified third-party `IEEEtran.cls` (V1.8b) for standalone compilation.
