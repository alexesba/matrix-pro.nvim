# matrix-pro.nvim

A phosphor-green Neovim colorscheme inspired by vintage CRT terminals and the [Gogh Mono Green](https://github.com/Gogh-Co/Gogh/blob/master/themes/Mono%20Green.yml) palette — but redesigned for programming with luminance steps and a dedicated error color.

Unlike faithful mono themes where every syntax group shares one hue, Matrix Pro uses green shades for structure and reserves red for errors.

## Palette

| Token | Hex | Role |
|-------|-----|------|
| `terminal-black` | `#022B00` | Background |
| `phosphor-dark` | `#034000` | Comments, line numbers, UI chrome |
| `phosphor-bright` | `#0BFF00` | Default text, keywords, types |
| `phosphor-glow` | `#5FFF50` | Strings, functions, constants, search |
| `alert-red` | `#FF3600` | Errors and deletions |

## Syntax

| Element | Style |
|---------|-------|
| Comments | Dark phosphor + italic |
| Strings | Glow + italic |
| Keywords | Bright + bold |
| Functions / constants | Glow + bold |
| Types | Bright + underline |
| Errors | Alert red |

## Requirements

- Neovim 0.8+
- Truecolor terminal support

## Installation

### lazy.nvim

```lua
{
  "alexesba/matrix-pro.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("matrix-pro").setup()
    vim.cmd.colorscheme("matrix-pro")
  end,
}
```

### Manual

```sh
git clone https://github.com/alexesba/matrix-pro.nvim ~/.local/share/nvim/site/pack/plugins/start/matrix-pro.nvim
```

```lua
require("matrix-pro").setup()
vim.cmd.colorscheme("matrix-pro")
```

## Configuration

| Option | Default | Description |
|--------|---------|-------------|
| `terminal` | `true` | Set `:terminal` ANSI colors |
| `italic_comments` | `true` | Italic comments |
| `italic_strings` | `true` | Italic strings |
| `bold_keywords` | `true` | Bold keywords |
| `overrides` | `{}` | Custom highlight groups |

```lua
require("matrix-pro").setup({
  overrides = {
    CursorLine = { bg = "#034000" },
  },
})
```

## Related

- [mono.nvim](https://github.com/alexesba/mono.nvim) — faithful Gogh Mono terminal colorschemes
- [Gogh](https://github.com/Gogh-Co/Gogh) — original terminal themes

Pair with Gogh Mono Green in your terminal:

```sh
gogh install "Mono Green"
```

## Project structure

```
matrix-pro.nvim/
├── colors/matrix-pro.lua
└── lua/matrix-pro/
    ├── init.lua
    ├── colors.lua
    ├── config.lua
    └── highlights.lua
```
