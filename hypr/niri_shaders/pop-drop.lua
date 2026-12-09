-- niri effect: pop-drop — ported from niri-animation-collection/pop-drop.kdl
-- Shaders: ~/.config/hypr/shaders/niri/  Regenerate: scripts/niri-to-hyprland-shaders.py
-- Switch with SUPER + SHIFT + X (scripts/niri-effects.sh).
local S = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/niri"

hl.window_rule({ name = "niri-open-pop-drop",  match = { class = ".*" },
    tag = "+shader_open_default:"  .. S .. "/pop-drop_open.glsl" })
hl.window_rule({ name = "niri-close-pop-drop", match = { class = ".*" },
    tag = "+shader_close_default:" .. S .. "/pop-drop_close.glsl" })
