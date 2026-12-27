-- Unlisted captures inherit from their parent, e.g. @keyword.return -> @keyword.
return function(p, config)
	local italics = config.italics

	local groups = {
		["@comment"] = { link = "Comment" },
		["@comment.error"] = { link = "Todo" },
		["@comment.warning"] = { link = "Todo" },
		["@comment.todo"] = { link = "Todo" },
		["@comment.note"] = { link = "Todo" },

		["@string"] = { link = "String" },
		["@string.escape"] = { link = "SpecialChar" },
		["@string.regexp"] = { link = "SpecialChar" },
		["@string.documentation"] = { link = "Comment" },
		["@string.special"] = { link = "Special" },
		["@string.special.url"] = { fg = p.support, underline = true },
		["@character"] = { link = "Character" },
		["@number"] = { link = "Number" },
		["@boolean"] = { link = "Boolean" },
		["@constant"] = { link = "Constant" },
		["@constant.builtin"] = { link = "Constant" },

		["@variable"] = { fg = p.body, italic = italics.variables },
		["@variable.builtin"] = { fg = p.quiet, nocombine = true }, -- this, self: not italic, or they look like comments
		["@variable.parameter"] = { link = "@variable" },
		["@variable.parameter.builtin"] = { link = "@variable.builtin" },
		["@variable.member"] = { link = "Property" },
		["@property"] = { link = "Property" },

		-- Definitions are bold, calls are not
		["@function"] = { link = "Definition" },
		["@function.call"] = { link = "Function" },
		["@function.builtin"] = { link = "Function" },
		["@function.macro"] = { link = "Function" },
		["@function.method"] = { link = "@function" },
		["@function.method.call"] = { link = "Function" },
		["@constructor"] = { link = "Function" },
		["@constructor.lua"] = { link = "Delimiter" }, -- table braces

		["@type"] = { link = "Type" },
		["@type.builtin"] = { link = "Type" },
		["@type.definition"] = { link = "Definition" },
		["@module"] = { link = "Type" },
		["@module.builtin"] = { link = "@module" },
		["@attribute"] = { link = "Special" },
		["@attribute.builtin"] = { link = "Special" },
		["@label"] = { link = "Property" },

		["@keyword"] = { link = "Keyword" },
		["@operator"] = { link = "Operator" },
		["@punctuation"] = { link = "Delimiter" },
		["@punctuation.bracket"] = { link = "Delimiter" },
		["@punctuation.special"] = { link = "Delimiter" },

		["@tag"] = { link = "Tag" },
		["@tag.builtin"] = { link = "Tag" },
		["@tag.attribute"] = { link = "Property" },
		["@tag.delimiter"] = { link = "Delimiter" },

		["@markup"] = { fg = p.body },
		-- Heading levels step down in brightness, then weight
		["@markup.heading"] = { link = "Title" },
		["@markup.heading.1"] = { fg = p.strong, bold = true, underline = true },
		["@markup.heading.2"] = { fg = p.strong, bold = true },
		["@markup.heading.3"] = { fg = p.body, bold = true },
		["@markup.heading.4"] = { fg = p.support, bold = true },
		["@markup.heading.5"] = { fg = p.support },
		["@markup.heading.6"] = { fg = p.quiet },
		["@markup.strong"] = { bold = true },
		["@markup.italic"] = { italic = true },
		["@markup.strikethrough"] = { strikethrough = true },
		["@markup.underline"] = { underline = true },
		["@markup.quote"] = { fg = p.support, italic = true },
		["@markup.raw"] = { fg = p.support },
		["@markup.link"] = { fg = p.support },
		["@markup.link.label"] = { fg = p.strong },
		["@markup.link.url"] = { fg = p.quiet, underline = true },
		["@markup.list"] = { fg = p.quiet },
		["@markup.list.checked"] = { fg = p.quiet },
		["@markup.list.unchecked"] = { fg = p.strong },

		["@diff.plus"] = { link = "diffAdded" },
		["@diff.minus"] = { link = "diffRemoved" },
		["@diff.delta"] = { link = "Changed" },

		-- Languages whose captures mean something else than usual
		["@function.css"] = { link = "Function" }, -- var() and url() are calls
		["@variable.builtin.bash"] = { link = "@variable" }, -- PATH, HOME
		-- Keys are what you read in data files, not a description of something else
		["@property.json"] = { link = "Constant" },
		["@property.yaml"] = { link = "Constant" },
		-- In patches the file name matters, not the header around it
		["@keyword.diff"] = { fg = p.quiet },
		["@string.special.path.diff"] = { link = "Title" },
		["@label.vimdoc"] = { link = "Definition" }, -- help tags
		["@markup.link.vimdoc"] = { fg = p.support, underline = true },
	}

	-- Capture names used by the queries of Neovim 0.9 and older
	if vim.fn.has("nvim-0.10") == 0 then
		for capture, group in pairs({
			["@field"] = "Property",
			["@namespace"] = "@module",
			["@namespace.builtin"] = "@module",
			["@parameter"] = "@variable",
			["@type.qualifier"] = "@keyword",
			["@string.regex"] = "SpecialChar",
			["@constant.macro"] = "Constant",
			["@symbol"] = "Constant",
			["@text.literal"] = "@markup.raw",
			["@text.reference"] = "@markup.link.vimdoc",
			["@text.uri"] = "@markup.link.url",
			["@text.title"] = "@markup.heading",
			["@text.title.1"] = "@markup.heading.1",
			["@text.title.2"] = "@markup.heading.2",
			["@text.title.3"] = "@markup.heading.3",
			["@label.help"] = "Definition",
			["@text.strong"] = "@markup.strong",
			["@text.emphasis"] = "@markup.italic",
			["@text.strike"] = "@markup.strikethrough",
			["@text.quote"] = "@markup.quote",
			["@text.note"] = "Todo",
			["@text.warning"] = "Todo",
			["@text.danger"] = "Todo",
			["@text.diff.add"] = "diffAdded",
			["@text.diff.delete"] = "diffRemoved",
		}) do
			groups[capture] = { link = group }
		end
	end

	return groups
end
