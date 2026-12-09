local colors = require("mono-colors.colors")

local M = {}

-- nvim-cmp and blink.cmp. Per-kind groups fall back to the generic kind group.
function M.highlights()
	return {
		CmpItemAbbr = { fg = colors.fg },
		CmpItemAbbrDeprecated = { fg = colors.fg_muted, strikethrough = true },
		CmpItemAbbrMatch = { fg = colors.fg_bright, bold = true },
		CmpItemAbbrMatchFuzzy = { link = "CmpItemAbbrMatch" },
		CmpItemKind = { fg = colors.fg_dim },
		-- Set here because cmp derives a wrong colour for it without termguicolors
		CmpItemKindIcon = { link = "CmpItemKind" },
		CmpItemMenu = { fg = colors.fg_muted, italic = true },

		BlinkCmpLabel = { link = "CmpItemAbbr" },
		BlinkCmpLabelDeprecated = { link = "CmpItemAbbrDeprecated" },
		BlinkCmpLabelMatch = { link = "CmpItemAbbrMatch" },
		BlinkCmpLabelDetail = { link = "CmpItemMenu" },
		BlinkCmpLabelDescription = { link = "CmpItemMenu" },
		BlinkCmpKind = { link = "CmpItemKind" },
		BlinkCmpSource = { link = "CmpItemMenu" },
		BlinkCmpGhostText = { fg = colors.fg_faint },
	}
end

return M
