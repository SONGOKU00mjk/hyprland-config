-- niri effect: blur — ported from niri-animation-collection/blur.kdl
-- Shaders: ~/.config/hypr/shaders/niri/  Regenerate: scripts/niri-to-hyprland-shaders.py
-- Switch with SUPER + SHIFT + X (scripts/niri-effects.sh).
local S = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/niri"

hl.window_rule({ name = "niri-open-blur",  match = { class = ".*" },
    tag = "+shader_open_default:"  .. S .. "/blur_open.glsl" })
hl.window_rule({ name = "niri-close-blur", match = { class = ".*" },
    tag = "+shader_close_default:" .. S .. "/blur_close.glsl" })

-- Resize shader exists but is opt-in: it plays on every animated resize.
-- hl.window_rule({ name = "niri-resize-blur", match = { class = ".*" },
--     tag = "+shader_resize:" .. S .. "/blur_resize.glsl" })
