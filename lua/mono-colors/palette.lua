local color = require("mono-colors.color")
local config = require("mono-colors.config")

local M = {}

M.hues = { rose = 10, amber = 75, green = 145, ice = 230, violet = 300 }

-- Every tone and the reason it exists. Values are perceived lightness.
M.tones = {
	-- Text: five levels, 0.109 apart. The bottom two sit on the WCAG AA (4.5:1) and
	-- AAA (7:1) thresholds, which fixes the whole scale.
	faint = 0.564, -- look it up when needed: line numbers, inlay hints
	quiet = 0.673, -- skip while scanning: comments, punctuation, operators
	support = 0.782, -- describes something else: types, properties, strings
	body = 0.891, -- what you read: variables, values, keywords
	strong = 1.00, -- what you look for: functions, headings, errors

	-- Layers behind text: 0.05 apart. All text except `faint` stays above 4.5:1.
	bg = 0,
	panel = 0.18, -- beside the code: floats, statusline
	line = 0.23, -- where you are: cursorline
	mark = 0.28, -- related to the cursor: references

	-- Overlays on text: 0.08 apart. Too bright for `quiet`, so they set their own text.
	select = 0.36, -- what you chose
	match = 0.44, -- what you searched for

	-- Lines, not text
	guide = 0.30, -- barely there: indent guides, whitespace
	border = 0.495, -- 3:1 on `panel`, the WCAG minimum for interface edges
}

-- Everything that is only ever a background
M.layers = { "panel", "line", "mark", "select", "match", "diff_delete", "diff_change", "diff_add", "diff_text" }

-- Meanings that brightness alone tells poorly. Grey unless `signals` is on, then
-- coloured at the tone given here.
local signals = {
	error = { grey = "strong", tone = "support", hue = 25 },
	warn = { grey = "body", tone = "support", hue = 80 },
	info = { grey = "support", tone = "support", hue = 240 },
	hint = { grey = "quiet", tone = "quiet", hue = 190 },
	ok = { grey = "support", tone = "support", hue = 150 },

	added = { grey = "strong", tone = "support", hue = 150 },
	changed = { grey = "support", tone = "support", hue = 80 },
	removed = { grey = "quiet", tone = "quiet", hue = 25 },

	-- Lines step forward as they matter more: gone, edited, new
	diff_delete = { grey = "panel", tone = "line", hue = 25 },
	diff_change = { grey = "line", tone = "line", hue = 80 },
	diff_add = { grey = "mark", tone = "mark", hue = 150 },
	diff_text = { grey = "match", tone = "match", hue = 80 },
}

local function resolve_tint(tint)
	if not tint then
		return nil
	end
	local hue = type(tint) == "number" and tint or M.hues[tint]
	if not hue then
		local names = vim.tbl_keys(M.hues)
		table.sort(names)
		error(("mono-colors: unknown tint %s, use a hue from 0 to 360 or one of: %s"):format(
			vim.inspect(tint),
			table.concat(names, ", ")
		), 0)
	end
	return hue
end

function M.get()
	local hue = resolve_tint(config.tint)
	local palette = {}

	for name, lightness in pairs(M.tones) do
		-- With signals on, colour behind text always means something, so layers stay grey
		local layer = lightness < M.tones.border
		palette[name] = color.tone(lightness, 0.09, not (layer and config.signals) and hue or nil)
	end
	for name, signal in pairs(signals) do
		palette[name] = config.signals and color.tone(M.tones[signal.tone], 0.12, signal.hue) or palette[signal.grey]
	end

	-- Backgrounds that disappear in transparent mode
	palette.base = config.transparent and "NONE" or palette.bg
	palette.bar = config.transparent and "NONE" or palette.panel
	palette.bar_active = config.transparent and "NONE" or palette.mark

	-- A misspelt name in `overrides` would otherwise clear the group without a word
	return setmetatable(palette, {
		__index = function(_, name)
			error(("mono-colors: the palette has no tone named %s"):format(vim.inspect(name)), 0)
		end,
	})
end

return M
