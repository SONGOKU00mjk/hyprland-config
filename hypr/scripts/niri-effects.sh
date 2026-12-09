#!/usr/bin/env bash
# niri animation ports (HyprWindowShade) — same interface as animations.sh.
#   niri-effects.sh              -> cycle to the next effect
#   niri-effects.sh <name>       -> switch to an effect (e.g. tv_crt)
#   niri-effects.sh --pick       -> choose with foto (SUPER + SHIFT + X)
set -euo pipefail

DIR="$HOME/.config/hypr/niri_shaders"
STATE="$DIR/current.lua"
DESC="$DIR/effects.tsv"

mapfile -t effects < <(
	find "$DIR" -maxdepth 1 -name '*.lua' ! -name 'current.lua' -printf '%f\n' |
		sed 's/\.lua$//' | sort
)

current="$(sed -n 's/^require("niri_shaders\.\(.*\)").*/\1/p' "$STATE" 2>/dev/null | head -n1)"

if [[ "${1:-}" == "--pick" ]]; then
	# "name<TAB>description" per line, so the menu says what each effect does.
	# --accept-nth 1 keeps the picker's output to the bare effect name.
	list="$(for e in "${effects[@]}"; do
		d="$(awk -F'\t' -v k="$e" '$1 == k { print $2 }' "$DESC" 2>/dev/null)"
		printf '%s\t%s\n' "$e" "${d:-$e}"
	done)"
	next="$(printf '%s\n' "$list" |
		foto --dmenu --prompt 'niri effect' --lines 12 --accept-nth 1 --select "$current")" || exit 0
	[[ -z "$next" ]] && exit 0
elif [[ $# -ge 1 ]]; then
	next="$1"
else
	next="${effects[0]}"
	for i in "${!effects[@]}"; do
		if [[ "${effects[$i]}" == "$current" ]]; then
			next="${effects[$(( (i + 1) % ${#effects[@]} ))]}"
			break
		fi
	done
fi

if [[ ! -f "$DIR/$next.lua" ]]; then
	notify-send -a Hyprland -u critical "niri effects: unknown effect '$next'"
	exit 1
fi

printf 'require("niri_shaders.%s")\n' "$next" >"$STATE"
hyprctl reload >/dev/null
if [[ -z "${EFFECT_QUIET:-}" ]]; then
	notify-send -a Hyprland -i preferences-desktop-theme "niri effect: $next"
fi
