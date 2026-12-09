-- niri effect: smoke — ported from niri-animation-collection/smoke.kdl
-- Shaders: ~/.config/hypr/shaders/niri/  Regenerate: scripts/niri-to-hyprland-shaders.py
-- Switch with SUPER + SHIFT + X (scripts/niri-effects.sh).
local S = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/niri"

hl.window_rule({ name = "niri-open-smoke",  match = { class = ".*" },
    tag = "+shader_open_default:"  .. S .. "/smoke_open.glsl" })
hl.window_rule({ name = "niri-close-smoke", match = { class = ".*" },
    tag = "+shader_close_default:" .. S .. "/smoke_close.glsl" })

-- Resize shader exists but is opt-in: it plays on every animated resize.
-- hl.window_rule({ name = "niri-resize-smoke", match = { class = ".*" },
--     tag = "+shader_resize:" .. S .. "/smoke_resize.glsl" })
