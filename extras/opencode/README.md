# Luna Adapted for OpenCode

A theme for **OpenCode v2**, containing both the original near-black Luna
palette and the warm ivory light adaptation. The format targets v2.2.5;
OpenCode v1 uses a different theme format.

Syntax follows the Neovim theme: orange keywords and numbers, blue functions,
violet types, sage strings, and neutral variables and punctuation. UI feedback
uses Luna's diagnostic colors, and diffs use its green additions and red
deletions with subtle tinted backgrounds. Additional hue steps are blended
from the Luna palette for OpenCode's interaction states and agent colors.

## Install

Run from this repository's root:

```sh
mkdir -p "${XDG_CONFIG_HOME:-$HOME/.config}/opencode/themes"
cp extras/opencode/luna-adapted.json "${XDG_CONFIG_HOME:-$HOME/.config}/opencode/themes/"
```

Restart OpenCode, run `/themes`, and select `luna-adapted`. Choose dark or
light mode in the theme settings, or use system mode to follow your terminal.

To make it the default, merge this setting into your existing
`${XDG_CONFIG_HOME:-$HOME/.config}/opencode/cli.json`:

```json
{
  "theme": {
    "name": "luna-adapted",
    "mode": "dark"
  }
}
```

Use `"light"` for warm ivory or `"system"` to follow terminal appearance.
For installation limited to a project, copy the theme into that project's
`.opencode/themes/` directory instead.

See the official [OpenCode v2 theme documentation](https://dev.opencode.ai/v2/docs/cli/theme/).
