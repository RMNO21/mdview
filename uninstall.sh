#!/usr/bin/env bash
set -euo pipefail

rm -f "${HOME}/.local/bin/mdview"
rm -f "${HOME}/.local/share/applications/mdview.desktop"
rm -f "${HOME}/.local/share/applications/io.github.rmno21.mdview.desktop"
rm -f "${HOME}/.local/share/icons/hicolor/scalable/apps/mdview.svg"
rm -f "${HOME}/.local/share/icons/hicolor/scalable/apps/io.github.rmno21.mdview.svg"
rm -rf "${HOME}/.local/share/mdview"

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "${HOME}/.local/share/applications" || true
fi

echo "mdview has been uninstalled."
