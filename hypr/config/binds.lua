-- All keybindings, one file per concern. Load order only matters if the same
-- key is defined twice (the later definition wins); nothing here overlaps.
--
-- Layout split: layout.lua switches between layouts and sets preset widths,
-- scrolling.lua holds everything scrolling-only, dwindle.lua everything
-- dwindle-only, and move.lua the movement that works on both.

require("config.binds.apps")        -- launchers, clipboard, alt-tab
require("config.binds.windows")     -- close/float/fullscreen/group
require("config.binds.workspaces")  -- focus, workspaces, monitors, overview

require("config.binds.layout")      -- layout toggle, preset width
require("config.binds.scrolling")   -- scrolling-only: width, fit, column ends, wheel, submap
require("config.binds.dwindle")     -- dwindle-only: splits, preselect, pseudo-tile
require("config.binds.move")        -- move/swap windows, both layouts

require("config.binds.mouse")       -- click-drag
require("config.binds.media")       -- volume, brightness, playback
require("config.binds.screenshots") -- grim + slurp
require("config.binds.system")      -- pickers, toggles, exit
