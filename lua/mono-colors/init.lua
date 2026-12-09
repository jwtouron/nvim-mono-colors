local colors = require("mono-colors.colors")
local config = require("mono-colors.config")
local theme = {}

local integrations = { "cmp", "gitsigns", "mini", "telescope" }

-- With no hue available, meaning is carried by three signals:
--   brightness  how much a token matters
--   bold        structure: keywords and definitions
--   italic      prose and names: comments, strings, variables
local function editor()
	local bg = config.transparent and "NONE" or colors.bg
	local bar = config.transparent and "NONE" or colors.bg_float

	return {
		Normal = { fg = colors.fg, bg = bg },
		NormalNC = { link = "Normal" },
		NormalFloat = { fg = colors.fg, bg = colors.bg_float },
		-- No background: borders combine with their own window's since 0.13
		FloatBorder = { fg = colors.border },
		FloatTitle = { fg = colors.fg_bright, bold = true },
		FloatFooter = { fg = colors.fg_muted },
		FloatShadow = { bg = colors.bg_search, blend = 80 },
		FloatShadowThrough = { bg = colors.bg_search, blend = 100 },

		Cursor = { fg = colors.bg, bg = colors.fg_bright },
		lCursor = { link = "Cursor" },
		CursorIM = { link = "Cursor" },
		TermCursor = { link = "Cursor" },
		-- Softer than the real cursor, so the primary one stays obvious
		MCursor = { fg = colors.bg, bg = colors.fg_soft },
		MCursorVisual = { fg = colors.fg, bg = colors.bg_raised },
		CursorLine = { bg = colors.bg_line },
		CursorColumn = { link = "CursorLine" },
		ColorColumn = { bg = colors.bg_float },

		LineNr = { fg = colors.line_nr },
		CursorLineNr = { fg = colors.fg_bright, bg = colors.bg_line, bold = true },
		CursorLineSign = { fg = colors.fg_dim, bg = colors.bg_line },
		CursorLineFold = { fg = colors.fg_dim, bg = colors.bg_line },
		SignColumn = { fg = colors.fg_dim, bg = bg },
		FoldColumn = { fg = colors.line_nr, bg = bg },
		Folded = { fg = colors.fg_dim, bg = colors.bg_line },
		WinSeparator = { fg = colors.border },

		EndOfBuffer = { fg = colors.guide },
		NonText = { fg = colors.border },
		Whitespace = { fg = colors.guide },
		SpecialKey = { fg = colors.line_nr },
		Conceal = { fg = colors.fg_muted },
		Dimmed = { fg = colors.fg_muted },

		-- Sets a foreground so that comments stay readable while selected
		Visual = { fg = colors.fg, bg = colors.bg_visual },
		VisualNOS = { link = "Visual" },
		Search = { fg = colors.fg_bright, bg = colors.bg_search },
		IncSearch = { fg = colors.bg, bg = colors.fg_bright, bold = true },
		CurSearch = { link = "IncSearch" },
		Substitute = { link = "IncSearch" },
		MatchParen = { fg = colors.fg_bright, bg = colors.bg_search, bold = true },
		QuickFixLine = { bg = colors.bg_raised, bold = true },

		Pmenu = { link = "NormalFloat" },
		PmenuSel = { fg = colors.fg_bright, bg = colors.bg_visual, bold = true },
		PmenuKind = { fg = colors.fg_dim, bg = colors.bg_float },
		PmenuExtra = { fg = colors.fg_muted, bg = colors.bg_float },
		PmenuSbar = { bg = colors.bg_line },
		PmenuThumb = { bg = colors.border },
		PmenuMatch = { fg = colors.fg_bright, bold = true },
		PmenuMatchSel = { fg = colors.fg_bright, bold = true, underline = true },
		PmenuBorder = { fg = colors.border, bg = colors.bg_float },
		PmenuShadow = { link = "FloatShadow" },
		PmenuShadowThrough = { link = "FloatShadowThrough" },
		WildMenu = { link = "PmenuSel" },

		-- Text that is offered but not accepted yet
		PreInsert = { fg = colors.fg_muted },
		ComplHint = { fg = colors.fg_faint, italic = true },
		ComplHintMore = { fg = colors.fg_muted },
		ComplMatchIns = { bold = true },
		SnippetTabstop = { bg = colors.bg_raised },
		SnippetTabstopActive = { bg = colors.bg_visual, underline = true },

		StatusLine = { fg = colors.fg, bg = bar },
		StatusLineNC = { fg = colors.fg_muted, bg = bar },
		-- Hostname over SSH: loud, so you notice you are not on your own machine
		StatusLineRemote = { fg = colors.bg, bg = colors.fg_soft, bold = true },
		TabLine = { fg = colors.fg_muted, bg = bar },
		TabLineFill = { bg = bar },
		TabLineSel = { fg = colors.fg_bright, bg = bg, bold = true },
		WinBar = { fg = colors.fg, bg = bg, bold = true },
		WinBarNC = { fg = colors.fg_muted, bg = bg },

		MsgArea = { fg = colors.fg },
		MsgSeparator = { fg = colors.border, bg = bar },
		StdoutMsg = { fg = colors.fg_soft },
		StderrMsg = { fg = colors.fg },
		ModeMsg = { fg = colors.fg, bold = true },
		MoreMsg = { fg = colors.fg_soft },
		Question = { fg = colors.fg_bright },
		-- Black on white: the only way to be louder than a keyword
		ErrorMsg = { fg = colors.bg, bg = colors.fg_bright, bold = true },
		WarningMsg = { fg = colors.fg },
		OkMsg = { fg = colors.fg_soft },
		Directory = { fg = colors.fg_bright },
		Title = { fg = colors.fg_bright, bold = true },

		SpellBad = { undercurl = true, sp = colors.fg_bright },
		SpellCap = { undercurl = true, sp = colors.fg_soft },
		SpellLocal = { undercurl = true, sp = colors.fg_muted },
		SpellRare = { undercurl = true, sp = colors.fg_muted },

		-- Added lines come forward, removed lines recede but stay readable
		DiffAdd = { bg = colors.diff_add },
		DiffChange = { bg = colors.diff_change },
		DiffText = { fg = colors.fg_bright, bg = colors.bg_search },
		DiffTextAdd = { fg = colors.fg_bright, bg = colors.bg_search, bold = true, underline = true },
		DiffDelete = { fg = colors.fg_muted, bg = colors.diff_delete },
		Added = { fg = colors.fg_bright },
		Changed = { fg = colors.fg_soft },
		Removed = { fg = colors.fg_muted },

		-- :Termdebug
		debugPC = { bg = colors.bg_visual },
		debugBreakpoint = { fg = colors.bg, bg = colors.fg_bright, bold = true },
	}
