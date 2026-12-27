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

		-- noice borrows the sign, which has a background, for a border
		NoiceCmdlinePopupBorderSearch = { fg = p.warn },
		NoiceCmdlineIconSearch = { fg = p.warn },
	}
end
