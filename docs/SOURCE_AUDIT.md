# Source Audit

Audit of the supplied IEEE conference LaTeX materials used to construct this
reusable template. Source locations were inspected only; they were not
modified.

## Inspection date

2026-07-23 (UTC)

## Source locations

| Role | Path |
| --- | --- |
| Primary extracted source | Local directory `IEEE-CARS-2026-LaTeX-v3` (inspected in place; not modified) |
| Original ZIP archive | Local archive `ieee_conference_latex_template.zip` (inspected; not modified) |
| Destination repository | This GitHub repository (`ieee-conference-overleaf-template`) |

## Files in the extracted directory

| File | Notes |
| --- | --- |
| `IEEE-CARS-2026-template.tex` | Original main LaTeX source |
| `IEEEtran.cls` | Bundled IEEE class (V1.8b, 2015/08/26) |
| `IEEEtran_HOWTO.pdf` | Upstream IEEEtran documentation PDF |
| `IEEE-CARS-2026-template-sample.pdf` | Sample compiled PDF |
| `fig1.png` | Sample figure used by the tutorial source |

## Files in the ZIP archive

Archive listing matches the extracted directory:

```text
IEEE-CARS-2026-LaTeX-v3/
IEEE-CARS-2026-LaTeX-v3/IEEEtran_HOWTO.pdf
IEEE-CARS-2026-LaTeX-v3/fig1.png
IEEE-CARS-2026-LaTeX-v3/IEEE-CARS-2026-template.tex
IEEE-CARS-2026-LaTeX-v3/IEEE-CARS-2026-template-sample.pdf
IEEE-CARS-2026-LaTeX-v3/IEEEtran.cls
```

## Original main source

- Filename: `IEEE-CARS-2026-template.tex`
- Document class: `\documentclass[conference]{IEEEtran}`
- Additional command: `\IEEEoverridecommandlockouts` (funding footnote unlock)

## IEEEtran class

- Filename: `IEEEtran.cls`
- Self-identification: `IEEEtran.cls 2015/08/26 version V1.8b`
- Treatment: third-party source material copied **unchanged** into this repository

### Checksums (SHA-256)

| Location | SHA-256 |
| --- | --- |
| Source `IEEEtran.cls` | `c972aca108fda004c3514d63658e02816da2e54d9a1451e870b9bd970e003f55` |
| Repository `IEEEtran.cls` | `c972aca108fda004c3514d63658e02816da2e54d9a1451e870b9bd970e003f55` |

`cmp` confirmed byte-for-byte identity after copy. MD5 of both files:
`b67b6fc6c2abb39f9b461923f5199343`. Size: 288304 bytes.

## Original package imports

```latex
\usepackage{cite}
\usepackage{amsmath,amssymb,amsfonts}
\usepackage{algorithmic}
\usepackage{graphicx}
\usepackage{textcomp}
\usepackage{xcolor}
```

Also defined a `\BibTeX` logo macro.

## Bibliography method (original)

Hard-coded `thebibliography` environment with tutorial `\bibitem` entries
(`b1`–`b11`), including sample DOIs and URLs. This reusable template instead
uses traditional BibTeX:

```latex
\bibliographystyle{IEEEtran}
\bibliography{references}
```

Fabricated tutorial references were **not** carried forward.

## Title and author layout (original)

- Title used the placeholder phrase `Conference Paper Title*` with a subtitle
  warning about IEEE Xplore and a `\thanks` funding footnote.
- Author block listed six placeholder authors with department / organization /
  city / email-or-ORCID lines using `\IEEEauthorblockN` / `\IEEEauthorblockA`.

## Abstract and keywords (original)

- `abstract` environment with instructional prose about LaTeX / IEEEtran.
- `IEEEkeywords` with placeholder tokens (`component, formatting, ...`).

## Figure and table examples (original)

- One `table` float with instructional “table type styles” content.
- One `figure` float including `\includegraphics{fig1.png}`.

## Conference-specific margin adjustments (CARS)

The supplied CARS template included these EDAS-oriented adjustments:

```latex
\addtolength{\topmargin}{0.02in}
\addtolength{\textheight}{-0.02in}
```

Comments in the source stated they target top margin ≥ 0.75 in and bottom
margin ≥ 1.0 in for EDAS compliance.

### Status in this reusable template

**Intentionally not active.** These lines are documented here and mentioned as
commented guidance in `config/preamble.tex` so authors can restore them
manually only when a future conference explicitly requires them.

## Sample / instructional content removed from the active template

- Long tutorial prose (units, common mistakes, integrity of specifications, …)
- Placeholder title `Conference Paper Title`
- Six-author tutorial author block as the default
- Hard-coded `thebibliography` sample entries and fabricated citations
- Red warning paragraph about removing template text
- Dependency on `fig1.png` in the active paper
- CARS-specific naming and margin adjustments in active sources
- `algorithmic` package (kept optional / commented; not required by default)

## Material retained (adapted)

- `\documentclass[conference]{IEEEtran}`
- Compatible core packages (`cite`, AMS math, `graphicx`, `textcomp`, `xcolor`)
- Abstract + `IEEEkeywords` structure
- `\IEEEauthorblockN` / `\IEEEauthorblockA` author model
- Optional `\thanks` funding footnote pattern
- Traditional IEEE bibliography style name `IEEEtran`
- Unchanged `IEEEtran.cls`

## Material moved into examples

| Concern | Location |
| --- | --- |
| Figure patterns (single-column / `figure*`) | `examples/figure-example.tex` |
| Table patterns (single-column / `table*`, booktabs) | `examples/table-example.tex` |
| Numbered equation + `\eqref` | `examples/equation-example.tex` |
| Alternate author layouts + anonymous review notes | `examples/author-layouts.tex` |

`fig1.png` was **not** copied into the active template.

## Third-party files copied unchanged

- `IEEEtran.cls` (LPPL; copyright notices retained verbatim)

`IEEEtran_HOWTO.pdf` and the sample PDF were not copied into the repository
(large binaries; available from the original author kit / CTAN as needed).

## Design decisions for the reusable project

1. Generic IEEE conference template only — no conference-profile selector.
2. Front matter lives under `preliminary/` (title, authors, abstract, keywords);
   numbered body sections live under `sections/`.
3. pdfLaTeX-only toolchain; no layout-override packages.
4. Traditional BibTeX (`IEEEtran` style). The starter project keeps one verified
   IEEEtran HOWTO citation so an empty `thebibliography` does not trip
   IEEEtran’s `missing \item` failure mode.
5. Conference-specific margin fixes documented, not enabled.
