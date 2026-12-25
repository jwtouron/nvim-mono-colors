return function(p)
	return {
		GitSignsAdd = { link = "Added" },
		GitSignsChange = { link = "Changed" },
		GitSignsDelete = { link = "Removed" },
		-- Staged is done: one quiet tone, the sign's shape tells the kind
		GitSignsStagedAdd = { fg = p.faint },
		GitSignsStagedChange = { fg = p.faint },
		GitSignsStagedDelete = { fg = p.faint },
		GitSignsStagedChangedelete = { fg = p.faint },
		GitSignsStagedTopdelete = { fg = p.faint },
		GitSignsStagedUntracked = { fg = p.faint },

		-- Changed words. The default is the cursor's colour.
		GitSignsAddInline = { link = "DiffText" },
		GitSignsChangeInline = { link = "DiffText" },
		GitSignsDeleteInline = { fg = p.body, bg = p.select },

		-- Always on the cursorline, where `faint` is too dark
		GitSignsCurrentLineBlame = { fg = p.quiet },
	}
end