end

local function syntax()
	local italics = config.italics

	-- `nocombine` stops the broad @variable capture, which sits underneath most
	-- other captures, from leaking its italic into them.
	local function style(fg, extra)
		return vim.tbl_extend("force", { fg = fg, nocombine = true }, extra or {})
	end

	return {
		Comment = style(colors.fg_muted, { italic = italics.comments }),
		String = style(colors.fg_soft, { italic = italics.strings }),
		Character = { link = "String" },
		SpecialChar = style(colors.fg_bright),
		Number = style(colors.fg, { bold = true }),
		Float = { link = "Number" },
		Boolean = { link = "Number" },
		Constant = style(colors.fg, { bold = true }),

		Identifier = { fg = colors.fg },
		Function = style(colors.fg_bright, { italic = italics.functions }),
		Property = style(colors.fg_soft),
		Type = style(colors.fg_soft),

		Keyword = style(colors.fg_bright, { bold = true, italic = italics.keywords }),
		Statement = { link = "Keyword" },
		Conditional = { link = "Keyword" },
		Repeat = { link = "Keyword" },
		Label = { link = "Keyword" },
		Exception = { link = "Keyword" },
		StorageClass = { link = "Keyword" },
		Structure = { link = "Keyword" },
		PreProc = style(colors.fg_dim, { bold = true }),

		Operator = style(colors.fg_dim),
		Delimiter = style(colors.fg_dim),
		Special = style(colors.fg_soft),
		Tag = style(colors.fg_bright),
		Debug = style(colors.fg_dim),

		Underlined = { underline = true },
		Bold = { bold = true },
		Italic = { italic = true },
		Ignore = { fg = colors.guide },
		Error = { link = "ErrorMsg" },
		Todo = { fg = colors.bg, bg = colors.fg_soft, bold = true },
	}
end

