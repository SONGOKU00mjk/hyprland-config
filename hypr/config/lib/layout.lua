-- Layout-aware bindings.
--
-- The same key does the right thing on a scrolling or a dwindle workspace:
-- `layout_bind` looks at the active workspace's layout and dispatches the
-- matching entry, doing nothing when the table has no entry for it.
-- So a scrolling-only command (colresize) and a dwindle-only one (splitratio)
-- can share a key without either erroring on the other layout.
--
-- An entry may be a dispatcher (normal case) or a plain function, for actions
-- that need Lua logic (see config/lib/columns.lua).
--
-- Returns: function(bind_table) -> bind callback
local M = {}

function M.layout_bind(bind_table)
	return function()
		local ws = hl.get_active_special_workspace() or hl.get_active_workspace()
		if not ws then
			return
		end
		local action = bind_table[ws.tiled_layout]
		if type(action) == "function" then
			action()
		elseif action then
			hl.dispatch(action)
		end
	end
end

return M.layout_bind
