-- Daemons and one-shot services: started at login, stopped at logout.
--
-- Every start command is guarded with pgrep, so a config reload (which re-runs
-- this hook) never spawns a second copy of something already running.

hl.on("hyprland.start", function()
	-- Clipboard watchers (text + image, one each, guarded against duplicates)
	hl.exec_cmd("pgrep -f '[w]l-paste --type text'  >/dev/null || wl-paste --type text  --watch cliphist store")
	hl.exec_cmd("pgrep -f '[w]l-paste --type image' >/dev/null || wl-paste --type image --watch cliphist store")

	hl.exec_cmd("pgrep -x mako   >/dev/null || mako")
	hl.exec_cmd("pgrep -x waybar >/dev/null || waybar")
	-- Startup wallpaper lives in ~/.config/hypr/startup-wallpaper so gaming
	-- mode and autostart always agree on it.
	hl.exec_cmd(
		"pgrep -x wally >/dev/null || wally --replace -m fill -i \"$(cat \"$HOME/.config/hypr/startup-wallpaper\")\""
	)
	hl.exec_cmd(
		"pgrep -f polkit-gnome-authentication-agent-1 >/dev/null || /usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1"
	)

	hl.exec_cmd("dbus-update-activation-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP HYPRLAND_INSTANCE_SIGNATURE")
end)

hl.on("hyprland.shutdown", function()
	hl.exec_cmd("pkill -x mako")
	hl.exec_cmd("pkill -x waybar")
	hl.exec_cmd("pkill -x wally")
end)
