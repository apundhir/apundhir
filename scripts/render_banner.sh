#!/usr/bin/env bash
# Render assets/askajay-github-banner.svg to a 2560x640 JPEG.
# Needs macOS (sips), rsvg-convert (brew install librsvg), and Playfair Display
# (with its italic) and Clash Display installed as system fonts. rsvg-convert
# does not load web fonts, and a render without them falls back to other faces.
# Usage: scripts/render_banner.sh
set -euo pipefail
cd "$(dirname "$0")/.."

command -v rsvg-convert >/dev/null || { echo "rsvg-convert missing: brew install librsvg" >&2; exit 1; }
INSTALLED="$(fc-list : family)"
for family in "Playfair Display" "Clash Display"; do
  grep -q "$family" <<<"$INSTALLED" || { echo "font not installed: $family" >&2; exit 1; }
done

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

rsvg-convert -w 2560 assets/askajay-github-banner.svg -o "$WORK/banner.png"
sips -s format jpeg -s formatOptions 92 "$WORK/banner.png" --out assets/askajay-github-banner.jpg >/dev/null
echo "wrote assets/askajay-github-banner.jpg"
