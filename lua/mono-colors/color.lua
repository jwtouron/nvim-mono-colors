-- Colour maths. Tones are given as perceived lightness (0 black, 1 white), where
-- equal steps look equally far apart. Hue never changes a tone's luminance, so
-- contrast is the same whatever the tint.
local M = {}

local function to_linear(c)
	return c <= 0.04045 and c / 12.92 or ((c + 0.055) / 1.055) ^ 2.4
end

local function to_gamma(c)
	c = math.min(math.max(c, 0), 1)
	return c <= 0.0031308 and c * 12.92 or 1.055 * c ^ (1 / 2.4) - 0.055
end

local function channels(hex)
	local r, g, b = hex:match("^#(%x%x)(%x%x)(%x%x)$")
	return tonumber(r, 16), tonumber(g, 16), tonumber(b, 16)
end

-- WCAG relative luminance
function M.luminance(hex)
	local r, g, b = channels(hex)
	return 0.2126 * to_linear(r / 255) + 0.7152 * to_linear(g / 255) + 0.0722 * to_linear(b / 255)
end

function M.contrast(a, b)
	local x, y = M.luminance(a), M.luminance(b)
	return (math.max(x, y) + 0.05) / (math.min(x, y) + 0.05)
end

-- OKLCH to hex, https://bottosson.github.io/posts/oklab/
local function oklch(lightness, chroma, hue)
	local a, b = chroma * math.cos(math.rad(hue)), chroma * math.sin(math.rad(hue))
	local l = (lightness + 0.3963377774 * a + 0.2158037573 * b) ^ 3
	local m = (lightness - 0.1055613458 * a - 0.0638541728 * b) ^ 3
	local s = (lightness - 0.0894841775 * a - 1.2914855480 * b) ^ 3
	local function byte(c)
		return math.floor(to_gamma(c) * 255 + 0.5)
	end
	return ("#%02X%02X%02X"):format(
		byte(4.0767416621 * l - 3.3077115913 * m + 0.2309699292 * s),
		byte(-1.2684380046 * l + 2.6097574011 * m - 0.3413193965 * s),
		byte(-0.0041960863 * l - 0.7034186147 * m + 1.7076147010 * s)
	)
end

-- Hex colour for a tone. With a hue, search for the lightness whose luminance
-- matches the grey of the same tone.
function M.tone(lightness, chroma, hue)
	if not hue or chroma == 0 or lightness <= 0 or lightness >= 1 then
		return oklch(lightness, 0, 0)
	end

	-- Very dark and very light colours can hold less colour
	chroma = chroma * math.min(1, 2 * lightness, 4 * (1 - lightness))
	local target, low, high = lightness ^ 3, 0, 1
	for _ = 1, 20 do
		local middle = (low + high) / 2
		if M.luminance(oklch(middle, chroma, hue)) < target then
			low = middle
		else
			high = middle
		end
	end
	return oklch(high, chroma, hue)
end

-- The grey with the same luminance
function M.grey(hex)
	return oklch(M.luminance(hex) ^ (1 / 3), 0, 0)
end

-- Nearest 256-colour palette entry, for terminals without truecolor.
function M.to_cterm(hex)
	if type(hex) ~= "string" or not hex:match("^#%x%x%x%x%x%x$") then
		return nil
	end

	local r, g, b = channels(hex)
	local best, best_distance
	local function try(index, x, y, z)
		local distance = (r - x) ^ 2 + (g - y) ^ 2 + (b - z) ^ 2
		if not best or distance < best_distance then
			best, best_distance = index, distance
		end
	end

	local steps = { 0, 95, 135, 175, 215, 255 }
	for i, x in ipairs(steps) do
		for j, y in ipairs(steps) do
			for k, z in ipairs(steps) do
				try(16 + 36 * (i - 1) + 6 * (j - 1) + (k - 1), x, y, z)
			end
		end
	end
	for i = 0, 23 do
		try(232 + i, 8 + 10 * i, 8 + 10 * i, 8 + 10 * i)
	end
	return best
end

return M
