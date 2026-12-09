-- Apps, launchers and window switching.

hl.bind("SUPER + T", hl.dsp.exec_cmd("alacritty"), { description = "Terminal (alacritty)" })
hl.bind("SUPER + A", hl.dsp.exec_cmd("foto"), { description = "Launcher (foto)" })
hl.bind("SUPER + E", hl.dsp.exec_cmd("pcmanfm"), { description = "File manager" })
hl.bind("SUPER + B", hl.dsp.exec_cmd("firefox"), { description = "Browser" })
hl.bind("SUPER + G", hl.dsp.exec_cmd("faugus-launcher"), { description = "Game launcher" })

hl.bind(
	"SUPER + D",
	hl.dsp.exec_cmd("sh -c 'cliphist list | foto --dmenu --with-nth 2 | cliphist decode | wl-copy'"),
	{ description = "Clipboard history" }
)

hl.bind(
	"ALT + TAB",
	hl.dsp.exec_cmd("$HOME/.config/hypr/scripts/window-switcher.sh"),
	{ description = "Window switcher (foto)" }
)
