#!/usr/bin/env bash
# Minimal wallpaper picker using foto (fuzzel-compatible dmenu) and wally.
# Usage: wallpaper-select.sh

set -euo pipefail

WALLPAPER_DIR="$HOME/Pictures/wallpapers"

choice=$(find "$WALLPAPER_DIR" -maxdepth 1 -type f \
    \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.gif" \) \
    -exec basename {} \; | sort | foto --dmenu) || exit 0

[[ -z "${choice:-}" ]] && exit 0

wally --replace -m fill -i "$WALLPAPER_DIR/$choice"
