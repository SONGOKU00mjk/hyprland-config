-- Moving windows around inside a workspace.
--
-- Scrolling: move inside the column, or swap the column with its neighbour.
-- Dwindle:   swap with the neighbour, or swap the two halves of a split
--            (the wiki-recommended way, since dwindle has no free movement).

local layout_bind = require("config.lib.layout")

-- ═══════ Vertical ═══════
hl.bind("SUPER + CTRL + K", layout_bind({
	scrolling = hl.dsp.window.move({ direction = "u" }),
	dwindle = hl.dsp.window.swap({ direction = "u" }),
}))
hl.bind("SUPER + CTRL + J", layout_bind({
	scrolling = hl.dsp.window.move({ direction = "d" }),
	dwindle = hl.dsp.window.swap({ direction = "d" }),
}))
hl.bind("SUPER + CTRL + UP", layout_bind({
	scrolling = hl.dsp.window.move({ direction = "u" }),
	dwindle = hl.dsp.window.swap({ direction = "u" }),
}))
hl.bind("SUPER + CTRL + DOWN", layout_bind({
	scrolling = hl.dsp.window.move({ direction = "d" }),
	dwindle = hl.dsp.window.swap({ direction = "d" }),
}))

-- ═══════ Horizontal ═══════
hl.bind("SUPER + CTRL + H", layout_bind({
	scrolling = hl.dsp.layout("swapcol l"),
	dwindle = hl.dsp.layout("swapsplit"),
}))
hl.bind("SUPER + CTRL + LEFT", layout_bind({
	scrolling = hl.dsp.layout("swapcol l"),
	dwindle = hl.dsp.layout("swapsplit"),
}))
hl.bind("SUPER + CTRL + L", layout_bind({
	scrolling = hl.dsp.layout("swapcol r"),
	dwindle = hl.dsp.layout("swapsplit"),
}))
hl.bind("SUPER + CTRL + RIGHT", layout_bind({
	scrolling = hl.dsp.layout("swapcol r"),
	dwindle = hl.dsp.layout("swapsplit"),
}))
