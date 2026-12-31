# Contributing

Thanks for helping vespertine-84 light up more screens.

## Issues and feature requests

Please use the [issue templates](https://github.com/ElDrinko/vespertine-84/issues/new/choose) for bugs, new tools and new flavors.

## Which color goes where

[DESIGN.md](DESIGN.md) explains what each color means. Please follow it for new tools and flavors.

## Adding a tool

Every tool is welcome. You don't need to ask first.

1. Add a function for it to `build.lua` that takes its colors from the palette. Don't write hex codes by hand.
2. Run `nvim -l build.lua` to create the files, and commit them too.
3. Try it in the tool, in both Nightdrive and Daybreak.
4. Add a check to `test-tools.sh`, if the tool runs without a screen.
5. Add setup steps to the README.

Neovim plugins go in `lua/vespertine/init.lua` instead.

## Adding a flavor

A new flavor needs a name with a retro feel, like Nightdrive and Daybreak. Please suggest it with the feature request template first, so we can agree on the name and colors before you build it.

It has to define every color that the existing flavors in `lua/vespertine/palette.lua` have.

## Pull requests

CI must pass before a pull request is merged. Run the same tests on your computer with:

```sh
nvim --clean -l test.lua # palette, contrast and generated files
./test-tools.sh          # opens each theme in its real app, skips tools you don't have
```

## Releasing

Raise the version in `manifest.json`. Once that is merged and the test passes, GitHub publishes the release. Obsidian users only get theme changes through a release.
