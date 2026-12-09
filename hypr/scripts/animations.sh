#!/usr/bin/env bash
# HyDE animation presets.
#   animations.sh              -> cycle to the next preset
#   animations.sh <name>       -> switch to a preset (e.g. end4)
#   animations.sh --pick       -> choose with foto (SUPER + SHIFT + A)
set -euo pipefail

DIR="$HOME/.config/hypr/animations"
STATE="$DIR/current.lua"

mapfile -t presets < <(
	{ echo default; find "$DIR" -maxdepth 1 -name '*.lua' ! -name 'current.lua' -printf '%f\n' | sed 's/\.lua$//' | grep -vx default | sort; } |
		awk '!seen[$0]++'
)

current="$(sed -n 's/^require("animations\.\(.*\)").*/\1/p' "$STATE" 2>/dev/null | head -n1)"

if [[ "${1:-}" == "--pick" ]]; then
	next="$(printf '%s\n' "${presets[@]}" |
		foto --dmenu --prompt 'Animation preset' --lines 12 --select "$current")" || exit 0
	[[ -z "$next" ]] && exit 0
elif [[ $# -ge 1 ]]; then
	next="$1"
else
	next="${presets[0]}"
	for i in "${!presets[@]}"; do
		if [[ "${presets[$i]}" == "$current" ]]; then
			next="${presets[$(( (i + 1) % ${#presets[@]} ))]}"
			break
		fi
	done
fi

if [[ ! -f "$DIR/$next.lua" ]]; then
	notify-send -a Hyprland -u critical "Animations: unknown preset '$next'"
	exit 1
fi

printf 'require("animations.%s")\n' "$next" >"$STATE"
hyprctl reload >/dev/null
if [[ -z "${ANIM_QUIET:-}" ]]; then
	notify-send -a Hyprland -i preferences-desktop-theme "Animations: $next"
fi
