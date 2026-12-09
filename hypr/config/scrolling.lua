-- Scrolling layout geometry: how the tape is laid out and followed.
--
-- The values mirror ~/.config/niri/niri/config.kdl, so both compositors behave
-- the same way. Where niri has no exact Hyprland equivalent, the comment says
-- what is approximated.
--
-- `general.layout` lives here too, since it is what selects this layout by
-- default. The motion that comes out of these numbers is in animations.lua.

hl.config({
	general = {
		layout = "scrolling",
	},

	scrolling = {
		-- niri: default-column-width { proportion 0.5; }
		column_width = 0.5,

		-- niri: preset-column-widths 0.33333 / 0.5 / 0.66667.
		-- Spelled out so SUPER + R cycles exactly the widths niri cycles,
		-- instead of Hyprland's default list which includes 1.0.
		explicit_column_widths = "0.33333, 0.5, 0.66667",

		-- niri keeps a lone window at its column width; it does not stretch it
		-- across the screen.
		fullscreen_on_one_column = false,

		-- niri: center-focused-column "never". "fit" scrolls just enough to
		-- bring the column fully into view instead of centering it.
		focus_fit_method = 1,

		-- Focus may move the tape (as it does in niri). Input focus is
		-- click-to-focus (input.lua: follow_mouse = 0), so hovering never
		-- drags the tape around; only keyboard focus and clicks do.
		follow_focus = 1,
		follow_min_visible = 0.4,

		-- niri does not wrap at either end of the tape.
		wrap_focus = false,
		wrap_swapcol = false,

		-- niri is a horizontal tape with new columns appearing on the right.
		direction = "right",
	},
})
