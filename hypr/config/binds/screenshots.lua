-- Screenshots (grim + slurp, see scripts/screenshot.sh).

hl.bind(
	"PRINT",
	hl.dsp.exec_cmd("$HOME/.config/hypr/scripts/screenshot.sh region"),
	{ description = "Screenshot region" }
)
hl.bind(
	"CTRL + PRINT",
	hl.dsp.exec_cmd("$HOME/.config/hypr/scripts/screenshot.sh full"),
	{ description = "Screenshot screen" }
)
hl.bind(
	"ALT + PRINT",
	hl.dsp.exec_cmd("$HOME/.config/hypr/scripts/screenshot.sh window"),
	{ description = "Screenshot window" }
)
