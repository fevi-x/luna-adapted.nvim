# Luna Adapted for Rex

Dark and light terminal themes for Rex using the Luna Adapted palettes:
**luna-adapted-dark** (the original near-black Luna palette) and
**luna-adapted-light** (warm ivory surfaces with deepened ink).

All terminal colors, selection colors and ANSI palette slots match the Neovim
and [Ghostty](../ghostty/) palettes.

## Install

Run from this repository's root:

```sh
mkdir -p "${XDG_CONFIG_HOME:-$HOME/.config}/rex/themes"
cp extras/rex/luna-adapted-dark extras/rex/luna-adapted-light "${XDG_CONFIG_HOME:-$HOME/.config}/rex/themes/"
```

Then select `luna-adapted-dark` or `luna-adapted-light` in Rex's theme
settings.
