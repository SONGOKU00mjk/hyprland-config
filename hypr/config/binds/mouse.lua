-- Pointer: drag to move, drag to resize.
--
-- Wheel navigation is part of the scrolling layout, so those binds live in
-- scrolling.lua.

hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Move window (mouse)" })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Resize window (mouse)" })
