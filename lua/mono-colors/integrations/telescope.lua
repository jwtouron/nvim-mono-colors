return function(p)
	return {
		TelescopeNormal = { link = "NormalFloat" },
		TelescopeBorder = { link = "FloatBorder" },
		TelescopeTitle = { link = "FloatTitle" },
		TelescopePromptPrefix = { fg = p.strong, bold = true },
		TelescopePromptCounter = { fg = p.quiet },
		TelescopeMatching = { fg = p.strong, bold = true, underline = true },
		TelescopeSelection = { link = "PmenuSel" },
		TelescopeSelectionCaret = { link = "PmenuSel" },
	}
end
