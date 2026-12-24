-- Unlisted captures inherit from their parent, e.g. @keyword.return -> @keyword.
return function(p, config)
	local italics = config.italics

	return {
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
		["@variable.builtin"] = { fg = p.quiet, italic = italics.variables },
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
		["@markup.quote"] = { link = "Comment" },
		["@markup.raw"] = { fg = p.support },
		["@markup.link"] = { fg = p.support },
		["@markup.link.label"] = { fg = p.strong },
		["@markup.link.url"] = { fg = p.quiet, underline = true },
		["@markup.list"] = { fg = p.quiet },
		["@markup.list.checked"] = { fg = p.quiet },
		["@markup.list.unchecked"] = { fg = p.strong },

		["@diff.plus"] = { link = "Added" },
		["@diff.minus"] = { link = "Removed" },
		["@diff.delta"] = { link = "Changed" },
	}
end
