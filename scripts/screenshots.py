#!/usr/bin/env python3
"""Rebuild the images in assets/ from the current theme.

Needs Neovim 0.13, tmux, Pillow and the JetBrains Mono Nerd Font.
Run from anywhere: python scripts/screenshots.py
"""
import re, subprocess, tempfile, time, uuid
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
COLS, ROWS, CW, CH, PAD = 84, 31, 8.4, 20, 15

OLD = """-- Fetch users and keep a small cache
local M = {}
local MAX_RETRIES = 3

---@class User
---@field name string
---@field active boolean

--- Load a user by id
---@param id integer
---@return User?
function M.load(id, opts)
  opts = opts or { strict = true }
  local user = client.get("/users/" .. id)

  if user == nil and opts.strict then
    error("missing user\\n" .. id)
  end

  for attempt = 1, MAX_RETRIES do
    local stale = os.time() - 60 * 5
    print(string.format("try %d", attempt))
  end

  -- TODO: evict old entries
  return setmetatable(user, { active = true })
end

return M
"""
NEW = (OLD.replace("RETRIES = 3", "RETRIES = 5").replace("---@return User?\n", "")
       .replace('"try %d"', '"attempt %d"').replace("entries\n", "entries\n  cache[id] = user\n"))

SETUP = """
vim.opt.rtp:prepend(%r)
vim.opt.rtp:append(%r .. "/after")
vim.o.termguicolors, vim.o.number, vim.o.cursorline = true, true, true
vim.o.signcolumn, vim.o.swapfile, vim.o.showmode = "yes", false, false
vim.o.ruler, vim.o.laststatus, vim.o.shortmess = true, 2, vim.o.shortmess .. "F"
require("mono-colors").setup(%s)
vim.cmd.colorscheme("mono-colors")
vim.diagnostic.config({ virtual_text = { spacing = 4 }, signs = true, underline = true })
vim.cmd.edit("demo.lua")
vim.treesitter.start(0, "lua")
local function at(row, word, severity, message)
  local col = vim.fn.getline(row):find(word, 1, true) - 1
  return { lnum = row - 1, col = col, end_col = col + #word, severity = severity, message = message }
end
local s = vim.diagnostic.severity
vim.diagnostic.set(vim.api.nvim_create_namespace("demo"), 0, {
  at(14, "client", s.ERROR, "undefined global `client`"),
  at(21, "stale", s.WARN, "unused local `stale`"),
  at(26, "return", s.HINT, "can be simplified"),
})
if %s then
  vim.cmd("diffthis | rightbelow vsplit demo_new.lua")
  vim.treesitter.start(0, "lua")
  vim.cmd("diffthis | wincmd p")
  vim.cmd("windo set nofoldenable foldcolumn=0 cursorline")
  vim.cmd("1wincmd w")
end
"""


def font(style):
    query = "JetBrainsMono Nerd Font Mono:style=" + style
    return ImageFont.truetype(subprocess.check_output(["fc-match", "-f", "%{file}", query], text=True), 14)


FONTS = {(False, False): font("Regular"), (True, False): font("Bold"),
         (False, True): font("Italic"), (True, True): font("Bold Italic")}


def capture(options, diff):
    with tempfile.TemporaryDirectory() as tmp:
        Path(tmp, "demo.lua").write_text(OLD)
        Path(tmp, "demo_new.lua").write_text(NEW)
        Path(tmp, "init.lua").write_text(SETUP % (str(ROOT), str(ROOT), options, str(diff).lower()))
        Path(tmp, "tmux.conf").write_text(
            'set -g status off\nset -g default-terminal "tmux-256color"\n'
            'set -as terminal-features ",*:RGB:usstyle"\n')
        tmux = ["tmux", "-L", "shot-" + uuid.uuid4().hex, "-f", f"{tmp}/tmux.conf"]
        subprocess.run(tmux + ["new-session", "-d", "-x", str(COLS), "-y", str(ROWS), "-c", tmp,
                               "nvim --clean -i NONE -c 'luafile init.lua'"], check=True)
        try:
            time.sleep(2)
            return subprocess.check_output(tmux + ["capture-pane", "-e", "-p", "-N"], text=True)
        finally:
            subprocess.run(tmux + ["kill-server"])


