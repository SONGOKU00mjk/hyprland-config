-- Everything that is neither look nor layout: cursor behaviour, the
-- user-config check, and the fullscreen scanout shortcut.

hl.config({
	cursor = {
		no_warps = true, -- don't teleport the cursor on focus change
	},

	misc = {
		disable_hyprland_guiutils_check = true,
	},
})

-- Pass a fullscreen window's buffer straight to the display controller when
-- nothing else needs compositing (lower latency, less GPU work). Falls back to
-- normal compositing automatically when something is drawn on top.
hl.config({
	render = {
		direct_scanout = 1,
	},
})
