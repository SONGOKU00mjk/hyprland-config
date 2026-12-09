-- Column helpers for the scrolling layout.
--
-- Hyprland can move the focused column one step (`move ±col`) but has no
-- "movecol first/last" message. These helpers count how many columns sit
-- before or after the focused one and step that many times, which reproduces
-- niri's move-column-to-first / move-column-to-last.

local M = {}

local function column_x(win)
	return type(win.at) == "table" and win.at.x or win.at
end

function M.move_to(edge)
	return function()
		local win = hl.get_active_window()
		if not win or not win.workspace then
			return
		end

		local cur_x = column_x(win)
		if not cur_x then
			return
		end

		-- Steps are counted over distinct column positions: several windows
		-- stacked in one column share the same x.
		local xs = {}
		for _, w in ipairs(win.workspace:get_windows()) do
			if not w.floating then
				local x = column_x(w)
				if x then
					xs[x] = true
				end
			end
		end

		local steps = 0
		for x in pairs(xs) do
			if (edge == "first" and x < cur_x) or (edge == "last" and x > cur_x) then
				steps = steps + 1
			end
		end

		local msg = (edge == "first") and "move -col" or "move +col"
		for _ = 1, steps do
			hl.dispatch(hl.dsp.layout(msg))
		end
	end
end

return M.move_to
