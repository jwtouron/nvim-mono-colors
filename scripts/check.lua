-- Checks the rules in palette.lua for every tint. Run from the repository root:
--   nvim --clean -l scripts/check.lua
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
			check(not group.link or vim.fn.hlexists(group.link) == 1, label .. ": " .. name .. " links to nothing")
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

print(failures == 0 and "All checks passed" or failures .. " checks failed")
os.exit(failures == 0 and 0 or 1)
