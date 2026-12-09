-- niri effect: pixelate — ported from niri-animation-collection/pixelate.kdl
-- Shaders: ~/.config/hypr/shaders/niri/  Regenerate: scripts/niri-to-hyprland-shaders.py
-- Switch with SUPER + SHIFT + X (scripts/niri-effects.sh).
local S = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/niri"

hl.window_rule({ name = "niri-open-pixelate",  match = { class = ".*" },
    tag = "+shader_open_default:"  .. S .. "/pixelate_open.glsl" })
hl.window_rule({ name = "niri-close-pixelate", match = { class = ".*" },
    tag = "+shader_close_default:" .. S .. "/pixelate_close.glsl" })
