#!/usr/bin/env bash
set -euo pipefail

BIN_DIR="${HOME}/.local/bin"
APP_DIR="${HOME}/.local/share/applications"
ASSET_DIR="${HOME}/.local/share/mdview/assets"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing mdview..."

# 1. Install system/Python dependencies if missing
if command -v apt-get >/dev/null 2>&1; then
  MISSING_PKGS=()
  python3 -c "import gi; gi.require_version('Gtk', '3.0'); gi.require_version('WebKit2', '4.1')" 2>/dev/null || \
    MISSING_PKGS+=(python3-gi gir1.2-gtk-3.0 gir1.2-webkit2-4.1)
  python3 -c "import markdown_it" 2>/dev/null || MISSING_PKGS+=(python3-markdown-it)
  python3 -c "import pygments" 2>/dev/null || MISSING_PKGS+=(python3-pygments)
  if [ ${#MISSING_PKGS[@]} -gt 0 ]; then
    echo "Installing required packages: ${MISSING_PKGS[*]}"
    sudo apt-get update && sudo apt-get install -y "${MISSING_PKGS[@]}"
  fi
elif command -v dnf >/dev/null 2>&1; then
  sudo dnf install -y python3-gobject gtk3 webkit2gtk4.1 python3-markdown-it-py python3-pygments
elif command -v pacman >/dev/null 2>&1; then
  sudo pacman -S --needed --noconfirm python-gobject gtk3 webkit2gtk-4.1 python-markdown-it-py python-pygments
else
  echo "Please ensure python3-gi, GTK3, WebKit2GTK 4.1, markdown-it-py, and pygments are installed."
fi

# 2. Download offline KaTeX & Mermaid assets if curl is available
mkdir -p "${ASSET_DIR}/katex" "${ASSET_DIR}/mermaid"
if command -v curl >/dev/null 2>&1; then
  KATEX_VER="0.16.11"
  MERMAID_VER="10.9.3"
  if [ ! -f "${ASSET_DIR}/katex/katex.min.js" ]; then
    echo "Downloading KaTeX ${KATEX_VER}..."
    curl -fsSL "https://github.com/KaTeX/KaTeX/releases/download/v${KATEX_VER}/katex.tar.gz" | \
      tar -xz -C "${ASSET_DIR}"
  fi
  if [ ! -f "${ASSET_DIR}/mermaid/mermaid.min.js" ]; then
    echo "Downloading Mermaid ${MERMAID_VER}..."
    curl -fsSL "https://cdn.jsdelivr.net/npm/mermaid@${MERMAID_VER}/dist/mermaid.min.js" -o "${ASSET_DIR}/mermaid/mermaid.min.js"
  fi
fi

# 3. Install executable, icon, and desktop entry
ICON_DIR="${HOME}/.local/share/icons/hicolor/scalable/apps"
mkdir -p "${BIN_DIR}" "${APP_DIR}" "${ICON_DIR}"
install -m 755 "${SCRIPT_DIR}/mdview" "${BIN_DIR}/mdview"
install -m 644 "${SCRIPT_DIR}/assets/mdview.svg" "${ICON_DIR}/mdview.svg"
install -m 644 "${SCRIPT_DIR}/assets/mdview.svg" "${ICON_DIR}/io.github.rmno21.mdview.svg"
sed "s|Exec=.*|Exec=${BIN_DIR}/mdview %F|" "${SCRIPT_DIR}/mdview.desktop" > "${APP_DIR}/io.github.rmno21.mdview.desktop"
rm -f "${APP_DIR}/mdview.desktop"

if command -v gtk-update-icon-cache >/dev/null 2>&1; then
  gtk-update-icon-cache -f -t "${HOME}/.local/share/icons/hicolor" || true
fi
if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "${APP_DIR}" || true
fi

# 4. Set as default Markdown viewer
if command -v xdg-mime >/dev/null 2>&1; then
  xdg-mime default io.github.rmno21.mdview.desktop text/markdown
  xdg-mime default io.github.rmno21.mdview.desktop text/x-markdown
fi

echo "Done! Double-click any .md file or run: mdview path/to/file.md"