def parse(screen):
    """Yield (row, column, character, style) from captured text with SGR escapes."""
    plain = dict(fg="#FFFFFF", bg="#000000", bold=False, italic=False, reverse=False, line=0, sp=None)
    style = dict(plain)
    for row, text in enumerate(screen.split("\n")[:ROWS]):
        col = 0
        for escape, char in re.findall(r"\x1b\[([0-9;:]*)m|([^\x1b])", text):
            if char:
                yield row, col, char, dict(style)
                col += 1
                continue
            codes = iter(escape.split(";") if escape else ["0"])
            for code in codes:
                head, *sub = code.split(":")
                n = int(head or 0)
                if n in (38, 48, 58):
                    if sub:
                        rgb = [int(v) for v in sub[1:] if v][-3:]
                    else:
                        assert next(codes) == "2", "expected truecolor"
                        rgb = [int(next(codes)) for _ in range(3)]
                    style[{38: "fg", 48: "bg", 58: "sp"}[n]] = "#%02x%02x%02x" % tuple(rgb)
                elif n == 0:
                    style = dict(plain)
                elif n in (1, 22):
                    style["bold"] = n == 1
                elif n in (3, 23):
                    style["italic"] = n == 3
                elif n in (7, 27):
                    style["reverse"] = n == 7
                elif n == 4:
                    style["line"] = int(sub[0]) if sub else 1
                elif n == 24:
                    style["line"] = 0
                elif n in (39, 49, 59):
                    key = {39: "fg", 49: "bg", 59: "sp"}[n]
                    style[key] = plain[key]


def panel(options, diff=False):
    image = Image.new("RGB", (736, 650), "black")
    draw = ImageDraw.Draw(image)
    cells = list(parse(capture(options, diff)))
    colours = lambda s: (s["bg"], s["fg"]) if s["reverse"] else (s["fg"], s["bg"])
    for row, col, _, s in cells:
        x, y = PAD + round(col * CW), PAD + row * CH
        draw.rectangle((x, y, PAD + round((col + 1) * CW) - 1, y + CH - 1), fill=colours(s)[1])
    for row, col, char, s in cells:
        x, y = PAD + col * CW, PAD + row * CH
        fg = colours(s)[0]
        draw.text((x, y + 1), char, font=FONTS[s["bold"], s["italic"]], fill=fg)
        if s["line"]:
            # 1 straight, 3 curl, 4 dotted, 5 dashed
            for i in range(8):
                if s["line"] == 4 and i % 2 or s["line"] == 5 and i % 4 == 3:
                    continue
                lift = (0, 1, 2, 1)[i % 4] if s["line"] == 3 else 0
                draw.point((round(x) + i, y + CH - 2 - lift), fill=s["sp"] or fg)
    draw.rectangle((0, 0, 735, 649), outline="#444444")
    return image


def grid(name, panels):
    image = Image.new("RGB", (1560, 1420), "#1c1c1c")
    draw = ImageDraw.Draw(image)
    label = ImageFont.truetype(subprocess.check_output(
        ["fc-match", "-f", "%{file}", "sans:bold"], text=True), 15)
    for i, (title, shot) in enumerate(panels):
        x, y = 28 + 764 * (i % 2), 55 + 705 * (i // 2)
        draw.text((x, y - 27), title, font=label, fill="#dddddd")
        image.paste(shot, (x, y))
    image.save(ROOT / "assets" / name)


grey = panel("{}")
grid("preview.png", [
    ("Default: grey", grey), ("Default: diff", panel("{}", True)),
    ("signals = true", panel("{ signals = true }")), ("signals = true: diff", panel("{ signals = true }", True)),
])
grid("tints.png", [(f'tint = "{t}"', panel(f'{{ tint = "{t}" }}')) for t in ("amber", "green", "ice", "violet")])
grey.save(ROOT / "assets" / "hero.png")

social = Image.new("RGB", (1280, 640), "black")
social.paste(grey.crop((1, 1, 735, 621)), (546, 10))
draw = ImageDraw.Draw(social)
big = lambda style, size: FONTS[style, False].font_variant(size=size)
draw.text((64, 220), "mono-colors", font=big(True, 64), fill="#ffffff")
for i, text in enumerate(["A monochrome Neovim theme", "with measured contrast.", "21:1 to 4.5:1 on black."]):
    draw.text((64, 324 + i * 40), text, font=big(False, 28), fill="#bbbbbb")
social.save(ROOT / "assets" / "social.png")
