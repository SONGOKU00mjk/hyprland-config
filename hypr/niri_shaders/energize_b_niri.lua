-- niri effect: energize_b_niri — ported from niri-animation-collection/energize_b_niri.kdl
-- Shaders: ~/.config/hypr/shaders/niri/  Regenerate: scripts/niri-to-hyprland-shaders.py
-- Switch with SUPER + SHIFT + X (scripts/niri-effects.sh).
local S = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/niri"

hl.window_rule({ name = "niri-open-energize_b_niri",  match = { class = ".*" },
    tag = "+shader_open_default:"  .. S .. "/energize_b_niri_open.glsl" })
hl.window_rule({ name = "niri-close-energize_b_niri", match = { class = ".*" },
    tag = "+shader_close_default:" .. S .. "/energize_b_niri_close.glsl" })
