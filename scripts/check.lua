-- Checks the rules in palette.lua for every tint. Run from the repository root:
--   nvim --clean -l scripts/check.lua
-- Needs Neovim 0.9 or newer.
vim.opt.rtp:prepend(vim.fn.getcwd())
local color = require("mono-colors.color")
local palette = require("mono-colors.palette")
local theme = require("mono-colors")

local failures = 0
local function check(ok, message)
	if not ok then
		failures = failures + 1
		print("FAIL " .. message)
	end
end

local function at_least(p, fg, bg, minimum, label)
	local ratio = color.contrast(p[fg], p[bg])
	check(ratio >= minimum - 0.01, ("%s: %s on %s is %.2f, needs %.1f"):format(label, fg, bg, ratio, minimum))
end

-- Linking to a missing group creates it empty, so existence says nothing
local function defined(name)
	while name do
		if next(vim.api.nvim_get_hl(0, { name = name })) then
			return true
		end
		name = name:sub(1, 1) == "@" and name:match("^(.+)%.[^.]+$") or nil
	end
	return false
end

local tints = { false }
for hue = 0, 345, 15 do
	tints[#tints + 1] = hue
end

for _, tint in ipairs(tints) do
	for _, signals in ipairs({ false, true }) do
		local label = ("tint=%s signals=%s"):format(tint, signals)
		theme.setup({ tint = tint, signals = signals })
		vim.cmd.colorscheme("mono-colors")
		local p = palette.get()

		for _, bg in ipairs({ "bg", "panel", "line", "mark", "diff_delete", "diff_change", "diff_add" }) do
			for _, fg in ipairs({ "quiet", "support", "body", "strong" }) do
				at_least(p, fg, bg, 4.5, label)
			end
		end
		at_least(p, "faint", "bg", 4.5, label)
		at_least(p, "quiet", "bg", 7, label)
		at_least(p, "border", "bg", 3, label)
		at_least(p, "border", "panel", 3, label)
		at_least(p, "body", "select", 4.5, label)
		at_least(p, "support", "select", 4.5, label)
		check(not signals or p.diff_change ~= p.line and color.contrast(p.line, "#1D1D1D") < 1.01, label .. ": layers must stay grey")
		at_least(p, "strong", "match", 4.5, label)
		at_least(p, "strong", "diff_text", 4.5, label)
		at_least(p, "removed", "diff_delete", 4.5, label)
		for _, name in ipairs({ "error", "warn", "info", "hint", "ok", "added", "changed", "removed" }) do
			at_least(p, name, "panel", 4.5, label)
		end

		for name, group in pairs(vim.api.nvim_get_hl(0, {})) do
			check(not group.link or defined(group.link), label .. ": " .. name .. " links to nothing")
		end

		-- 256 colours: layers that can meet must stay apart
		local seen = {}
		for _, name in ipairs({ "Normal", "CursorLine", "DiffAdd", "DiffText", "Visual" }) do
			local bg = vim.api.nvim_get_hl(0, { name = name, link = false }).ctermbg
			check(not seen[bg], ("%s: %s and %s are both %s in 256 colours"):format(label, name, seen[bg], bg))
			seen[bg] = name
		end
	end
end

-- Options
local function style_of(options, name)
	theme.setup(options)
	vim.cmd.colorscheme("mono-colors")
	return vim.api.nvim_get_hl(0, { name = name, link = false })
end

local inherited = style_of({ overrides = { ["@keyword.return"] = { italic = true } } }, "@keyword.return")
check(inherited.bold and inherited.italic and inherited.fg, "overrides keep the style of a parent capture")
check(style_of({ overrides = { DiagnosticSignWarn = { bold = true } } }, "DiagnosticSignWarn").fg, "overrides follow Neovim's links")
check(style_of({ overrides = { Normal = { fg = "#FF0000" } } }, "Normal").ctermfg == 196, "custom colours get a 256-colour fallback")
check(not style_of({ italics = false }, "Comment").italic, "italics = false turns all italics off")
check(style_of({ italics = true }, "Keyword").italic, "italics = true turns all italics on")

local transparent = style_of({ transparent = true }, "StatusLine")
check(not transparent.bg and not style_of({ transparent = true }, "Normal").bg, "transparent = true leaves no background")

-- Mistakes are reported, and leave the current theme alone
for _, options in ipairs({ { italic = false }, { italics = { coments = true } }, { italics = "yes" }, { signals = 1 }, { overrides = 1 } }) do
	check(not pcall(theme.setup, options), "setup accepts " .. vim.inspect(options))
end
for name, options in pairs({
	["an unknown tint"] = { tint = "mauve" },
	["a bad colour"] = { overrides = { String = { fg = "nope" } } },
	["a bad attribute"] = { overrides = { String = { itallic = true } } },
	["a value that is no table"] = { overrides = { String = false } },
	["an unknown tone"] = { overrides = function(p) return { String = { fg = p.typo } } end },
}) do
	vim.cmd.colorscheme("habamax")
	theme.setup(options)
	check(not pcall(vim.cmd.colorscheme, "mono-colors"), "no error for " .. name)
	check(vim.g.colors_name == "habamax", name .. " leaves a half-loaded theme")
end

-- Queries must fit the installed parsers, or they break highlighting for the language
vim.opt.rtp:append(vim.fn.getcwd() .. "/after")
vim.opt.rtp:append(vim.fn.stdpath("data") .. "/site")
local skipped = {}
for language in vim.fs.dir("after/queries") do
	-- Before 0.11 a missing parser raises and success returns nothing
	local has_parser = #vim.api.nvim_get_runtime_file("parser/" .. language .. ".*", false) > 0
	local ok_add, added = pcall(vim.treesitter.language.add or vim.treesitter.require_language, language)
	if has_parser and ok_add and added ~= false then
		local file = ("after/queries/%s/highlights.scm"):format(language)
		local ok, message = pcall(vim.treesitter.query.parse, language, table.concat(vim.fn.readfile(file), "\n"))
		check(ok, ("%s: %s"):format(file, message))
	else
		skipped[#skipped + 1] = language
	end
end
if #skipped > 0 then
	print("Queries not checked, parser missing: " .. table.concat(skipped, ", "))
end

print(failures == 0 and "All checks passed" or failures .. " checks failed")
os.exit(failures == 0 and 0 or 1)
