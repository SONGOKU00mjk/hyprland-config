-- niri effect: mushroom — ported from niri-animation-collection/mushroom.kdl
-- Shaders: ~/.config/hypr/shaders/niri/  Regenerate: scripts/niri-to-hyprland-shaders.py
-- Switch with SUPER + SHIFT + X (scripts/niri-effects.sh).
local S = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/niri"

hl.window_rule({ name = "niri-open-mushroom",  match = { class = ".*" },
    tag = "+shader_open_default:"  .. S .. "/mushroom_open.glsl" })
hl.window_rule({ name = "niri-close-mushroom", match = { class = ".*" },
    tag = "+shader_close_default:" .. S .. "/mushroom_close.glsl" })
