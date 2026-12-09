-- Everything that only exists on the scrolling layout.
--
-- Kept in one place so the scrolling-only surface is easy to audit: column
-- sizing, column ends, consume/expel, wheel navigation and the modal column
-- resize submap. Bindings that work on both layouts are in layout.lua (layout
-- choice + preset width) and move.lua (moving windows).
--
-- The set follows niri's config (Mod+Comma / Mod+Period, Mod+Ctrl+Home/End,
-- Mod+Shift+Wheel and Mod+Ctrl+Shift+Wheel) wherever Hyprland has the message.

local layout_bind = require("config.lib.layout")
local move_to = require("config.lib.columns")

-- ═══════ Column width ═══════
-- Fine steps; the preset cycles (SUPER + R / SHIFT + R) are in layout.lua
-- because they exist on dwindle too.
hl.bind("SUPER + EQUAL", layout_bind({ scrolling = hl.dsp.layout("colresize +0.1") }), { description = "Wider column" })
hl.bind("SUPER + MINUS", layout_bind({ scrolling = hl.dsp.layout("colresize -0.1") }), { description = "Narrower column" })

-- niri: expand-column-to-available-width. 1.0 is the full monitor width.
hl.bind("SUPER + CTRL + F", layout_bind({ scrolling = hl.dsp.layout("colresize 1.0") }), { description = "Expand column to full width" })

-- ═══════ Fit / centre ═══════
hl.bind("SUPER + CTRL + C", layout_bind({ scrolling = hl.dsp.layout("center visible") }), { description = "Center visible columns" })

-- ═══════ Column ends ═══════
-- Focus first/last column, and move the focused column to either end.
hl.bind("SUPER + HOME", layout_bind({ scrolling = hl.dsp.layout("focus first") }), { description = "Focus first column" })
hl.bind("SUPER + END", layout_bind({ scrolling = hl.dsp.layout("focus last") }), { description = "Focus last column" })
hl.bind("SUPER + CTRL + HOME", layout_bind({ scrolling = move_to("first") }), { description = "Move column to start" })
hl.bind("SUPER + CTRL + END", layout_bind({ scrolling = move_to("last") }), { description = "Move column to end" })

-- ═══════ Consume / expel ═══════
-- niri: consume-window-into-column, expel-window-from-column, and the
-- directional consume-or-expel pair.
hl.bind("SUPER + COMMA", layout_bind({ scrolling = hl.dsp.layout("consume") }), { description = "Consume window into previous column" })
hl.bind("SUPER + PERIOD", layout_bind({ scrolling = hl.dsp.layout("expel") }), { description = "Expel window into its own column" })
hl.bind("SUPER + BRACKETLEFT", layout_bind({ scrolling = hl.dsp.layout("consume_or_expel prev") }), { description = "Consume/expel window left" })
hl.bind("SUPER + BRACKETRIGHT", layout_bind({ scrolling = hl.dsp.layout("consume_or_expel next") }), { description = "Consume/expel window right" })

-- ═══════ Wheel: walk workspaces ═══════
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e-1" }))
hl.bind("SUPER + mouse_up", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + CTRL + mouse_down", hl.dsp.window.move({ workspace = "e-1" }))
hl.bind("SUPER + CTRL + mouse_up", hl.dsp.window.move({ workspace = "e+1" }))

-- ═══════ Wheel: walk / drag columns ═══════
-- Horizontal wheel focuses, CTRL drags the column along.
hl.bind("SUPER + mouse_left", layout_bind({ scrolling = hl.dsp.layout("focus l") }))
hl.bind("SUPER + mouse_right", layout_bind({ scrolling = hl.dsp.layout("focus r") }))
hl.bind("SUPER + CTRL + mouse_left", layout_bind({ scrolling = hl.dsp.layout("move -col") }))
hl.bind("SUPER + CTRL + mouse_right", layout_bind({ scrolling = hl.dsp.layout("move +col") }))
hl.bind("SUPER + SHIFT + mouse_left", layout_bind({ scrolling = hl.dsp.layout("move -col") }))
hl.bind("SUPER + SHIFT + mouse_right", layout_bind({ scrolling = hl.dsp.layout("move +col") }))

-- Vertical wheel, for mice without horizontal scroll (niri's
-- Mod+Shift+WheelScrollUp/Down walks columns).
hl.bind("SUPER + SHIFT + mouse_down", layout_bind({ scrolling = hl.dsp.layout("focus r") }))
hl.bind("SUPER + SHIFT + mouse_up", layout_bind({ scrolling = hl.dsp.layout("focus l") }))
hl.bind("SUPER + CTRL + SHIFT + mouse_down", layout_bind({ scrolling = hl.dsp.layout("move +col") }))
hl.bind("SUPER + CTRL + SHIFT + mouse_up", layout_bind({ scrolling = hl.dsp.layout("move -col") }))

-- ═══════ Column resize submap ═══════
-- Modal: h/l or the arrows resize the focused column while it is active.
hl.define_submap("resize", function()
	hl.bind("h", hl.dsp.layout("colresize -0.05"), { repeating = true })
	hl.bind("l", hl.dsp.layout("colresize +0.05"), { repeating = true })
	hl.bind("LEFT", hl.dsp.layout("colresize -0.05"), { repeating = true })
	hl.bind("RIGHT", hl.dsp.layout("colresize +0.05"), { repeating = true })
	hl.bind("escape", hl.dsp.submap("reset"))
end)
hl.bind("SUPER + ALT + R", hl.dsp.submap("resize"), { description = "Resize submap" })

-- Leaves any submap.
hl.bind("SUPER + ESCAPE", hl.dsp.submap("reset"))
