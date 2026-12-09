local colors = require("mono-colors.colors")
local config = require("mono-colors.config")

local bar = config.transparent and "NONE" or colors.bg_float

-- Modes differ by how bright the mode block is.
local function mode(bg, fg)
	return {
		a = { bg = bg, fg = fg, gui = "bold" },
		b = { bg = colors.bg_raised, fg = colors.fg },
		c = { bg = bar, fg = colors.fg_dim },
	}
end

return {
	normal = mode(colors.fg_soft, colors.bg),
	insert = mode(colors.fg_bright, colors.bg),
	visual = mode(colors.bg_search, colors.fg_bright),
	replace = mode(colors.fg_muted, colors.bg),
	command = mode(colors.fg, colors.bg),
	terminal = mode(colors.fg, colors.bg),
	inactive = {
		a = { bg = bar, fg = colors.fg_muted },
		b = { bg = bar, fg = colors.fg_muted },
		c = { bg = bar, fg = colors.fg_muted },
	},
}
