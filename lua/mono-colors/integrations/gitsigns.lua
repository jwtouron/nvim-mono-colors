local colors = require("mono-colors.colors")

local M = {}

function M.highlights()
	return {
		GitSignsAdd = { link = "Added" },
		GitSignsChange = { link = "Changed" },
		GitSignsDelete = { link = "Removed" },
		GitSignsCurrentLineBlame = { fg = colors.fg_faint, italic = true },
	}
end

return M
