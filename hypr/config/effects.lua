-- Window open/close shader effects: niri's window-open/window-close shaders
-- ported to the HyprWindowShade plugin.
--
-- Presets in niri_shaders/*.lua, switched with SUPER + SHIFT + X. The detailed
-- how and why (regenerating, plugin rebuilds, the niri uniform shim) is in
-- niri_shaders/README.md.

require("niri_shaders.current")

-- Those shaders draw the open/close motion themselves (scale, slide, CRT
-- collapse), exactly as they do in niri, so Hyprland's own box animation is
-- turned off for the two leaves to stop it doubling up on the shader's
-- transform. fadeIn/fadeOut stay enabled: the close shader rides Hyprland's
-- fadeout snapshot.
hl.animation({ leaf = "windowsIn", enabled = false })
hl.animation({ leaf = "windowsOut", enabled = false })
