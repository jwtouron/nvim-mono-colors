-- nvim-cmp and blink.cmp. Per-kind groups fall back to the generic kind group.
return function(p)
	return {
		CmpItemAbbr = { fg = p.body },
		CmpItemAbbrDeprecated = { fg = p.quiet, strikethrough = true },
		CmpItemAbbrMatch = { fg = p.strong, bold = true },
		CmpItemAbbrMatchFuzzy = { link = "CmpItemAbbrMatch" },
		CmpItemKind = { fg = p.support },
		-- Set here because cmp derives a wrong colour for it without termguicolors
		CmpItemKindIcon = { link = "CmpItemKind" },
		CmpItemMenu = { fg = p.support, italic = true },

		BlinkCmpLabel = { link = "CmpItemAbbr" },
		BlinkCmpLabelDeprecated = { link = "CmpItemAbbrDeprecated" },
		BlinkCmpLabelMatch = { link = "CmpItemAbbrMatch" },
		BlinkCmpLabelDetail = { link = "CmpItemMenu" },
		BlinkCmpLabelDescription = { link = "CmpItemMenu" },
		BlinkCmpKind = { link = "CmpItemKind" },
		BlinkCmpSource = { link = "CmpItemMenu" },
		BlinkCmpGhostText = { fg = p.faint },
	}
end
