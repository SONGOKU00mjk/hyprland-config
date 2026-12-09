-- Input devices and focus behaviour: keyboard layout, pointer, and how focus
-- follows the mouse.

hl.config({
	input = {
		-- Keyboard
		kb_layout  = "us,ara",
		kb_options = "grp:win_space_toggle,compose:ralt,ctrl:nocaps",
		numlock_by_default = true,
		repeat_delay = 600,
		repeat_rate  = 25,

		-- Mouse
		sensitivity    = 0.0,
		accel_profile  = "flat",
		natural_scroll = false,

		-- Focus: click to focus.
		-- With follow_mouse = 1 (hover focus) just moving the pointer over a
		-- window — a maximized one, a game, the terminal you are not using —
		-- pulls focus to it. 0 keeps focus where it is until you click.
		follow_mouse = 0,
		mouse_refocus = false, -- only applies with follow_mouse = 1
		focus_on_close = 2,    -- hand focus to the most recently used window
		float_switch_override_focus = 0,
	},
})
