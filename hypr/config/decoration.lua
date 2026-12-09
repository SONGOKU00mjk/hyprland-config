-- Window look: gaps, borders, colours, rounding, blur.
--
-- Behaviour that is not visual output (scrolling geometry, cursor, render
-- passthrough) is in scrolling.lua and misc.lua.

hl.config({
	general = {
		-- niri's `gaps 4` applies both between windows and at the screen
		-- edges, so inner and outer match.
		gaps_in       = 4,
		gaps_out      = 4,
		border_size   = 2,
		allow_tearing = true,

		col = {
			active_border   = { colors = { "rgb(0DB7D4)", "rgb(9778D0)" }, angle = 90 },
			inactive_border = "rgb(04404A)",
		},
	},

	decoration = {
		rounding = 10,
		shadow   = { enabled = false },

		-- Tuned for cost, not just looks: a 3px kernel with a single pass
		-- is roughly a quarter of Hyprland's default blur GPU work.
		blur = {
			enabled           = true,
			size              = 3,
			passes            = 1,
			new_optimizations = true,
			xray              = true, -- only blur windows that are actually visible
		},
	},
})
