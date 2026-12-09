-- Workspace and monitor navigation.
--
-- U/I step through workspaces, SUPER + 1..9 jumps to one, and the mouse wheel
-- does the same on the scrolling layout (see scrolling.lua).
-- Column ends (Home/End) are scrolling-only, so they live there too.

-- ═══════ Focus ═══════
hl.bind("SUPER + H", hl.dsp.layout("focus l"))
hl.bind("SUPER + L", hl.dsp.layout("focus r"))
hl.bind("SUPER + J", hl.dsp.focus({ direction = "down" }))
hl.bind("SUPER + K", hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + LEFT", hl.dsp.layout("focus l"))
hl.bind("SUPER + RIGHT", hl.dsp.layout("focus r"))
hl.bind("SUPER + DOWN", hl.dsp.focus({ direction = "down" }))
hl.bind("SUPER + UP", hl.dsp.focus({ direction = "up" }))

-- ═══════ Workspaces ═══════
hl.bind("SUPER + U", hl.dsp.focus({ workspace = "e-1" }))
hl.bind("SUPER + I", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + PAGE_DOWN", hl.dsp.focus({ workspace = "e-1" }))
hl.bind("SUPER + PAGE_UP", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + CTRL + U", hl.dsp.window.move({ workspace = "e-1" }))
hl.bind("SUPER + CTRL + I", hl.dsp.window.move({ workspace = "e+1" }))

for i = 1, 9 do
	hl.bind("SUPER + " .. i, hl.dsp.focus({ workspace = tostring(i) }))
	hl.bind("SUPER + CTRL + " .. i, hl.dsp.window.move({ workspace = tostring(i) }))
end

-- ═══════ Monitors ═══════
-- (SUPER + SHIFT + HJKL is taken by the dwindle preselect binds in layout.lua)
hl.bind("SUPER + ALT + H", hl.dsp.focus({ monitor = "l" }))
hl.bind("SUPER + ALT + L", hl.dsp.focus({ monitor = "r" }))
hl.bind("SUPER + ALT + J", hl.dsp.focus({ monitor = "d" }))
hl.bind("SUPER + ALT + K", hl.dsp.focus({ monitor = "u" }))

-- Move the focused window to the monitor in that direction.
hl.bind("SUPER + SHIFT + CTRL + H", hl.dsp.window.move({ monitor = "l" }), { description = "Move window to monitor left" })
hl.bind("SUPER + SHIFT + CTRL + L", hl.dsp.window.move({ monitor = "r" }), { description = "Move window to monitor right" })
hl.bind("SUPER + SHIFT + CTRL + J", hl.dsp.window.move({ monitor = "d" }), { description = "Move window to monitor below" })
hl.bind("SUPER + SHIFT + CTRL + K", hl.dsp.window.move({ monitor = "u" }), { description = "Move window to monitor above" })

-- ═══════ Overview (niri-style, ScrollOverview plugin) ═══════
hl.bind("SUPER + O", function()
	hl.plugin.scrolloverview.overview("toggle all")
end, { description = "Overview (toggle)" })
