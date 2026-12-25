-- Only groups whose defaults read wrong without hue; the rest link well already.
return function(p)
	return {
		MiniClueNextKey = { fg = p.strong, bold = true },
		MiniClueNextKeyWithPostkeys = { fg = p.strong, bold = true, underline = true },
		MiniClueDescGroup = { fg = p.body, italic = true },
		MiniClueDescSingle = { fg = p.support },
		MiniClueSeparator = { fg = p.border },

		MiniPickMatchRanges = { fg = p.strong, bold = true, underline = true },
		MiniPickMatchCurrent = { link = "PmenuSel" },
		MiniPickMatchMarked = { fg = p.bg, bg = p.quiet },
		MiniPickPreviewLine = { bg = p.mark },
		MiniPickHeader = { link = "Title" },
		MiniPickPrompt = { fg = p.strong },
		MiniPickPromptPrefix = { fg = p.strong, bold = true },

		-- The cursorline is made for black and disappears on a float
		MiniFilesCursorLine = { bg = p.select },
		MiniFilesTitle = { fg = p.quiet },
		MiniFilesTitleFocused = { link = "FloatTitle" },

		MiniJump = { link = "Search" },
		MiniIndentscopeSymbol = { fg = p.border },
		MiniTrailspace = { bg = p.select },

		-- Same brightness order as the lualine theme
		MiniStatuslineModeNormal = { fg = p.bg, bg = p.support, bold = true },
		MiniStatuslineModeInsert = { fg = p.bg, bg = p.strong, bold = true },
		MiniStatuslineModeVisual = { fg = p.strong, bg = p.match, bold = true },
		MiniStatuslineModeReplace = { fg = p.bg, bg = p.quiet, bold = true },
		MiniStatuslineModeCommand = { fg = p.bg, bg = p.body, bold = true },
		MiniStatuslineModeOther = { link = "MiniStatuslineModeCommand" },
	}
end
