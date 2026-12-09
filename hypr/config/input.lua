-- Input devices and focus behaviour: keyboard layout, pointer, and how focus
-- follows the mouse.

hl.config({
	input = {
		-- Keyboard
		kb_layout = "us,ara",
		kb_options = "grp:win_space_toggle,compose:ralt,ctrl:nocaps",
		numlock_by_default = true,
		repeat_delay = 600,
		repeat_rate = 25,

		-- Mouse
		sensitivity = 0.0,
		accel_profile = "flat",
		natural_scroll = false,

		-- Focus follows the pointer (hover focus, like niri): moving over a
		-- window focuses it. Set 0 for click-to-focus instead.
		follow_mouse = 1,
		mouse_refocus = false, -- only applies with follow_mouse = 1
		focus_on_close = 2, -- hand focus to the most recently used window
		float_switch_override_focus = 0,
	},
})
