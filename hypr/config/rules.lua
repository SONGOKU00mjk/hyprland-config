-- Window and layer rules: rounding, tearing, games, PiP, layer effects.
--
-- Rules are matched by class/title/content. Games get a deliberately blunt
-- treatment (no blur, no shadow, no animation, tear-eligible) because every
-- effect on them is either invisible or costs frames.

-- ═══════ Rounding ═══════
-- Global rounding — everything except game windows.
hl.window_rule({
	name     = "global-rounding",
	match    = { class = "negative:^(steam_app_.*)$" },
	rounding = 20,
})

-- ═══════ Tearing ═══════

-- Blanket: any fullscreen window is tear-eligible, like VRR's fullscreen
-- mode. Tearing still only happens while it is the sole visible window.
hl.window_rule({
	name      = "fullscreen-tearing",
	match     = { fullscreen = true },
	immediate = true,
})

-- Games (Steam + Proton): square, tear-eligible, zero effects.
hl.window_rule({
	name      = "games",
	match     = { class = "^steam_app_" },
	rounding  = 0,
	immediate = true,
	no_blur   = true,
	no_shadow = true,
	no_anim   = true,
})

-- Firefox PiP: float, pin bottom-left
hl.window_rule({
	name  = "firefox-pip",
	match = { class = "firefox", title = "^Picture-in-Picture$" },
	float = true,
	pin   = true,
	move  = { "monitor_w*0.05", "monitor_h*0.65" },
	size  = { "monitor_w*0.3", "monitor_h*0.3" },
})

-- Layers
hl.layer_rule({ match = { namespace = "^foto$" }, blur = true })
hl.layer_rule({ match = { namespace = "^(hyprpicker|selection)$" }, no_anim = true })
-- Waybar intentionally gets no blur: it is always visible and its islands are
-- ~90% opaque, so blurring it is a constant GPU cost for no visible gain.

-- ═══════ Non-Steam games ═══════

-- 1. Any window that declares itself as game content.
hl.window_rule({
	name      = "game-content",
	match     = { content = "game" },
	rounding  = 0,
	immediate = true,
	no_blur   = true,
	no_shadow = true,
	no_anim   = true,
})

-- 2. Wine tool dialogs (winecfg, regedit, ...). Small GDI/X11 windows that
--    repaint on every input; blur/animations make them smear and flicker.
hl.window_rule({
	name      = "wine-tools",
	match     = { class = "^(winecfg|regedit|wineboot|winemine)\\.exe$" },
	rounding  = 0,
	no_blur   = true,
	no_shadow = true,
	no_anim   = true,
})

-- 3. Wine/Proton games under XWayland: the window class is the exe name
--    (e.g. FC27.exe). Covers non-Steam games that no longer expose
--    content="game" because they run through XWayland.
hl.window_rule({
	name      = "wine-exe-tearing",
	match     = { class = ".*\\.[eE][xX][eE]$" },
	rounding  = 0,
	immediate = true,
	no_blur   = true,
	no_shadow = true,
	no_anim   = true,
})

-- 4. Wine / Proton preloader classes.
hl.window_rule({
	name      = "wine-preloader",
	match     = { class = "^(wine|wine64|wine-preloader|wine64-preloader)$" },
	rounding  = 0,
	immediate = true,
	no_blur   = true,
	no_shadow = true,
	no_anim   = true,
})
