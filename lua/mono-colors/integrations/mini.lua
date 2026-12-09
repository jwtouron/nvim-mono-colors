local colors = require("mono-colors.colors")

local M = {}

-- Only groups whose defaults read wrong without hue; the rest link well already.
function M.highlights()
	return {
		MiniClueNextKey = { fg = colors.fg_bright, bold = true },
		MiniClueNextKeyWithPostkeys = { fg = colors.fg_bright, bold = true, underline = true },
		MiniClueDescGroup = { fg = colors.fg, italic = true },
		MiniClueDescSingle = { fg = colors.fg_soft },
		MiniClueSeparator = { fg = colors.border },

		MiniPickMatchRanges = { fg = colors.fg_bright, bold = true, underline = true },
		MiniPickMatchCurrent = { link = "PmenuSel" },
		MiniPickPrompt = { fg = colors.fg_bright },
		MiniPickPromptPrefix = { fg = colors.fg_bright, bold = true },

		MiniJump = { link = "Search" },
		MiniIndentscopeSymbol = { fg = colors.border },
		MiniTrailspace = { bg = colors.bg_visual },

		-- Same brightness order as the lualine theme
		MiniStatuslineModeNormal = { fg = colors.bg, bg = colors.fg_soft, bold = true },
		MiniStatuslineModeInsert = { fg = colors.bg, bg = colors.fg_bright, bold = true },
		MiniStatuslineModeVisual = { fg = colors.fg_bright, bg = colors.bg_search, bold = true },
		MiniStatuslineModeReplace = { fg = colors.bg, bg = colors.fg_muted, bold = true },
		MiniStatuslineModeCommand = { fg = colors.bg, bg = colors.fg, bold = true },
		MiniStatuslineModeOther = { link = "MiniStatuslineModeCommand" },
	}
end

return M
