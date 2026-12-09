-- niri effect: roll-drop — ported from niri-animation-collection/roll-drop.kdl
-- Shaders: ~/.config/hypr/shaders/niri/  Regenerate: scripts/niri-to-hyprland-shaders.py
-- Switch with SUPER + SHIFT + X (scripts/niri-effects.sh).
local S = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/niri"

hl.window_rule({ name = "niri-open-roll-drop",  match = { class = ".*" },
    tag = "+shader_open_default:"  .. S .. "/roll-drop_open.glsl" })
hl.window_rule({ name = "niri-close-roll-drop", match = { class = ".*" },
    tag = "+shader_close_default:" .. S .. "/roll-drop_close.glsl" })
