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
	"integrations.snacks",
	"integrations.telescope",
}

-- The group Neovim links a group to, if any
local function link_of(name)
	if vim.api.nvim_get_hl then
		return vim.api.nvim_get_hl(0, { name = name }).link
	end
	-- 0.8
	if vim.fn.hlexists(name) == 1 then
		return vim.api.nvim_exec("highlight " .. name, true):match("links to (%S+)")
	end
end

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
			name = link_of(name)
		end
	end
	return {}
end

-- Read and try out the overrides in a namespace that is never shown, so that a mistake
-- is reported by name before anything changes.
local function get_overrides(p)
	local overrides = config.overrides
	if type(overrides) == "function" then
		overrides = overrides(p) or {}
	end

	local ns = vim.api.nvim_create_namespace("mono-colors.check")
	for name, value in pairs(overrides) do
		local ok, message = pcall(vim.api.nvim_set_hl, ns, name, value)
		if not ok then
			error(("mono-colors: bad override for %s: %s"):format(name, message), 0)
		end
	end
	return overrides
end

-- Overrides add to a group's style. Use `{}` to clear one or `link` to replace it.
local function apply_overrides(groups, overrides)
	local result = vim.tbl_extend("force", {}, groups)
	for name, value in pairs(overrides) do
		if value.link or next(value) == nil then
			result[name] = value
		else
			result[name] = vim.tbl_extend("force", resolve(groups, name), value)
		end
	end
	return result
end

local function set_groups(p, overrides)
	local groups = {}
	for _, name in ipairs(modules) do
		groups = vim.tbl_extend("error", groups, require("mono-colors." .. name)(p, config))
	end

	-- Not vim.defaulttable, which passes no key before 0.9
	local cterm = setmetatable({}, {
		__index = function(cache, hex)
			-- nil for "NONE", so do not read it back through this function
			local index = color.to_cterm(hex)
			rawset(cache, hex, index)
			return index
		end,
	})
	-- 256 colours have too few dark hues to tell layers apart, but plenty of greys
	for _, name in ipairs(palette.layers) do
		cterm[p[name]] = color.to_cterm(color.grey(p[name]))
	end

	for group, style in pairs(apply_overrides(groups, overrides)) do
		local fallback = { ctermfg = style.fg and cterm[style.fg], ctermbg = style.bg and cterm[style.bg] }
		vim.api.nvim_set_hl(0, group, vim.tbl_extend("keep", style, fallback))
	end
end

-- A misspelt option would otherwise do nothing, without a word
local function validate(values, defaults, prefix)
	for name, value in pairs(values) do
		local default = defaults[name]
		if default == nil then
			local names = vim.tbl_keys(defaults)
			table.sort(names)
			error(("mono-colors: unknown option %s%s, use one of: %s"):format(prefix, name, table.concat(names, ", ")), 0)
		end
		-- palette.lua checks the value of tint
		local ok = type(value) == type(default) or name == "tint" or (name == "overrides" and type(value) == "function")
		if not ok then
			error(("mono-colors: %s%s must be a %s, not %s"):format(prefix, name, type(default), vim.inspect(value)), 0)
		end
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
	validate(values, config.defaults, "")
	validate(values.italics or {}, config.defaults.italics, "italics.")
	setmetatable(config, { __index = vim.tbl_deep_extend("force", config.defaults, values) })
end

function theme.colorscheme()
	if vim.fn.has("nvim-0.8") == 0 then
		vim.notify("Neovim 0.8+ is required for mono-colors colorscheme", vim.log.levels.ERROR, { title = "mono-colors" })
		return
	end

	-- Built first, so that a bad option leaves the current theme in place
	local p = palette.get()
	local overrides = get_overrides(p)

	vim.cmd("highlight clear")
	if vim.fn.exists("syntax_on") == 1 then
		vim.cmd("syntax reset")
	end

	vim.o.background = "dark"
	vim.g.VM_theme_set_by_colorscheme = true
	vim.g.colors_name = "mono-colors"
	-- :terminal keeps the terminal's own colours, not those of the previous theme
	for i = 0, 15 do
		vim.g["terminal_color_" .. i] = nil
	end

	set_groups(p, overrides)
end

return theme
