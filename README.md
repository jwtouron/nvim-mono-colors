# mono-colors

Monochrome Neovim theme with measured contrast: five text levels, from 21:1 down to
4.5:1, on pure black. Every tone follows a rule and has one job.

![Lua code in mono-colors](assets/hero.png)

One hue if you want it (`tint`), with the same contrast:

![Tints](assets/tints.png)

Colour for diffs and diagnostics if you need it (`signals`):

![Grey and signal colours compared](assets/preview.png)

## Requirements

Neovim 0.8 or newer. Truecolor is recommended; 256-colour terminals get the nearest palette colours.

## Installation

With the built-in plugin manager (Neovim 0.12 or newer):

```lua
vim.pack.add({ "https://github.com/tnowad/nvim-mono-colors" })
vim.cmd.colorscheme("mono-colors")
```

With lazy.nvim:

```lua
{
  "tnowad/nvim-mono-colors",
  lazy = false,
  priority = 1000,
  opts = {},
  config = function(_, opts)
    require("mono-colors").setup(opts)
    vim.cmd.colorscheme("mono-colors")
  end,
}
```

## How it works

Each signal means one thing:

| Signal | Meaning |
|---|---|
| Brightness | How much it matters |
| Bold | Structure: keywords, and where something is defined |
| Italic | Words and names: comments, strings, variables |

Text has five levels, evenly spaced in perceived brightness:

| Level | Contrast | Used for |
|---|---|---|
| `strong` | 21:1 | What you look for: functions, headings, errors |
| `body` | 15:1 | What you read: variables, values, keywords |
| `support` | 10.5:1 | What describes something else: types, properties, strings |
| `quiet` | 7:1 | What you skip while scanning: comments, punctuation |
| `faint` | 4.5:1 | What you look up when needed: line numbers, inlay hints |

Type and constructor definitions get their bold from small Treesitter queries in
`after/queries` (C#, JavaScript, Python, Rust and TypeScript).

The scale and the reason for each tone are in `lua/mono-colors/palette.lua`. To check
the contrast rules for every tint after changing it (Neovim 0.9 or newer):

```sh
nvim --clean -l scripts/check.lua
```

## Configuration

Choose a named tint directly, without calling `setup`:

```vim
:colorscheme mono-colors-amber
:colorscheme mono-colors-ice
:colorscheme mono-colors-rose
:colorscheme mono-colors-green
:colorscheme mono-colors-violet
```

These variants select their tint and reset other options to the defaults. For custom
options, use `setup` with the base `mono-colors` colorscheme as shown below.

Call `setup` before setting the colorscheme. These are the defaults:

```lua
require("mono-colors").setup({
  transparent = false,
  tint = false,    -- "amber", "green", "ice", "rose", "violet", or a hue from 0 to 360
  signals = false, -- colour diffs and diagnostics
  italics = {      -- or true / false for all code styles
    comments = true,
    keywords = false,
    functions = false,
    strings = true,
    variables = true,
  },
  overrides = {},
})
```

`tint` gives the whole theme one hue. Contrast stays the same.

`signals` adds colour only where brightness explains poorly: added, changed and removed
lines, and diagnostics. With both on, backgrounds stay grey so that a coloured line always
means something.

`overrides` is a table of highlight groups, or a function that takes the palette and
returns one. Values are added to the group's existing style. Use `link` to replace a group, or `{}` to clear it:

```lua
overrides = function(palette)
  return {
    String = { italic = false },
    Comment = { fg = palette.faint },
    Todo = { link = "Comment" },
  }
end
```

## Plugins

Includes styles for nvim-cmp, blink.cmp, gitsigns, mini.nvim, snacks.nvim, Telescope and lualine
(`theme = "mono-colors"`). Plugins that link to the standard groups work without extra setup.

```lua
require("lualine").setup({ options = { theme = "mono-colors" } })
```

## Screenshots

`python scripts/screenshots.py` rebuilds the images in `assets/` after a palette change. It
needs Neovim 0.13, tmux, Pillow and JetBrains Mono Nerd Font.

## Credits

Based on work by [datsfilipe](https://github.com/datsfilipe). MIT licensed, see [LICENSE](LICENSE).
