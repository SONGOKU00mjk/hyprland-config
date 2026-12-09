-- Actions on the focused window.

hl.bind("SUPER + Q", hl.dsp.window.close(), { description = "Close window" })
hl.bind("SUPER + V", hl.dsp.window.float(), { description = "Toggle floating" })
hl.bind(
	"SUPER + SHIFT + V",
	hl.dsp.window.cycle_next({ floating = true }),
	{ description = "Toggle floating/tiling focus" }
)
hl.bind("SUPER + F", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind("SUPER + SHIFT + F", hl.dsp.window.fullscreen())
hl.bind("SUPER + C", hl.dsp.layout("center"))
hl.bind("SUPER + W", hl.dsp.group.toggle())
