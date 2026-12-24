return function(p)
	return {
		GitSignsAdd = { link = "Added" },
		GitSignsChange = { link = "Changed" },
		GitSignsDelete = { link = "Removed" },
		GitSignsCurrentLineBlame = { fg = p.faint, italic = true },
	}
end
