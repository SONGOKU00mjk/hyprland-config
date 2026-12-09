#!/usr/bin/env bash
# Screenshot helper: region | full | window
# Saves to ~/Pictures/Screenshots and copies to the clipboard.
set -euo pipefail

mode="${1:-region}"
dir="$HOME/Pictures/Screenshots"
mkdir -p "$dir"

file="$dir/$(date +%Y-%m-%d_%H-%M-%S).png"

case "$mode" in
    region)
        geom="$(slurp)" || exit 0
        [[ -z "$geom" ]] && exit 0
        grim -g "$geom" - | tee "$file" | wl-copy
        ;;
    full)
        grim - | tee "$file" | wl-copy
        ;;
    window)
        geom="$(hyprctl activewindow -j \
            | jq -r '"\(.at[0]),\(.at[1]) \(.size[0])x\(.size[1])"')"
        [[ -z "$geom" || "$geom" == "null" ]] && exit 0
        grim -g "$geom" - | tee "$file" | wl-copy
        ;;
    *)
        echo "usage: $0 [region|full|window]" >&2
        exit 2
        ;;
esac

notify-send "Screenshot saved" "$file" 2>/dev/null || true
