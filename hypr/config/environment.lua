-- Environment variables passed to spawned apps: toolkit selection, Qt
-- theming, Java, XDG identity and the cursor theme.

-- Input method: no IBus/fcitx5 is installed, so these would only make
-- GTK/Qt look for a missing IM module. Re-enable if you install one.
-- hl.env("XMODIFIERS", "@im=ibus")
-- hl.env("GTK_IM_MODULE", "ibus")
-- hl.env("QT_IM_MODULE", "ibus")

-- Toolkits: prefer Wayland
hl.env("GDK_BACKEND", "wayland,x11")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("MOZ_ENABLE_WAYLAND", "1")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

-- Qt theming
hl.env("QT_QPA_PLATFORMTHEME", "gtk3")

-- Java apps
hl.env("_JAVA_AWT_WM_NONREPARENTING", "1")

-- XDG identity
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")

-- Cursor
hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("XCURSOR_SIZE", "24")
