# VESPERTINE / 84

A retro neon color theme with two modes: **Nightdrive** (dark) and **Miami Morning** (light).

| | Background | Text | Pink | Cyan | Green | Orange | Purple |
|---|---|---|---|---|---|---|---|
| Nightdrive | `#100E1B` | `#EDE8F7` | `#FF62B6` | `#39DDF3` | `#B5E66B` | `#FF965C` | `#B58AFF` |
| Miami Morning | `#FFF6EA` | `#2A2037` | `#AE136F` | `#006D85` | `#496C00` | `#AA470B` | `#7035B9` |

## Neovim

```lua
vim.pack.add({ "https://github.com/ElDrinko/vespertine-84" })
vim.cmd.colorscheme("vespertine") -- follows 'background'
```

`vespertine-nightdrive` and `vespertine-miami-morning` pick a mode directly.

Tree-sitter and LSP semantic highlighting are supported. For tree-sitter, install the parsers you need, for example with [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter).

## lualine

Comes with the Neovim plugin. `theme = "auto"` finds it, or set it yourself:

```lua
require("lualine").setup({ options = { theme = "vespertine" } })
```

## Ghostty

Copy the files in `ghostty/` to `~/.config/ghostty/themes/`, then:

```
theme = dark:vespertine-nightdrive,light:vespertine-miami-morning
```

## WezTerm

Copy the files in `wezterm/` to `~/.config/wezterm/colors/`, then:

```lua
config.color_scheme = "VESPERTINE / 84: Nightdrive" -- or "VESPERTINE / 84: Miami Morning"
```

## lazygit

Copy the `darkTheme` and `lightTheme` blocks from `lazygit/vespertine.yml` into the `gui:` section of `~/.config/lazygit/config.yml`. lazygit picks the one that fits your terminal background. This needs a lazygit version that supports `gui.darkTheme`.

## Obsidian

Copy `obsidian/` to `<vault>/.obsidian/themes/Vespertine 84/`, then choose it under Settings → Appearance. Both modes are included.

## Changing colors

Edit `lua/vespertine/palette.lua`, then:

```sh
nvim -l build.lua        # rewrites the Ghostty, WezTerm, lazygit and Obsidian files
nvim --clean -l test.lua
```

## License

[MIT](LICENSE)
