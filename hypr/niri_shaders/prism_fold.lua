-- niri effect: prism_fold — ported from niri-animation-collection/prism_fold.kdl
-- Shaders: ~/.config/hypr/shaders/niri/  Regenerate: scripts/niri-to-hyprland-shaders.py
-- Switch with SUPER + SHIFT + X (scripts/niri-effects.sh).
local S = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/niri"

hl.window_rule({ name = "niri-open-prism_fold",  match = { class = ".*" },
    tag = "+shader_open_default:"  .. S .. "/prism_fold_open.glsl" })
hl.window_rule({ name = "niri-close-prism_fold", match = { class = ".*" },
    tag = "+shader_close_default:" .. S .. "/prism_fold_close.glsl" })

-- Resize shader exists but is opt-in: it plays on every animated resize.
-- hl.window_rule({ name = "niri-resize-prism_fold", match = { class = ".*" },
--     tag = "+shader_resize:" .. S .. "/prism_fold_resize.glsl" })
