# Luna Adapted for lazygit

Dark and light companion themes using the Neovim palettes, targeting lazygit
0.66.2. Blue marks focus and keybindings, amber marks searches and rebase bases,
violet marks authors and copied commits, and red marks unstaged changes.

## Try a theme

From this repository's root:

```sh
lazygit --use-config-file=extras/lazygit/luna-adapted-dark.yml
# Or:
lazygit --use-config-file=extras/lazygit/luna-adapted-light.yml
```

## Use with your existing configuration

Copy the companion files into your lazygit configuration directory:

```sh
cp extras/lazygit/luna-adapted-*.yml "$(lazygit --print-config-dir)/"
```

Load your settings first and the chosen theme second so the theme overrides
colors while retaining your other settings:

```sh
lazygit --use-config-file="$(lazygit --print-config-dir)/config.yml,$(lazygit --print-config-dir)/luna-adapted-dark.yml"
```

Replace `dark` with `light` for the light variant. Alternatively, merge the
chosen file's `gui` settings into your `config.yml`, preserving your other
`gui` settings. If you already have `gui.darkTheme` or `gui.lightTheme` color
overrides, those take precedence over `gui.theme`.

Lazygit inherits the main background and ANSI colors used by Git diffs from
your terminal. For the full palette, use the matching theme in
[`../ghostty/`](../ghostty/), or configure your terminal with the equivalent
Luna colors. An external diff renderer such as delta has its own color setup.
These files select a fixed variant; choose the companion that matches your
terminal appearance.

See lazygit's [configuration documentation](https://github.com/jesseduffield/lazygit/blob/v0.66.2/docs/Config.md)
for config merging and theme options.
