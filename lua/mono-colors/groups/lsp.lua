return function(p)
	-- Without `nocombine`, so that @lsp.mod.deprecated can strike it through
	local definition = { fg = p.strong, bold = true }

	return {
		-- Treesitter already tells these apart in more detail, so stay out of its way
		["@lsp.type.variable"] = {},
		["@lsp.type.comment"] = {},
		["@lsp.type.function"] = {},
		["@lsp.type.method"] = {},
		["@lsp.type.keyword"] = {},
		["@lsp.type.string"] = {},
		["@lsp.type.number"] = {},
		["@lsp.type.operator"] = {},
		["@lsp.type.regexp"] = {},
		["@lsp.type.keyword.lua"] = { link = "@keyword" }, -- ---@class and friends

		["@lsp.type.namespace"] = { link = "@module" },
		["@lsp.type.type"] = { link = "@type" },
		["@lsp.type.class"] = { link = "@type" },
		["@lsp.type.enum"] = { link = "@type" },
		["@lsp.type.interface"] = { link = "@type" },
		["@lsp.type.struct"] = { link = "@type" },
		["@lsp.type.typeParameter"] = { link = "@type" },
		["@lsp.type.modifier"] = { link = "@keyword.modifier" },
		["@lsp.type.parameter"] = { link = "@variable.parameter" },
		["@lsp.type.property"] = { link = "@property" },
		["@lsp.type.field"] = { link = "@property" },
		["@lsp.type.enumMember"] = { link = "@constant" },
		["@lsp.type.constant"] = { link = "@constant" },
		["@lsp.typemod.variable.readonly.go"] = { link = "@constant" }, -- elsewhere also plain `const` variables
		["@lsp.type.macro"] = { link = "@function.macro" },
		["@lsp.type.decorator"] = { link = "@attribute" },
		-- Not for functions: servers also mark parameters and shorthand properties
		["@lsp.typemod.type.declaration"] = definition,
		["@lsp.typemod.type.definition"] = definition,
		["@lsp.typemod.class.declaration"] = definition,
		["@lsp.typemod.enum.declaration"] = definition,
		["@lsp.typemod.interface.declaration"] = definition,
		["@lsp.typemod.struct.declaration"] = definition,
		["@lsp.mod.deprecated"] = { strikethrough = true },

		LspReferenceText = { bg = p.mark },
		LspReferenceRead = { link = "LspReferenceText" },
		LspReferenceTarget = { fg = p.body, bg = p.select },
		LspReferenceWrite = { bg = p.mark, underline = true },
		LspSignatureActiveParameter = { fg = p.strong, bold = true, underline = true },
		LspCodeLens = { fg = p.faint, italic = true },
		LspCodeLensSeparator = { fg = p.border },
		LspInlayHint = { fg = p.faint, italic = true },

		-- Severity is brightness in text and line shape in underlines
		DiagnosticError = { fg = p.error, bold = true },
		DiagnosticWarn = { fg = p.warn },
		DiagnosticInfo = { fg = p.info },
		DiagnosticHint = { fg = p.hint },
		DiagnosticOk = { fg = p.ok },
		-- Beside code, brightness alone reads as more code: errors are reversed, warnings raised
		DiagnosticSignError = { link = "ErrorMsg" },
		DiagnosticSignWarn = { fg = p.warn, bg = p.select },
		DiagnosticVirtualTextError = { link = "ErrorMsg" },
		DiagnosticVirtualTextWarn = { link = "DiagnosticSignWarn" },
		DiagnosticUnderlineError = { undercurl = true, sp = p.error },
		DiagnosticUnderlineWarn = { underdashed = true, sp = p.warn },
		DiagnosticUnderlineInfo = { underdotted = true, sp = p.info },
		DiagnosticUnderlineHint = { underdotted = true, sp = p.hint },
		DiagnosticUnderlineOk = { underdotted = true, sp = p.ok },
		DiagnosticUnnecessary = { fg = p.quiet },
		DiagnosticDeprecated = { strikethrough = true },
	}
end
