-- Motion curves: the HyDE animation preset and the niri-style scrolling spring.
--
-- The open/close shader effects are a separate system, in effects.lua.

-- ═══════ Preset ═══════
-- HyDE presets in animations/*.lua, switched with SUPER + SHIFT + A.
-- animations/current.lua names the active one.
require("animations.current")

-- ═══════ Scrolling motion ═══════
-- Niri moves the whole tape with a critically damped spring, so scrolling
-- starts and settles smoothly instead of running on a fixed-duration bezier.
-- `windowsMove` drives the scrolling layout's tape movement (and every other
-- move/drag/resize), so overriding it here keeps this feel on top of whichever
-- preset is selected above.
--
-- stiffness 800 matches niri's default; damping 2*sqrt(stiffness*mass) is
-- critical damping (no overshoot, no bounce).
hl.curve("niriScroll", { type = "spring", mass = 1, stiffness = 800, damping = 56.568542 })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 5, spring = "niriScroll" })
