-- niri effect: glide — ported from niri-animation-collection/glide.kdl
-- Shaders: ~/.config/hypr/shaders/niri/  Regenerate: scripts/niri-to-hyprland-shaders.py
-- Switch with SUPER + SHIFT + X (scripts/niri-effects.sh).
local S = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/niri"

hl.window_rule({ name = "niri-open-glide",  match = { class = ".*" },
    tag = "+shader_open_default:"  .. S .. "/glide_open.glsl" })
hl.window_rule({ name = "niri-close-glide", match = { class = ".*" },
    tag = "+shader_close_default:" .. S .. "/glide_close.glsl" })

-- Resize shader exists but is opt-in: it plays on every animated resize.
-- hl.window_rule({ name = "niri-resize-glide", match = { class = ".*" },
--     tag = "+shader_resize:" .. S .. "/glide_resize.glsl" })
