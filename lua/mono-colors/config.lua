local config = {
	defaults = {
		-- Let the terminal background show through
		transparent = false,
		italics = {
			comments = true,
			keywords = false,
			functions = false,
			strings = true,
			variables = true,
		},
		-- Highlight groups to adjust, or a function returning them
		overrides = {},
	},
}

setmetatable(config, { __index = config.defaults })

return config
