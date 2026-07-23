# Changelog

All notable changes to this project are documented in this file.

## Unreleased

### Fixed

- Corrected brace errors in figure placeholder examples that caused
  `Extra }, or forgotten \endgroup` when examples were `\input`.
- Stopped `scripts/build.sh` from ignoring BibTeX failures (`|| true`).
- Fixed Overleaf ZIP membership checks that could false-fail under
  `set -o pipefail` when `grep -q` exited early (SIGPIPE).
- Normalized `IEEEtran.cls` file mode to non-executable (content unchanged).
- Removed incomplete lone `\bibliographystyle` from the smoke test.
- Made packaging require `zip`/`unzip` and normalize staged file modes.

### Added

- Reusable generic IEEE conference LaTeX template based on an audited author-kit
  source (`IEEEtran` conference mode).
- Modular section layout under `sections/` with concise placeholders.
- Separated `metadata.tex`, `commands.tex`, `config/preamble.tex`, and
  `references.bib`.
- Example figure, table, equation, and author-layout snippets under `examples/`.
- Local build support via `scripts/build.sh`, `scripts/clean.sh`, and `latexmkrc`.
- Overleaf packaging via `scripts/package-overleaf.sh`.
- Documentation: README, source audit, Overleaf setup, and conference
  adaptation checklist.
- Independent `tests/smoke-test.tex` compile validation.
- Unmodified third-party `IEEEtran.cls` (V1.8b) for standalone compilation.
