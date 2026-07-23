# Conference Adaptation Checklist

This repository is a **generic IEEE conference** starting point. It is not a
guarantee of compliance with every IEEE conference. Always treat the official
author kit as authoritative.

> Always compare this reusable project against the official author kit supplied by the target conference. Conference-specific instructions override this generic template.

## Checklist

Work through these items whenever targeting a new conference:

1. **Download** the target conference author kit (LaTeX ZIP / instructions).
2. **Compare** the supplied `IEEEtran.cls` with this repository’s copy.
3. **Compare class versions** (for example, V1.8b vs a newer kit).
4. **Compare class options** (`conference`, font size, `compsoc`, `a4paper`, …).
5. **Compare paper size** (US letter vs A4) and any explicit page geometry notes.
6. **Compare margin instructions**, including EDAS or publisher measurement rules.
7. **Compare page limits** (page count, reference-page policies, extra-page fees).
8. **Compare anonymization requirements** for review (double-blind rules).
9. **Compare funding acknowledgment** placement and wording requirements.
10. **Compare copyright / IEEE copyright notice** requirements for camera-ready.
11. **Compare conference headers / footers** if the kit injects identifying marks.
12. **Compare publication-identification** requirements (DOI lines, catalog info).
13. **Compare PDF eXpress** requirements and recommended PDF settings.
14. **Compare EDAS** (or other submission portal) margin and metadata checks.
15. **Compare bibliography instructions** (BibTeX style, manual lists, DOI rules).
16. **Compare allowed packages** and forbidden layout modifications.
17. **Apply only explicitly required changes**; document each change in the repo.
18. **Recompile** and visually inspect the final PDF against the kit’s sample.

## Margin adjustments example (not enabled here)

Some kits request small margin tweaks, for example:

```latex
\addtolength{\topmargin}{0.02in}
\addtolength{\textheight}{-0.02in}
```

Those lines appeared in the CARS 2026 sample kit used as reference material for
this repository. They are **documented in `docs/SOURCE_AUDIT.md`** and mentioned
as comments in `config/preamble.tex`, but they are **not active** in the generic
template. Add them only when your target conference explicitly requires them.

## Recommended practice

- Keep conference-specific edits in clearly marked comments or a short note in
  `CHANGELOG.md` / a local adaptation note.
- Do not silently bake one conference’s EDAS fixes into the shared default.
- Prefer replacing `IEEEtran.cls` with the conference-supplied class when the
  kit provides a different version, after recording checksums.
- Re-run `./scripts/build.sh` and, if using Overleaf, re-package with
  `./scripts/package-overleaf.sh` after adaptations.
