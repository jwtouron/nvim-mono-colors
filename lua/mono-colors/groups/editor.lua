return function(p)
	-- Since 0.13 a border without a background takes its window's
	local border_bg = vim.fn.has("nvim-0.13") == 0 and p.panel or nil

	return {
		Normal = { fg = p.body, bg = p.base },
		-- Empty, so that unfocused floats keep their own background
		NormalNC = {},
		NormalFloat = { fg = p.body, bg = p.panel },
		FloatBorder = { fg = p.border, bg = border_bg },
		FloatTitle = { fg = p.strong, bg = border_bg, bold = true },
		FloatFooter = { fg = p.quiet, bg = border_bg },
		FloatShadow = { bg = p.match, blend = 80 },
		FloatShadowThrough = { bg = p.match, blend = 100 },

		Cursor = { fg = p.bg, bg = p.strong },
		lCursor = { link = "Cursor" },
		CursorIM = { link = "Cursor" },
		TermCursor = { link = "Cursor" },
		-- Softer than the real cursor, so the primary one stays obvious
		MCursor = { fg = p.bg, bg = p.support },
		MCursorVisual = { fg = p.body, bg = p.mark },
		CursorLine = { bg = p.line },
		CursorColumn = { link = "CursorLine" },
		ColorColumn = { bg = p.panel },

		LineNr = { fg = p.faint },
		CursorLineNr = { fg = p.strong, bg = p.line, bold = true },
		CursorLineSign = { fg = p.quiet, bg = p.line },
		CursorLineFold = { fg = p.quiet, bg = p.line },
		SignColumn = { fg = p.quiet, bg = p.base },
		FoldColumn = { fg = p.faint, bg = p.base },
		Folded = { fg = p.quiet, bg = p.line },
		WinSeparator = { fg = p.border },
		-- The name before 0.10, still used by some plugins
		VertSplit = { link = "WinSeparator" },

		EndOfBuffer = { fg = p.guide },
		NonText = { fg = p.border },
		Whitespace = { fg = p.guide },
		SpecialKey = { fg = p.faint },
		Conceal = { fg = p.quiet },
		Dimmed = { fg = p.quiet },

		-- Sets a foreground so that comments stay readable while selected
		Visual = { fg = p.body, bg = p.select },
		VisualNOS = { link = "Visual" },
		Search = { fg = p.strong, bg = p.match },
		IncSearch = { fg = p.bg, bg = p.strong, bold = true },
		CurSearch = { link = "IncSearch" },
		Substitute = { link = "IncSearch" },
		MatchParen = { fg = p.strong, bg = p.match, bold = true },
		QuickFixLine = { bg = p.mark, bold = true },

		Pmenu = { link = "NormalFloat" },
		PmenuSel = { fg = p.strong, bg = p.select, bold = true },
		PmenuKind = { fg = p.quiet, bg = p.panel },
		PmenuExtra = { fg = p.quiet, bg = p.panel },
		PmenuSbar = { bg = p.line },
		PmenuThumb = { bg = p.border },
		PmenuMatch = { fg = p.strong, bold = true },
		PmenuMatchSel = { fg = p.strong, bold = true, underline = true },
		PmenuBorder = { fg = p.border, bg = p.panel },
		PmenuShadow = { link = "FloatShadow" },
		PmenuShadowThrough = { link = "FloatShadowThrough" },
		WildMenu = { link = "PmenuSel" },

		-- Text that is offered but not accepted yet
		PreInsert = { fg = p.quiet },
		ComplHint = { fg = p.faint, italic = true },
		ComplHintMore = { fg = p.quiet },
		ComplMatchIns = { bold = true },
		SnippetTabstop = { bg = p.mark },
		SnippetTabstopActive = { fg = p.body, bg = p.select, underline = true },

		-- Raised, because every split has a cursorline and only one has the cursor
		StatusLine = { fg = p.strong, bg = p.bar_active, bold = true },
		StatusLineNC = { fg = p.quiet, bg = p.bar },
		-- Hostname over SSH: loud, so you notice you are not on your own machine
		StatusLineRemote = { fg = p.bg, bg = p.support, bold = true },
		TabLine = { fg = p.quiet, bg = p.bar },
		TabLineFill = { bg = p.bar },
		TabLineSel = { fg = p.strong, bg = p.base, bold = true },
		WinBar = { fg = p.body, bg = p.base, bold = true },
		WinBarNC = { fg = p.quiet, bg = p.base },

		MsgArea = { fg = p.body },
		MsgSeparator = { fg = p.border, bg = p.bar },
		StdoutMsg = { fg = p.support },
		StderrMsg = { fg = p.body },
		ModeMsg = { fg = p.body, bold = true },
		-- Also asks the questions, like "Save changes?"
		MoreMsg = { fg = p.body, bold = true },
		Question = { fg = p.strong },
		-- Reversed, because nothing in code is
		ErrorMsg = { fg = p.bg, bg = p.error, bold = true },
		WarningMsg = { fg = p.warn, bold = true },
		OkMsg = { fg = p.ok },
		Directory = { fg = p.strong, bold = true },
		Title = { fg = p.strong, bold = true },

		-- Below an error, which has the same curl in `strong`
		SpellBad = { undercurl = true, sp = p.support },
		SpellCap = { undercurl = true, sp = p.quiet },
		SpellLocal = { undercurl = true, sp = p.quiet },
		SpellRare = { undercurl = true, sp = p.quiet },

		-- Added lines come forward, removed lines recede but stay readable
		DiffAdd = { bg = p.diff_add },
		DiffChange = { bg = p.diff_change },
		DiffText = { fg = p.strong, bg = p.diff_text },
		DiffTextAdd = { fg = p.strong, bg = p.diff_text, bold = true, underline = true },
		DiffDelete = { fg = p.removed, bg = p.diff_delete },
		Added = { fg = p.added },
		Changed = { fg = p.changed },
		Removed = { fg = p.removed },

		-- Patches: the same backgrounds as diff mode
		diffAdded = { fg = p.added, bg = p.diff_add },
		diffRemoved = { fg = p.removed, bg = p.diff_delete },
		diffFile = { link = "Title" },
		diffIndexLine = { fg = p.quiet },

		-- :Termdebug
		debugPC = { fg = p.body, bg = p.select },
		debugBreakpoint = { fg = p.bg, bg = p.strong, bold = true },
	}
end
