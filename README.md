# VESPERTINE / 84

A retro neon color theme with two modes: **Nightdrive** (dark) and **Miami Morning** (light).

| | Background | Text | Pink | Cyan | Green | Orange | Purple |
|---|---|---|---|---|---|---|---|
| Nightdrive | ![background](assets/swatches/vespertine-nightdrive-bg.svg)<br>`#100E1B` | ![text](assets/swatches/vespertine-nightdrive-fg.svg)<br>`#EDE8F7` | ![pink](assets/swatches/vespertine-nightdrive-pink.svg)<br>`#FF62B6` | ![cyan](assets/swatches/vespertine-nightdrive-cyan.svg)<br>`#39DDF3` | ![green](assets/swatches/vespertine-nightdrive-green.svg)<br>`#B5E66B` | ![orange](assets/swatches/vespertine-nightdrive-orange.svg)<br>`#FF965C` | ![purple](assets/swatches/vespertine-nightdrive-purple.svg)<br>`#B58AFF` |
| Miami Morning | ![background](assets/swatches/vespertine-miami-morning-bg.svg)<br>`#FFF6EA` | ![text](assets/swatches/vespertine-miami-morning-fg.svg)<br>`#2A2037` | ![pink](assets/swatches/vespertine-miami-morning-pink.svg)<br>`#AE136F` | ![cyan](assets/swatches/vespertine-miami-morning-cyan.svg)<br>`#006D85` | ![green](assets/swatches/vespertine-miami-morning-green.svg)<br>`#496C00` | ![orange](assets/swatches/vespertine-miami-morning-orange.svg)<br>`#AA470B` | ![purple](assets/swatches/vespertine-miami-morning-purple.svg)<br>`#7035B9` |

## Screenshots

### Nightdrive

![Python code in Neovim with lualine, dark mode](assets/neovim-nightdrive.png)

![Diff in lazygit, dark mode](assets/lazygit-nightdrive.png)

### Miami Morning

![Python code in Neovim with lualine, light mode](assets/neovim-miami-morning.png)

![Diff in lazygit, light mode](assets/lazygit-miami-morning.png)

The font is [Monaspace Xenon](https://monaspace.githubnext.com). lazygit's diff colors come from lazygit, not from this theme.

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

With [LazyVim](https://www.lazyvim.org), in `lua/plugins/vespertine.lua`:

```lua
return {
  { "ElDrinko/vespertine-84", lazy = false, priority = 1000 },
  { "LazyVim/LazyVim", opts = { colorscheme = "vespertine" } },
}
```

`vespertine-nightdrive` and `vespertine-miami-morning` pick a mode directly.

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
nvim -l build.lua        # rewrites the Ghostty, WezTerm, lazygit and Obsidian files and the swatches
nvim --clean -l test.lua
```

## License

[MIT](LICENSE)
