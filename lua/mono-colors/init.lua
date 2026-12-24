local color = require("mono-colors.color")
local config = require("mono-colors.config")
local palette = require("mono-colors.palette")
local theme = {}

local modules = {
	"groups.editor",
	"groups.syntax",
	"groups.treesitter",
	"groups.lsp",
	"integrations.cmp",
	"integrations.gitsigns",
	"integrations.mini",
	"integrations.telescope",
}

-- The style a group ends up with. Groups the theme leaves alone still inherit:
-- captures from their parent (@keyword.return -> @keyword), others from Neovim's links.
local function resolve(groups, name)
	while name do
		local group = groups[name]
		if group and not group.link then
			return group
		elseif group then
			name = group.link
		elseif name:sub(1, 1) == "@" then
			name = name:match("^(.+)%.[^.]+$")
		else
			name = vim.api.nvim_get_hl(0, { name = name }).link
		end
	end
	return {}
end

-- Overrides add to a group's style. Use `{}` to clear one or `link` to replace it.
local function apply_overrides(groups, p)
	local overrides = config.overrides
	if type(overrides) == "function" then
		overrides = overrides(p)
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

local function set_groups(p)
	local groups = {}
	for _, name in ipairs(modules) do
		groups = vim.tbl_extend("error", groups, require("mono-colors." .. name)(p, config))
	end

	local cterm = vim.defaulttable(color.to_cterm)

	for group, style in pairs(apply_overrides(groups, p)) do
		local fallback = { ctermfg = style.fg and cterm[style.fg], ctermbg = style.bg and cterm[style.bg] }
		vim.api.nvim_set_hl(0, group, vim.tbl_extend("keep", style, fallback))
	end
end

function theme.setup(values)
	values = vim.deepcopy(values or {})
	if type(values.italics) == "boolean" then
		local enabled = values.italics
		values.italics = vim.tbl_map(function()
			return enabled
		end, config.defaults.italics)
	end
	setmetatable(config, { __index = vim.tbl_deep_extend("force", config.defaults, values) })
end

function theme.colorscheme()
	if vim.fn.has("nvim-0.13") == 0 then
		vim.notify("Neovim 0.13+ is required for mono-colors colorscheme", vim.log.levels.ERROR, { title = "mono-colors" })
		return
	end

	-- Built first, so that a bad option leaves the current theme in place
	local p = palette.get()

	vim.cmd("highlight clear")
	if vim.fn.exists("syntax_on") == 1 then
		vim.cmd("syntax reset")
	end

	vim.o.background = "dark"
	vim.g.VM_theme_set_by_colorscheme = true
	vim.g.colors_name = "mono-colors"

	set_groups(p)
end

return theme
