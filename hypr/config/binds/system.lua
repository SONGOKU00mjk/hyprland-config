-- Session and system state: pickers, toggles, exit.

-- ═══════ Appearance pickers ═══════
-- HyDE animation presets (animations/current.lua) and the niri shader effects
-- (niri_shaders/current.lua). Both pickers write the matching current.lua and
-- reload the config.
hl.bind("SUPER + SHIFT + A", hl.dsp.exec_cmd("$HOME/.config/hypr/scripts/animations.sh --pick"), { description = "Animation preset picker" })
hl.bind("SUPER + SHIFT + X", hl.dsp.exec_cmd("$HOME/.config/hypr/scripts/niri-effects.sh --pick"), { description = "niri effect picker" })

-- ═══════ Toggles ═══════
hl.bind("SUPER + SHIFT + W", hl.dsp.exec_cmd("$HOME/.config/waybar/scripts/wallpaper-select.sh"), { description = "Wallpaper picker" })
hl.bind("SUPER + SHIFT + N", hl.dsp.exec_cmd("makoctl mode -t do-not-disturb"), { description = "Toggle DND" })
hl.bind("SUPER + SHIFT + O", hl.dsp.dpms({ action = "toggle" }), { description = "Toggle screen off/on" })
-- Kills daemons and disables all effects; toggle again to restore.
hl.bind(
	"SUPER + SHIFT + G",
	hl.dsp.exec_cmd("$HOME/.config/hypr/scripts/gaming-mode.sh"),
	{ description = "Toggle gaming mode" }
)

-- ═══════ Reference ═══════
-- Searchable list of every bind (niri's Mod+Shift+Slash hotkey overlay).
hl.bind("SUPER + SHIFT + SLASH", hl.dsp.exec_cmd("$HOME/.config/hypr/scripts/keybinds-overlay.sh"), { description = "Show all keybinds" })

-- ═══════ Lock ═══════
-- No screen locker is installed (neither hyprlock nor swaylock is present).
-- Install one, then uncomment:
--   sudo pacman -S hyprlock
-- hl.bind("SUPER + ALT + L", hl.dsp.exec_cmd("hyprlock"), { description = "Lock screen" })

-- ═══════ Session ═══════
hl.bind("SUPER + SHIFT + E", hl.dsp.exit())
