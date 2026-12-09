-- niri effect: glitch_01 — ported from niri-animation-collection/glitch_01.kdl
-- Shaders: ~/.config/hypr/shaders/niri/  Regenerate: scripts/niri-to-hyprland-shaders.py
-- Switch with SUPER + SHIFT + X (scripts/niri-effects.sh).
local S = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/niri"

hl.window_rule({ name = "niri-open-glitch_01",  match = { class = ".*" },
    tag = "+shader_open_default:"  .. S .. "/glitch_01_open.glsl" })
hl.window_rule({ name = "niri-close-glitch_01", match = { class = ".*" },
    tag = "+shader_close_default:" .. S .. "/glitch_01_close.glsl" })

-- Resize shader exists but is opt-in: it plays on every animated resize.
-- hl.window_rule({ name = "niri-resize-glitch_01", match = { class = ".*" },
--     tag = "+shader_resize:" .. S .. "/glitch_01_resize.glsl" })
