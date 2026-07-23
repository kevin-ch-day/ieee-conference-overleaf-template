# Figures

Place paper figures in this directory (PDF or PNG preferred).

## Usage

1. Add the image file here, for example `overview.pdf`.
2. In a section file, include it with a relative path resolved via `\graphicspath{{figures/}}`:

```latex
\begin{figure}[t]
\centering
\includegraphics[width=\columnwidth]{overview}
\caption{Caption text.}
\label{fig:overview}
\end{figure}
```

3. Cite the figure in the text with `Fig.~\ref{fig:overview}`.

## Notes

- Keep captions below figures.
- Place `\label` after `\caption`.
- Do not use absolute filesystem paths.
- See `examples/figure-example.tex` for single-column and `figure*` patterns.
- Large assets may be unsuitable for Overleaf upload limits; keep files reasonably sized.
