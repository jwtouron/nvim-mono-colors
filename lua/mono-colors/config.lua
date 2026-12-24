local config = {
	defaults = {
		-- Let the terminal background show through
		transparent = false,
		-- One hue for the whole theme: a name from palette.lua, 0-360, or false for grey
		tint = false,
		-- Colour diffs and diagnostics, the only places where hue adds meaning
		signals = false,
		-- Or true / false for all of them
		italics = {
			comments = true,
			keywords = false,
			functions = false,
			strings = true,
			variables = true,
		},
		-- Highlight groups to adjust, or a function that takes the palette and returns them
		overrides = {},
	},
}

setmetatable(config, { __index = config.defaults })

return config
