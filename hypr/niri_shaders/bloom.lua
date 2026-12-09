-- niri effect: bloom — ported from niri-animation-collection/bloom.kdl
-- Shaders: ~/.config/hypr/shaders/niri/  Regenerate: scripts/niri-to-hyprland-shaders.py
-- Switch with SUPER + SHIFT + X (scripts/niri-effects.sh).
local S = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/niri"

hl.window_rule({ name = "niri-open-bloom",  match = { class = ".*" },
    tag = "+shader_open_default:"  .. S .. "/bloom_open.glsl" })
hl.window_rule({ name = "niri-close-bloom", match = { class = ".*" },
    tag = "+shader_close_default:" .. S .. "/bloom_close.glsl" })
