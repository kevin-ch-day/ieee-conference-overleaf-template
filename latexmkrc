# PDF generation settings for latexmk (pdfLaTeX).
# Portable: no shell escape, no machine-specific paths.
$pdf_mode = 1;
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error %O %S';
$bibtex_use = 1;
$clean_ext = 'synctex.gz synctex.gz(busy) %R-blx.bib run.xml';
