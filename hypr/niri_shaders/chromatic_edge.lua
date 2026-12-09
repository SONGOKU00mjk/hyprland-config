-- niri effect: chromatic_edge — ported from niri-animation-collection/chromatic_edge.kdl
-- Shaders: ~/.config/hypr/shaders/niri/  Regenerate: scripts/niri-to-hyprland-shaders.py
-- Switch with SUPER + SHIFT + X (scripts/niri-effects.sh).
local S = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/niri"

hl.window_rule({ name = "niri-open-chromatic_edge",  match = { class = ".*" },
    tag = "+shader_open_default:"  .. S .. "/chromatic_edge_open.glsl" })
hl.window_rule({ name = "niri-close-chromatic_edge", match = { class = ".*" },
    tag = "+shader_close_default:" .. S .. "/chromatic_edge_close.glsl" })

-- Resize shader exists but is opt-in: it plays on every animated resize.
-- hl.window_rule({ name = "niri-resize-chromatic_edge", match = { class = ".*" },
--     tag = "+shader_resize:" .. S .. "/chromatic_edge_resize.glsl" })
