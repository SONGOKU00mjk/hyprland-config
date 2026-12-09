-- Dwindle-only bindings.
--
-- These are no-ops on scrolling and master workspaces: `layout_bind` only
-- dispatches when the active workspace's layout matches.

local layout_bind = require("config.lib.layout")

-- ═══════ Splits ═══════
hl.bind("SUPER + SHIFT + T", layout_bind({ dwindle = hl.dsp.layout("togglesplit") }))
hl.bind("SUPER + SHIFT + S", layout_bind({ dwindle = hl.dsp.layout("swapsplit") }))
hl.bind("SUPER + SHIFT + M", layout_bind({ dwindle = hl.dsp.layout("movetoroot") }))

-- ═══════ Preselect the next split direction ═══════
hl.bind("SUPER + SHIFT + H", layout_bind({ dwindle = hl.dsp.layout("preselect l") }))
hl.bind("SUPER + SHIFT + L", layout_bind({ dwindle = hl.dsp.layout("preselect r") }))
hl.bind("SUPER + SHIFT + K", layout_bind({ dwindle = hl.dsp.layout("preselect u") }))
hl.bind("SUPER + SHIFT + J", layout_bind({ dwindle = hl.dsp.layout("preselect d") }))

-- ═══════ Pseudo-tile ═══════
-- Keeps the tile slot but doesn't stretch the window.
hl.bind(
	"SUPER + SHIFT + P",
	layout_bind({
		dwindle = hl.dsp.window.pseudo(),
	}),
	{ description = "Toggle pseudo-tile" }
)
