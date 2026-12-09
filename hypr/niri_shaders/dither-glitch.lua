-- niri effect: dither-glitch — ported from niri-animation-collection/dither-glitch.kdl
-- Shaders: ~/.config/hypr/shaders/niri/  Regenerate: scripts/niri-to-hyprland-shaders.py
-- Switch with SUPER + SHIFT + X (scripts/niri-effects.sh).
local S = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/niri"

hl.window_rule({ name = "niri-open-dither-glitch",  match = { class = ".*" },
    tag = "+shader_open_default:"  .. S .. "/dither-glitch_open.glsl" })
hl.window_rule({ name = "niri-close-dither-glitch", match = { class = ".*" },
    tag = "+shader_close_default:" .. S .. "/dither-glitch_close.glsl" })
