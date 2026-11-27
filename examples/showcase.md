---
title: mdview Feature Showcase
author: RMNO21
version: 1.0
---

# mdview — Markdown Feature Showcase

A clean, single-pane **Markdown**, ==highlight==, ~~strikethrough~~, `inline code`, and [clickable link](https://github.com/RMNO21/mdview) viewer[^1].

> [!NOTE]
> `mdview` renders CommonMark, GitHub Flavored Markdown, LaTeX math, Mermaid diagrams, and syntax-highlighted code blocks in one fast window.

> [!TIP]
> Use the top toolbar to **Zoom**, **Print / Export PDF**, or **Edit** the source file with live auto-reload.

## Task Lists & Nested Lists

- [x] Instant single-pane native GTK3 + WebKit2 window
- [x] Automatic light & dark theme support
- [x] Offline KaTeX math & Mermaid diagrams
- [ ] Export this document to PDF

1. First ordered item
   - Nested bullet with **bold** and *italic*
   - Inline math: $E = mc^2$ and $\mathcal{O}(n \log n)$
2. Second ordered item

## LaTeX Mathematics

$$
\nabla \cdot \mathbf{E} = \frac{\rho}{\varepsilon_0}, \qquad \int_{-\infty}^{\infty} e^{-x^2}\,dx = \sqrt{\pi}
$$

## Mermaid Diagram

```mermaid
flowchart LR
    A[Open .md File] --> B{mdview}
    B --> C[Markdown + GFM]
    B --> D[KaTeX Math]
    B --> E[Mermaid Diagrams]
    B --> F[Pygments Code]
```

## Tables & Code Blocks

| Feature | Engine | Offline |
|---|---|---|
| Markdown & Tables | `markdown-it-py` | Yes |
| Math Formulas | `KaTeX` | Yes |
| Diagrams | `Mermaid` | Yes |
| Syntax Highlighting | `Pygments` | Yes |

```python
def fibonacci(n: int) -> list[int]:
    seq = [0, 1]
    while len(seq) < n:
        seq.append(seq[-1] + seq[-2])
    return seq[:n]
```

[^1]: Footnotes are automatically collected and linked at the bottom of the document.
