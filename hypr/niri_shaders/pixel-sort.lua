-- niri effect: pixel-sort — ported from niri-animation-collection/pixel-sort.kdl
-- Shaders: ~/.config/hypr/shaders/niri/  Regenerate: scripts/niri-to-hyprland-shaders.py
-- Switch with SUPER + SHIFT + X (scripts/niri-effects.sh).
local S = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/niri"

hl.window_rule({ name = "niri-open-pixel-sort",  match = { class = ".*" },
    tag = "+shader_open_default:"  .. S .. "/pixel-sort_open.glsl" })
hl.window_rule({ name = "niri-close-pixel-sort", match = { class = ".*" },
    tag = "+shader_close_default:" .. S .. "/pixel-sort_close.glsl" })
