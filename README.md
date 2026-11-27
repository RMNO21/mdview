# mdview

A fast, lightweight, single-pane native **Markdown Viewer** for Linux built with **GTK 3** and **WebKit2GTK**.

Double-click any `.md` file in your file manager and read it immediately — no split panes, no heavy IDE startup, no distractions.

![mdview showcase screenshot](assets/screenshot.png)

## Features

- **Instant Single-Pane Reading**: Launches in under a second in a clean native GTK window.
- **Full Markdown & GFM Support**: Headings, tables, strikethrough (`~~text~~`), task lists (`- [x]` / `- [ ]`), autolinks, blockquotes, and footnotes (`[^1]`).
- **GitHub-Style Alerts**: `> [!NOTE]`, `> [!TIP]`, `> [!IMPORTANT]`, `> [!WARNING]`, and `> [!CAUTION]`.
- **Highlight & Frontmatter**: Supports `==highlighted text==` and collapsible YAML frontmatter metadata.
- **Offline LaTeX Math**: Renders inline (`$...$`, `\(...\)`) and display (`$$...$$`, `\[...\]`) math equations with **KaTeX**.
- **Offline Mermaid Diagrams**: Renders ` ```mermaid ` flowcharts, sequence diagrams, and graphs.
- **Syntax-Highlighted Code Blocks**: Powered by **Pygments** with one-click **Copy** buttons.
- **Mixed LTR / RTL Support**: Automatic per-block text direction (`dir="auto"`) with isolated LTR math and code blocks.
- **System Light / Dark Mode**: Automatically adapts to your desktop theme.
- **Live Auto-Reload**: Automatically refreshes when the file is modified on disk.
- **Toolbar Controls**: Zoom in/out, Print / Export to PDF, and an **Edit** button to open the file in your text editor.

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
