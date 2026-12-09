# mono-colors

A strictly greyscale Neovim theme on pure black. With no hue, meaning comes from
brightness, bold and italic.

![Preview](assets/preview.png)

## Requirements

Neovim 0.13 or newer. Truecolor is recommended; 256-colour terminals get the nearest greys.

## Installation

With the built-in plugin manager:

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
  config = function()
    vim.cmd.colorscheme("mono-colors")
  end,
}
```

## Configuration

Call `setup` before setting the colorscheme. These are the defaults:

```lua
require("mono-colors").setup({
  transparent = false,
  italics = {
    comments = true,
    keywords = false,
    functions = false,
    strings = true,
    variables = true,
  },
  overrides = {},
})
```

`overrides` is a table of highlight groups, or a function returning one. Values are
added to the group's existing style. Use `link` to replace a group, or `{}` to clear it:

```lua
overrides = {
  String = { italic = false },
  Todo = { link = "Comment" },
}
```

The greys live in `lua/mono-colors/colors.lua`.

## Plugins

Includes styles for nvim-cmp, blink.cmp, gitsigns, mini.nvim, Telescope and lualine
(`theme = "mono-colors"`). Plugins that link to the standard groups work without extra setup.

## Credits

Based on work by [datsfilipe](https://github.com/datsfilipe). MIT licensed, see [LICENSE](LICENSE).
