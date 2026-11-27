# mdview

A fast, lightweight, single-pane native **Markdown Viewer** for Linux built with **GTK 3** and **WebKit2GTK**.

Double-click any `.md` file in your file manager and read it immediately — no split panes, no heavy IDE startup, no distractions.

![mdview showcase screenshot](assets/screenshot.png)

## Features

- **Instant Single-Pane Reading**: Launches in under a second in a clean native GTK window.
- **Full Markdown & GFM Support**: Headings, tables, strikethrough (`~~text~~`), task lists (`- [x]` / `- [ ]`), autolinks, blockquotes, and footnotes (`[^1]`).
- **GitHub-Style Alerts**: `> [!NOTE]`, `> [!TIP]`, `> [!IMPORTANT]`, `> [!WARNING]`, and `> [!CAUTION]`.
- **Highlight, Sub/Superscript & Emojis**: Supports `==highlighted text==`, `H~2~O`, `X^2^`, `:rocket:` shortcodes, and collapsible YAML frontmatter metadata.
- **CSV Table Viewer**: Open `.csv` files directly as clean formatted tables.
- **Offline LaTeX Math**: Renders inline (`$...$`, `\(...\)`) and display (`$$...$$`, `\[...\]`) math equations with **KaTeX**.
- **Offline Mermaid Diagrams**: Renders ` ```mermaid ` flowcharts, sequence diagrams, and graphs.
- **Syntax-Highlighted Code Blocks**: Powered by **Pygments** with one-click **Copy** buttons.
- **Smart RTL / LTR Support**: Automatic per-block text direction with isolated LTR math/code, plus a toolbar `Auto / RTL / LTR` toggle.
- **Themes & Responsive Width**: Cycle `Auto / Light / Dark / Sepia` themes with a compact icon button; reading width adapts automatically to the window size.
- **In-Document Search & Image Lightbox**: Find text with `Ctrl+F` and click any image to zoom in.
- **Drag & Drop & External Links**: Drop `.md` files directly onto the window; external links open in your default browser.
- **Editor Picker & Live Auto-Reload**: Choose your preferred editor from the `Edit` menu and see changes live on save.

## Keyboard Shortcuts

| Shortcut | Action |
|---|---|
| `Ctrl+F` | Find in document |
| `Ctrl++` / `Ctrl+-` / `Ctrl+0` | Zoom in / out / reset |
| `Ctrl+P` | Print / Export PDF |
| `Ctrl+E` | Open in selected editor |
| `Ctrl+O` | Open file |
| `Ctrl+Q` | Close window |
| `Esc` | Close search bar / image lightbox |

## Quick Install

```bash
git clone https://github.com/RMNO21/mdview.git
cd mdview
./install.sh
```

The installer will:
1. Install required system packages (`python3-gi`, `gir1.2-gtk-3.0`, `gir1.2-webkit2-4.1`, `python3-markdown-it`, `python3-pygments`).
2. Download offline **KaTeX** and **Mermaid** assets into `~/.local/share/mdview/assets/`.
3. Install `mdview` to `~/.local/bin/mdview` and `mdview.desktop` to `~/.local/share/applications/`.
4. Set `mdview` as the default application for `text/markdown` and `text/x-markdown`.

## Usage

Open any Markdown file from your file manager by double-clicking it, or launch from the terminal:

```bash
mdview path/to/file.md
```

Try the included showcase file:

```bash
mdview examples/showcase.md
```

## Requirements

- Linux with GTK 3 & WebKit2GTK 4.1 (`python3-gi`, `gir1.2-gtk-3.0`, `gir1.2-webkit2-4.1`)
- Python 3 with `markdown-it-py` and `pygments`

## Uninstall

```bash
./uninstall.sh
```

## License

[MIT](LICENSE)
