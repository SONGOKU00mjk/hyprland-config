-- Layout choice and preset column width — the two things that are not
-- specific to one layout.
--
-- Everything scrolling-only lives in scrolling.lua, dwindle-only in
-- dwindle.lua, and window movement in move.lua.

local layout_bind = require("config.lib.layout")

-- ═══════ Scrolling ↔ Dwindle ═══════
hl.bind("SUPER + SHIFT + SPACE", function()
	local ws = hl.get_active_special_workspace() or hl.get_active_workspace()
	if not ws then
		return
	end
	local current = ws.tiled_layout or "scrolling"
	local next_l = (current == "scrolling") and "dwindle" or "scrolling"
	local selector = ws.special and ("special:" .. ws.name) or tostring(ws.id)
	hl.workspace_rule({ workspace = selector, layout = next_l })
	hl.notification.create({ text = "Layout: " .. next_l, timeout = 1500, icon = "info" })
end, { description = "Toggle Scrolling ↔ Dwindle" })

-- ═══════ Preset width ═══════
-- Walks the preset widths on scrolling, the split ratio on dwindle/master.
-- Fine steps and fit/centre are scrolling-only, so they are in scrolling.lua.
hl.bind("SUPER + R", layout_bind({
	scrolling = hl.dsp.layout("colresize +conf"),
	dwindle = hl.dsp.layout("splitratio +0.05"),
	master = hl.dsp.layout("mfact +0.05"),
}))
hl.bind("SUPER + SHIFT + R", layout_bind({
	scrolling = hl.dsp.layout("colresize -conf"),
	dwindle = hl.dsp.layout("splitratio -0.05"),
	master = hl.dsp.layout("mfact -0.05"),
}))
