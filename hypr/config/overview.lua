-- Niri-style overview (ScrollOverview plugin, loaded in hyprland.lua).
--
-- Niri's overview is a vertical stack of zoomed-out workspaces on a backdrop,
-- with the wallpaper visible behind them. These values reproduce that look:
--   scale            0.5  -> same zoom-out as niri's default
--   layout           vertical stack, like niri
--   wallpaper        2    -> blur the main wallpaper and keep a sharp one per card
--   shadow           soft drop shadow around each workspace card
hl.config({
	plugin = {
		scrolloverview = {
			scale = 0.5,
			workspace_gap = 100,
			layout = "vertical",
			wallpaper = 2,
			wallpaper_layer = "auto",
			blur = true,

			shadow = {
				enabled = true,
				range = 50,
				render_power = 3,
				color = "0x99000000",
			},
		},
	},
})
