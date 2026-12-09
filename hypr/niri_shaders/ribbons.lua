-- niri effect: ribbons — ported from niri-animation-collection/ribbons.kdl
-- Shaders: ~/.config/hypr/shaders/niri/  Regenerate: scripts/niri-to-hyprland-shaders.py
-- Switch with SUPER + SHIFT + X (scripts/niri-effects.sh).
local S = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/niri"

hl.window_rule({ name = "niri-open-ribbons",  match = { class = ".*" },
    tag = "+shader_open_default:"  .. S .. "/ribbons_open.glsl" })
hl.window_rule({ name = "niri-close-ribbons", match = { class = ".*" },
    tag = "+shader_close_default:" .. S .. "/ribbons_close.glsl" })

-- Resize shader exists but is opt-in: it plays on every animated resize.
-- hl.window_rule({ name = "niri-resize-ribbons", match = { class = ".*" },
--     tag = "+shader_resize:" .. S .. "/ribbons_resize.glsl" })