-- Unlisted captures inherit from their parent, e.g. @keyword.return -> @keyword.
local function treesitter()
	local italics = config.italics

	return {
		["@comment"] = { link = "Comment" },
		["@comment.documentation"] = { fg = colors.fg_dim, italic = italics.comments, nocombine = true },
		["@comment.error"] = { link = "Todo" },
		["@comment.warning"] = { link = "Todo" },
		["@comment.todo"] = { link = "Todo" },
		["@comment.note"] = { link = "Todo" },

		["@string"] = { link = "String" },
		["@string.escape"] = { link = "SpecialChar" },
		["@string.regexp"] = { link = "SpecialChar" },
		["@string.documentation"] = { link = "@comment.documentation" },
		["@string.special"] = { link = "Special" },
		["@string.special.url"] = { fg = colors.fg_soft, underline = true },
		["@character"] = { link = "Character" },
		["@number"] = { link = "Number" },
		["@boolean"] = { link = "Boolean" },
		["@constant"] = { link = "Constant" },
		["@constant.builtin"] = { link = "Constant" },

		["@variable"] = { fg = colors.fg, italic = italics.variables },
		["@variable.builtin"] = { fg = colors.fg_dim, italic = italics.variables },
		["@variable.parameter"] = { link = "@variable" },
		["@variable.parameter.builtin"] = { link = "@variable.builtin" },
		["@variable.member"] = { link = "Property" },
		["@property"] = { link = "Property" },

		-- Definitions are bold, calls are not
		["@function"] = {
			fg = colors.fg_bright,
			bold = true,
			italic = italics.functions,
			nocombine = true,
		},
		["@function.call"] = { link = "Function" },
		["@function.builtin"] = { link = "Function" },
		["@function.macro"] = { link = "Function" },
		["@function.method"] = { link = "@function" },
		["@function.method.call"] = { link = "Function" },
		["@constructor"] = { link = "Function" },
		["@constructor.lua"] = { link = "Delimiter" }, -- table braces

		["@type"] = { link = "Type" },
		["@type.builtin"] = { link = "Type" },
		["@type.definition"] = { fg = colors.fg_bright, bold = true, nocombine = true },
		["@module"] = { link = "Type" },
		["@module.builtin"] = { link = "@module" },
		["@attribute"] = { link = "PreProc" },
		["@attribute.builtin"] = { link = "PreProc" },
		["@label"] = { link = "Property" },

		["@keyword"] = { link = "Keyword" },
		["@keyword.directive"] = { link = "PreProc" },
		["@operator"] = { link = "Operator" },
		["@punctuation"] = { link = "Delimiter" },
		["@punctuation.bracket"] = { link = "Delimiter" },
		["@punctuation.special"] = { link = "Delimiter" },

		["@tag"] = { link = "Tag" },
		["@tag.builtin"] = { link = "Tag" },
		["@tag.attribute"] = { link = "Property" },
		["@tag.delimiter"] = { link = "Delimiter" },

		["@markup"] = { fg = colors.fg },
		-- Heading levels step down in brightness, then weight
		["@markup.heading"] = { link = "Title" },
		["@markup.heading.1"] = { fg = colors.fg_bright, bold = true, underline = true },
		["@markup.heading.2"] = { fg = colors.fg_bright, bold = true },
		["@markup.heading.3"] = { fg = colors.fg, bold = true },
		["@markup.heading.4"] = { fg = colors.fg_soft, bold = true },
		["@markup.heading.5"] = { fg = colors.fg_soft },
		["@markup.heading.6"] = { fg = colors.fg_muted },
		["@markup.strong"] = { bold = true },
		["@markup.italic"] = { italic = true },
		["@markup.strikethrough"] = { strikethrough = true },
		["@markup.underline"] = { underline = true },
		["@markup.quote"] = { link = "Comment" },
		["@markup.raw"] = { fg = colors.fg_soft },
		["@markup.link"] = { fg = colors.fg_soft },
		["@markup.link.label"] = { fg = colors.fg_bright },
		["@markup.link.url"] = { fg = colors.fg_muted, underline = true },
		["@markup.list"] = { fg = colors.fg_dim },
		["@markup.list.checked"] = { fg = colors.fg_muted },
		["@markup.list.unchecked"] = { fg = colors.fg_bright },

		["@diff.plus"] = { link = "Added" },
		["@diff.minus"] = { link = "Removed" },
		["@diff.delta"] = { link = "Changed" },
	}
end

