#!/usr/bin/env bash
# Toggle gaming mode: minimal Hyprland + no background daemons.
# Toggle is idempotent — press again to fully restore.
set -euo pipefail

FLAG="${XDG_RUNTIME_DIR:-/tmp}/hypr-gaming-mode"
HYPRCTL="hyprctl"
STARTUP_WALLPAPER_FILE="$HOME/.config/hypr/startup-wallpaper"

notify() {
    "$HYPRCTL" notify -1 2500 "$1" "$2" >/dev/null 2>&1 || true
}

startup_wallpaper() {
    local wall=""
    [[ -r "$STARTUP_WALLPAPER_FILE" ]] && wall="$(cat "$STARTUP_WALLPAPER_FILE")"
    [[ -n "$wall" ]] || wall="$HOME/Pictures/wallpapers/51.jpg"
    printf '%s\n' "$wall"
}

disable_gaming_mode() {
    rm -f "$FLAG"
    notify "rgb(0DB7D4)" "Gaming mode OFF"

    # Bring the startup wallpaper back before reloading. Autostart only
    # launches wally when none is running, so this instance is kept.
    local wall
    wall="$(startup_wallpaper)"
    if [[ -f "$wall" ]]; then
        setsid -f wally --replace -m fill -i "$wall" >/dev/null 2>&1 || true
    fi

    # Reload config — this restores every hl.config() option to file state.
    "$HYPRCTL" reload >/dev/null 2>&1 || true

    # Bring back the daemons we killed (detach so they survive script exit).
    pgrep -x waybar       >/dev/null || setsid -f waybar        >/dev/null 2>&1
    pgrep -x mako         >/dev/null || setsid -f mako          >/dev/null 2>&1
    pgrep -af 'wl-paste.*cliphist' >/dev/null || {
        setsid -f wl-paste --type text  --watch cliphist store >/dev/null 2>&1
        setsid -f wl-paste --type image --watch cliphist store >/dev/null 2>&1
    }
}

enable_gaming_mode() {
    touch "$FLAG"
    notify "rgb(ff5555)" "Gaming mode ON"

    # 1. Kill background daemons that redraw or poll.
    pkill -x waybar        2>/dev/null || true
    pkill -x mako          2>/dev/null || true
    pkill -x wally         2>/dev/null || true

    # 2. Kill clipboard watchers (they poll the clipboard socket continuously).
    pkill -f 'wl-paste.*cliphist' 2>/dev/null || true

    # 3. Strip Hyprland down to the essentials. Each is documented at
    #    https://wiki.hypr.land/Configuring/Core/Config-options/
    "$HYPRCTL" eval 'hl.config({ animations = { enabled = false } })'                    >/dev/null
    "$HYPRCTL" eval 'hl.config({ decoration = { blur   = { enabled = false } } })'      >/dev/null
    "$HYPRCTL" eval 'hl.config({ decoration = { shadow = { enabled = false } } })'      >/dev/null
    "$HYPRCTL" eval 'hl.config({ decoration = { rounding = 0 } })'                      >/dev/null
    "$HYPRCTL" eval 'hl.config({ general = { gaps_in = 0, gaps_out = 0, border_size = 0 } })' >/dev/null
    "$HYPRCTL" eval 'hl.config({ decoration = { dim_inactive = false } })'              >/dev/null
}

if [[ -f "$FLAG" ]]; then
    disable_gaming_mode
else
    enable_gaming_mode
fi
