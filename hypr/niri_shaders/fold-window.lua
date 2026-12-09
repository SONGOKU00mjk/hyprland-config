-- niri effect: fold-window — ported from niri-animation-collection/fold-window.kdl
-- Shaders: ~/.config/hypr/shaders/niri/  Regenerate: scripts/niri-to-hyprland-shaders.py
-- Switch with SUPER + SHIFT + X (scripts/niri-effects.sh).
local S = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/niri"

hl.window_rule({ name = "niri-open-fold-window",  match = { class = ".*" },
    tag = "+shader_open_default:"  .. S .. "/fold-window_open.glsl" })
hl.window_rule({ name = "niri-close-fold-window", match = { class = ".*" },
    tag = "+shader_close_default:" .. S .. "/fold-window_close.glsl" })

-- Resize shader exists but is opt-in: it plays on every animated resize.
-- hl.window_rule({ name = "niri-resize-fold-window", match = { class = ".*" },
--     tag = "+shader_resize:" .. S .. "/fold-window_resize.glsl" })
