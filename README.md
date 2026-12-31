# vespertine-84

Somewhere in 1984, neon lights bleed into the midnight sky, and synthesizers echo through empty streets.\
Nightdrive captures the electric pulse of a city that never sleeps, while Daybreak carries the warmth of its first morning light.\
vespertine-84 is a glimpse into a future imagined by the past, brought to life in your editor.

| Color | Nightdrive (dark) | Daybreak (light) |
|---|---|---|
| Background | ![background](assets/swatches/vespertine-nightdrive-bg.svg) `#100E1B` | ![background](assets/swatches/vespertine-daybreak-bg.svg) `#FFF6EA` |
| Text | ![text](assets/swatches/vespertine-nightdrive-fg.svg) `#EDE8F7` | ![text](assets/swatches/vespertine-daybreak-fg.svg) `#2A2037` |
| Pink | ![pink](assets/swatches/vespertine-nightdrive-pink.svg) `#FF62B6` | ![pink](assets/swatches/vespertine-daybreak-pink.svg) `#AE136F` |
| Cyan | ![cyan](assets/swatches/vespertine-nightdrive-cyan.svg) `#39DDF3` | ![cyan](assets/swatches/vespertine-daybreak-cyan.svg) `#006D85` |
| Green | ![green](assets/swatches/vespertine-nightdrive-green.svg) `#B5E66B` | ![green](assets/swatches/vespertine-daybreak-green.svg) `#496C00` |
| Orange | ![orange](assets/swatches/vespertine-nightdrive-orange.svg) `#FF965C` | ![orange](assets/swatches/vespertine-daybreak-orange.svg) `#AA470B` |
| Purple | ![purple](assets/swatches/vespertine-nightdrive-purple.svg) `#B58AFF` | ![purple](assets/swatches/vespertine-daybreak-purple.svg) `#7035B9` |

[DESIGN.md](DESIGN.md) explains what each color means and how readable it is.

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
config.color_scheme = "vespertine-84: Nightdrive" -- or "vespertine-84: Daybreak"
```

## lazygit

Copy the `darkTheme` and `lightTheme` blocks from `lazygit/vespertine.yml` into the `gui:` section of `~/.config/lazygit/config.yml`. lazygit picks the one that fits your terminal background. This needs a lazygit version that supports `gui.darkTheme`.

## tmux

Copy the files in `tmux/` to `~/.config/tmux/`, then in `tmux.conf`:

```tmux
source-file ~/.config/tmux/vespertine-nightdrive.conf # or vespertine-daybreak.conf
```

This only sets colors. Your status line keeps its layout, and colors written into its formats still win.

To use the theme's colors in your own formats, write for example `#{@vespertine_pink}`:

```tmux
set -g status-right "#[fg=#{@vespertine_pink}]%H:%M"
```

The names are `bg`, `bg_sidebar`, `fg`, `fg_secondary`, `fg_muted`, `border`, `red`, `orange`, `yellow`, `green`, `teal`, `cyan`, `blue`, `purple`, `pink` and `peach`.

## yazi

Copy the folders in `yazi/` to `~/.config/yazi/flavors/`, then in `~/.config/yazi/theme.toml`:

```toml
[flavor]
dark = "vespertine-nightdrive"
light = "vespertine-daybreak"
```

## bat

```sh
mkdir -p "$(bat --config-dir)/themes"
cp bat/*.tmTheme "$(bat --config-dir)/themes/"
bat cache --build
```

Then in the bat config file:

```
--theme-dark="vespertine-nightdrive"
--theme-light="vespertine-daybreak"
```

bat asks the terminal whether it is dark or light. It can't do that when its output goes to another program, such as an fzf preview, so pass `--theme=vespertine-nightdrive` there.

## delta

delta uses bat's themes, so set up bat first. Copy `delta/vespertine.gitconfig` to `~/.config/delta/`, then in your git config:

```gitconfig
[include]
  path = ~/.config/delta/vespertine.gitconfig
[delta]
  features = vespertine-nightdrive # or vespertine-daybreak
```

## fzf

Copy the files in `fzf/` to `~/.config/fzf/`, then in your shell config:

```sh
export FZF_DEFAULT_OPTS="$FZF_DEFAULT_OPTS $(cat ~/.config/fzf/vespertine-nightdrive.opts)" # or vespertine-daybreak.opts
```

## Obsidian

Under Settings → Appearance, select **Manage** next to Themes, search for `vespertine-84` and install it. It's also on the [Obsidian Community site](https://community.obsidian.md/themes/vespertine-84). Both modes are included.

To install it by hand, copy `manifest.json` and `obsidian/theme.css` to `<vault>/.obsidian/themes/vespertine-84/`.

## Changing colors

Edit `lua/vespertine/palette.lua`, then:

```sh
nvim -l build.lua        # rewrites the files for every app except Neovim, and the swatches
nvim --clean -l test.lua
```

## Contributing

New tools are always welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE)
