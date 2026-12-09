local colors = require("mono-colors.colors")

local M = {}

function M.highlights()
	return {
		TelescopeNormal = { link = "NormalFloat" },
		TelescopeBorder = { link = "FloatBorder" },
		TelescopeTitle = { link = "FloatTitle" },
		TelescopePromptPrefix = { fg = colors.fg_bright, bold = true },
		TelescopePromptCounter = { fg = colors.fg_muted },
		TelescopeMatching = { fg = colors.fg_bright, bold = true, underline = true },
		TelescopeSelection = { link = "PmenuSel" },
		TelescopeSelectionCaret = { link = "PmenuSel" },
	}
end

return M
