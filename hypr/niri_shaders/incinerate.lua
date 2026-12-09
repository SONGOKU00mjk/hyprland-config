-- niri effect: incinerate — ported from niri-animation-collection/incinerate.kdl
-- Shaders: ~/.config/hypr/shaders/niri/  Regenerate: scripts/niri-to-hyprland-shaders.py
-- Switch with SUPER + SHIFT + X (scripts/niri-effects.sh).
local S = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/niri"

hl.window_rule({ name = "niri-open-incinerate",  match = { class = ".*" },
    tag = "+shader_open_default:"  .. S .. "/incinerate_open.glsl" })
hl.window_rule({ name = "niri-close-incinerate", match = { class = ".*" },
    tag = "+shader_close_default:" .. S .. "/incinerate_close.glsl" })

-- Resize shader exists but is opt-in: it plays on every animated resize.
-- hl.window_rule({ name = "niri-resize-incinerate", match = { class = ".*" },
--     tag = "+shader_resize:" .. S .. "/incinerate_resize.glsl" })
