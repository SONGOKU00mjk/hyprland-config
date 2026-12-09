-- niri effect: glitch_00 — ported from niri-animation-collection/glitch_00.kdl
-- Shaders: ~/.config/hypr/shaders/niri/  Regenerate: scripts/niri-to-hyprland-shaders.py
-- Switch with SUPER + SHIFT + X (scripts/niri-effects.sh).
local S = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/niri"

hl.window_rule({ name = "niri-open-glitch_00",  match = { class = ".*" },
    tag = "+shader_open_default:"  .. S .. "/glitch_00_open.glsl" })
hl.window_rule({ name = "niri-close-glitch_00", match = { class = ".*" },
    tag = "+shader_close_default:" .. S .. "/glitch_00_close.glsl" })
