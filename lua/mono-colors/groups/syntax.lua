-- Each signal means one thing, so any token can be explained by its style:
--   brightness  how much it matters (see palette.lua)
--   bold        structure: keywords, and the place where something is defined
--   italic      words and names: comments, strings, variables
return function(p, config)
	local italics = config.italics

	-- `nocombine` stops the broad @variable capture, which sits underneath most
	-- other captures, from leaking its italic into them.
	local function style(fg, extra)
		return vim.tbl_extend("force", { fg = fg, nocombine = true }, extra or {})
	end

	return {
		-- strong: names you look for
		Definition = style(p.strong, { bold = true, italic = italics.functions }),
		Function = style(p.strong, { italic = italics.functions }),

		-- body: the logic itself
		Keyword = style(p.body, { bold = true, italic = italics.keywords }),
		Statement = { link = "Keyword" },
		Conditional = { link = "Keyword" },
		Repeat = { link = "Keyword" },
		Label = { link = "Keyword" },
		Exception = { link = "Keyword" },
		StorageClass = { link = "Keyword" },
		Structure = { link = "Keyword" },
		PreProc = { link = "Keyword" },
		Tag = { link = "Keyword" },
		Identifier = { fg = p.body },
		Constant = style(p.body),
		Number = { link = "Constant" },
		Float = { link = "Constant" },
		Boolean = { link = "Constant" },
		SpecialChar = style(p.body),

		-- support: describes or belongs to something else
		Type = style(p.support),
		Property = style(p.support),
		String = style(p.support, { italic = italics.strings }),
		Character = { link = "String" },
		Special = style(p.support),

		-- quiet: needed by the parser, skipped by the reader
		Comment = style(p.quiet, { italic = italics.comments }),
		Operator = style(p.quiet),
		Delimiter = style(p.quiet),
		Debug = style(p.quiet),

		Underlined = { underline = true },
		Bold = { bold = true },
		Italic = { italic = true },
		Ignore = { fg = p.guide },
		Error = { link = "ErrorMsg" },
		Todo = style(p.bg, { bg = p.support, bold = true }),
	}
end
