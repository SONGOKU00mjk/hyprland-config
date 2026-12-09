-- niri effect: tv_crt — ported from niri-animation-collection/tv_crt.kdl
-- Shaders: ~/.config/hypr/shaders/niri/  Regenerate: scripts/niri-to-hyprland-shaders.py
-- Switch with SUPER + SHIFT + X (scripts/niri-effects.sh).
local S = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/niri"

hl.window_rule({ name = "niri-open-tv_crt",  match = { class = ".*" },
    tag = "+shader_open_default:"  .. S .. "/tv_crt_open.glsl" })
hl.window_rule({ name = "niri-close-tv_crt", match = { class = ".*" },
    tag = "+shader_close_default:" .. S .. "/tv_crt_close.glsl" })

-- Resize shader exists but is opt-in: it plays on every animated resize.
-- hl.window_rule({ name = "niri-resize-tv_crt", match = { class = ".*" },
--     tag = "+shader_resize:" .. S .. "/tv_crt_resize.glsl" })
