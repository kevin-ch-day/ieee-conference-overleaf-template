# Overleaf Setup

Steps to upload and use this IEEE conference template on Overleaf.

## 1. Create the ZIP package

From the repository root:

```bash
./scripts/package-overleaf.sh
```

The script writes:

```text
dist/ieee-conference-overleaf-template.zip
```

Alternatively, use a previously generated copy of that ZIP if you already
packaged the project.

## 2. Open Overleaf

Sign in at [https://www.overleaf.com](https://www.overleaf.com).

## 3. Create a new project

Choose **New Project**.

## 4. Upload the project

Select **Upload Project**.

## 5. Upload the ZIP

Choose `dist/ieee-conference-overleaf-template.zip` (or your packaged copy).

## 6. Confirm the main document

In Overleaf project settings (Menu → Main document), ensure **`main.tex`** is
selected. The packaged ZIP places `main.tex` at the archive root.

## 7. Select pdfLaTeX

Menu → Compiler → **pdfLaTeX**.

Do not select LuaLaTeX or XeLaTeX for this template.

## 8. Compile

Click **Recompile** and confirm the PDF builds without errors.

## 9. Replace metadata

Edit `metadata.tex`:

- paper title
- author names
- affiliations
- emails / ORCID (when appropriate)
- funding footnote (or remove `\thanks`)

## 10. Replace placeholder sections

Edit files under `sections/`. Keep `\section` commands and labels unless you
intentionally restructure the paper.

## 11. Add verified references

Add BibTeX entries to `references.bib` from authoritative sources only, then
cite them from section files with `\cite{...}`. Recompile so BibTeX runs.

## 12. Compare with the target conference author kit

Always download the official author kit for the specific IEEE conference and
compare class files, margins, page limits, anonymization rules, and any
required notices. Conference instructions override this generic template.

See `docs/CONFERENCE_ADAPTATION.md` for a practical checklist.
