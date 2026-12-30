# VESPERTINE / 84

Somewhere in 1984, neon lights bleed into the midnight sky, and synthesizers echo through empty streets.\
Nightdrive captures the electric pulse of a city that never sleeps, while Daybreak carries the warmth of its first morning light.\
Vespertine ’84 is a glimpse into a future imagined by the past, brought to life in your editor.

| Color | Nightdrive (dark) | Daybreak (light) |
|---|---|---|
| Background | ![background](assets/swatches/vespertine-nightdrive-bg.svg) `#100E1B` | ![background](assets/swatches/vespertine-daybreak-bg.svg) `#FFF6EA` |
| Text | ![text](assets/swatches/vespertine-nightdrive-fg.svg) `#EDE8F7` | ![text](assets/swatches/vespertine-daybreak-fg.svg) `#2A2037` |
| Pink | ![pink](assets/swatches/vespertine-nightdrive-pink.svg) `#FF62B6` | ![pink](assets/swatches/vespertine-daybreak-pink.svg) `#AE136F` |
| Cyan | ![cyan](assets/swatches/vespertine-nightdrive-cyan.svg) `#39DDF3` | ![cyan](assets/swatches/vespertine-daybreak-cyan.svg) `#006D85` |
| Green | ![green](assets/swatches/vespertine-nightdrive-green.svg) `#B5E66B` | ![green](assets/swatches/vespertine-daybreak-green.svg) `#496C00` |
| Orange | ![orange](assets/swatches/vespertine-nightdrive-orange.svg) `#FF965C` | ![orange](assets/swatches/vespertine-daybreak-orange.svg) `#AA470B` |
| Purple | ![purple](assets/swatches/vespertine-nightdrive-purple.svg) `#B58AFF` | ![purple](assets/swatches/vespertine-daybreak-purple.svg) `#7035B9` |

## Screenshots

### Nightdrive

![Python code in Neovim with lualine, dark mode](assets/neovim-nightdrive.png)

![Diff in lazygit, dark mode](assets/lazygit-nightdrive.png)

![Note in Obsidian, dark mode](assets/obsidian-nightdrive.png)

### Daybreak

![Python code in Neovim with lualine, light mode](assets/neovim-daybreak.png)

![Diff in lazygit, light mode](assets/lazygit-daybreak.png)

![Note in Obsidian, light mode](assets/obsidian-daybreak.png)

The terminal font is [Monaspace Xenon](https://monaspace.githubnext.com). lazygit's diff colors come from lazygit, not from this theme.

## Neovim

With the built-in `vim.pack` (Neovim 0.12+):

```lua
vim.pack.add({ "https://github.com/ElDrinko/vespertine-84" })
vim.cmd.colorscheme("vespertine") -- follows 'background'
```

With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "ElDrinko/vespertine-84",
  lazy = false,
  priority = 1000,
  config = function() vim.cmd.colorscheme("vespertine") end,
}
```

`vespertine-nightdrive` and `vespertine-daybreak` pick a mode directly.

Tree-sitter and LSP semantic highlighting are supported. For tree-sitter, install the parsers you need, for example with [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter).

## lualine

Comes with the Neovim plugin. `theme = "auto"` finds it, or set it yourself:

```lua
require("lualine").setup({ options = { theme = "vespertine" } })
```

## Ghostty

Copy the files in `ghostty/` to `~/.config/ghostty/themes/`, then:

```
theme = dark:vespertine-nightdrive,light:vespertine-daybreak
```

## WezTerm

Copy the files in `wezterm/` to `~/.config/wezterm/colors/`, then:

```lua
config.color_scheme = "VESPERTINE / 84: Nightdrive" -- or "VESPERTINE / 84: Daybreak"
```

## lazygit

Copy the `darkTheme` and `lightTheme` blocks from `lazygit/vespertine.yml` into the `gui:` section of `~/.config/lazygit/config.yml`. lazygit picks the one that fits your terminal background. This needs a lazygit version that supports `gui.darkTheme`.

## Obsidian

Copy `obsidian/` to `<vault>/.obsidian/themes/Vespertine 84/`, then choose it under Settings → Appearance. Both modes are included.

## Changing colors

Edit `lua/vespertine/palette.lua`, then:

```sh
nvim -l build.lua        # rewrites the Ghostty, WezTerm, lazygit and Obsidian files and the swatches
nvim --clean -l test.lua
```

## License

[MIT](LICENSE)