local function lsp()
	-- Without `nocombine`, so that @lsp.mod.deprecated can strike it through
	local definition = { fg = colors.fg_bright, bold = true }

	return {
		-- Treesitter already tells these apart in more detail, so stay out of its way
		["@lsp.type.variable"] = {},
		["@lsp.type.comment"] = {},
		["@lsp.type.function"] = {},
		["@lsp.type.method"] = {},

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
		["@lsp.type.enumMember"] = { link = "@constant" },
		["@lsp.type.macro"] = { link = "@function.macro" },
		["@lsp.type.decorator"] = { link = "@attribute" },
		["@lsp.typemod.function.declaration"] = definition,
		["@lsp.typemod.function.definition"] = definition,
		["@lsp.typemod.method.declaration"] = definition,
		["@lsp.typemod.method.definition"] = definition,
		["@lsp.mod.deprecated"] = { strikethrough = true },

		LspReferenceText = { bg = colors.bg_raised },
		LspReferenceRead = { link = "LspReferenceText" },
		LspReferenceTarget = { bg = colors.bg_visual },
		LspReferenceWrite = { bg = colors.bg_raised, underline = true },
		LspSignatureActiveParameter = { fg = colors.fg_bright, bold = true, underline = true },
		LspCodeLens = { fg = colors.fg_faint, italic = true },
		LspCodeLensSeparator = { fg = colors.border },
		LspInlayHint = { fg = colors.fg_faint, italic = true },

		-- Severity is brightness in text and line shape in underlines
		DiagnosticError = { fg = colors.fg_bright, bold = true },
		DiagnosticWarn = { fg = colors.fg },
		DiagnosticInfo = { fg = colors.fg_dim },
		DiagnosticHint = { fg = colors.fg_muted },
		DiagnosticOk = { fg = colors.fg_soft },
		DiagnosticSignError = { link = "ErrorMsg" },
		DiagnosticVirtualTextError = { link = "ErrorMsg" },
		DiagnosticUnderlineError = { undercurl = true, sp = colors.fg_bright },
		DiagnosticUnderlineWarn = { underdashed = true, sp = colors.fg },
		DiagnosticUnderlineInfo = { underdotted = true, sp = colors.fg_dim },
		DiagnosticUnderlineHint = { underdotted = true, sp = colors.fg_muted },
		DiagnosticUnderlineOk = { underdotted = true, sp = colors.fg_soft },
		DiagnosticUnnecessary = { fg = colors.fg_muted },
		DiagnosticDeprecated = { strikethrough = true },
	}
end

-- Follow links inside `groups` to the attributes a group ends up with.
local function resolve(groups, name)
	local group = groups[name]
	while group and group.link do
		group = groups[group.link]
	end
	return group or {}
end

-- Overrides add to a group's style. Use `{}` to clear one or `link` to replace it.
local function apply_overrides(groups)
	local overrides = config.overrides
	if type(overrides) == "function" then
		overrides = overrides()
	end

	local result = vim.tbl_extend("force", {}, groups)
	for name, value in pairs(overrides or {}) do
		if value.link or next(value) == nil then
			result[name] = value
		else
			result[name] = vim.tbl_extend("force", resolve(groups, name), value)
		end
	end
	return result
end

-- Nearest entry in the 256-colour grey ramp, for terminals without truecolor.
local function to_cterm(hex)
	local r, g, b = tostring(hex):match("^#(%x%x)(%x%x)(%x%x)$")
	if not r or r:lower() ~= g:lower() or g:lower() ~= b:lower() then
		return nil
	end

	local value = tonumber(r, 16)
	if value < 4 then
		return 16
	elseif value > 246 then
		return 231
	end
	return math.min(255, 232 + math.max(0, math.floor((value - 8) / 10 + 0.5)))
end

local function set_groups()
	local groups = vim.tbl_extend("error", editor(), syntax(), treesitter(), lsp())
	for _, name in ipairs(integrations) do
		groups = vim.tbl_extend("force", groups, require("mono-colors.integrations." .. name).highlights())
	end

	for group, parameters in pairs(apply_overrides(groups)) do
		local cterm = { ctermfg = to_cterm(parameters.fg), ctermbg = to_cterm(parameters.bg) }
		vim.api.nvim_set_hl(0, group, vim.tbl_extend("keep", parameters, cterm))
	end
end

function theme.setup(values)
	setmetatable(config, { __index = vim.tbl_deep_extend("force", config.defaults, values or {}) })
end

function theme.colorscheme()
	if vim.fn.has("nvim-0.13") == 0 then
		vim.notify("Neovim 0.13+ is required for mono-colors colorscheme", vim.log.levels.ERROR, { title = "mono-colors" })
		return
	end

	vim.cmd("highlight clear")
	if vim.fn.exists("syntax_on") == 1 then
		vim.cmd("syntax reset")
	end

	vim.o.background = "dark"
	vim.g.VM_theme_set_by_colorscheme = true
	vim.g.colors_name = "mono-colors"

	set_groups()
end

return theme
