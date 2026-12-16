# Luna Adapted for Zed

A theme family for the [Zed](https://zed.dev) editor containing both
**Luna Adapted Dark** (the original near-black Luna palette) and
**Luna Adapted Light** (warm ivory surfaces with deepened ink).

Syntax follows the Neovim theme: orange keywords, numbers, booleans, built-in
types and bold macros; blue functions and methods; violet types, constants and
tags; sage strings and regexes; and neutral variables, operators and
punctuation. Diagnostics, Git diff hunks, Vim mode badges and all 16 integrated
terminal ANSI colors match the Neovim and Ghostty palettes.

## Install

Run from this repository's root:

```sh
mkdir -p "${XDG_CONFIG_HOME:-$HOME/.config}/zed/themes"
cp extras/zed/luna-adapted.json "${XDG_CONFIG_HOME:-$HOME/.config}/zed/themes/"
```

Zed reloads local themes automatically. Open the theme selector (`Cmd+K Cmd+T`
on macOS, `Ctrl+K Ctrl+T` on Linux) and choose **Luna Adapted Dark** or
**Luna Adapted Light**.

To follow your system appearance automatically, merge this into your
`${XDG_CONFIG_HOME:-$HOME/.config}/zed/settings.json`:

```json
{
  "theme": {
    "mode": "system",
    "light": "Luna Adapted Light",
    "dark": "Luna Adapted Dark"
  }
}
```

Use `"mode": "dark"` or `"mode": "light"` to pin a single variant.

See the official [Zed theme documentation](https://zed.dev/docs/themes).
