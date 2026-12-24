local p = require("mono-colors.palette").get()

-- Modes differ by how bright the mode block is.
local function mode(bg, fg)
	return {
		a = { bg = bg, fg = fg, gui = "bold" },
		b = { bg = p.mark, fg = p.body },
		c = { bg = p.bar, fg = p.quiet },
	}
end

local inactive = { bg = p.bar, fg = p.quiet }

return {
	normal = mode(p.support, p.bg),
	insert = mode(p.strong, p.bg),
	visual = mode(p.match, p.strong),
	replace = mode(p.quiet, p.bg),
	command = mode(p.body, p.bg),
	terminal = mode(p.body, p.bg),
	inactive = { a = inactive, b = inactive, c = inactive },
}
