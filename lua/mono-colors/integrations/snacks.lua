return function(p)
	return {
		SnacksPickerMatch = { fg = p.strong, bold = true, underline = true },
		SnacksIndent = { fg = p.guide },
		SnacksIndentScope = { fg = p.border },

		-- Linked to NonText, which is too dim for names
		SnacksPickerDir = { fg = p.quiet },
		SnacksPickerGitStatusUntracked = { fg = p.quiet },

		-- Unchanged lines must not look changed
		SnacksDiffContext = { link = "NormalFloat" },
		SnacksDiffContextLineNr = { link = "LineNr" },

		-- Lines and line numbers on a panel, where `faint` is too dim
		SnacksPickerTree = { fg = p.border },
		SnacksPickerCol = { fg = p.quiet },

		-- The GitHub views hard-code GitHub's colours
		SnacksGhGreen = { fg = p.added },
		SnacksGhRed = { fg = p.removed },
		SnacksGhPurple = { fg = p.support },
		SnacksGhGray = { fg = p.quiet },

		-- The signs have backgrounds, which an icon should not
		SnacksNotifierIconError = { fg = p.error },
		SnacksNotifierIconWarn = { fg = p.warn },

		-- noice borrows the sign, which has a background, for a border
		NoiceCmdlinePopupBorderSearch = { fg = p.warn },
		NoiceCmdlineIconSearch = { fg = p.warn },
	}
end
