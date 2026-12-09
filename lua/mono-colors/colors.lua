-- A single greyscale ramp, named by role. Contrast ratios are against `bg`.
local colors = {
	-- Surfaces, from furthest back to closest
	bg = "#000000",
	bg_float = "#121212", -- popups, statusline
	bg_line = "#181818", -- cursorline, folds
	bg_raised = "#262626", -- references, snippet stops
	bg_visual = "#404040", -- selections

	-- Diff lines, quietest to loudest (changed text uses bg_search)
	diff_delete = "#121212",
	diff_change = "#1E1E1E",
	diff_add = "#2E2E2E",

	bg_search = "#505050", -- matches, changed text

	-- Lines and furniture that should recede
	border = "#444444",
	guide = "#303030", -- indent guides, whitespace, end of buffer
	line_nr = "#5E5E5E",

	-- Text, from quietest to loudest
	fg_faint = "#7C7C7C", -- inlay hints, ghost text (5:1)
	fg_muted = "#909090", -- comments, deleted lines (6.6:1)
	fg_dim = "#A0A0A0", -- punctuation, operators (8:1)
	fg_soft = "#B4B4B4", -- strings, types, properties (10.1:1)
	fg = "#D4D4D4", -- body text (14.2:1)
	fg_bright = "#FFFFFF", -- keywords, functions, errors (21:1)
}

return colors
