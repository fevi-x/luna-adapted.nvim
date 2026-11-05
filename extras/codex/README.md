# Luna Adapted for Codex CLI

Dark and light TextMate themes for Codex CLI's syntax highlighting in Markdown
code blocks and file diffs. These share the companion bat themes' scope
mappings and Luna colors: orange keywords and numbers, blue functions, violet
types and constants, and sage strings.

## Install

Run from this repository's root:

```sh
mkdir -p "${CODEX_HOME:-$HOME/.codex}/themes"
cp extras/codex/*.tmTheme "${CODEX_HOME:-$HOME/.codex}/themes/"
```

Restart Codex CLI, run `/theme`, and select `Luna Adapted Dark` or
`Luna Adapted Light`. The picker saves your selection in `config.toml`.

To set the default directly, add or update `theme` in the existing `[tui]`
section of `${CODEX_HOME:-$HOME/.codex}/config.toml`:

```toml
[tui]
theme = "Luna Adapted Dark"
```

Use `"Luna Adapted Light"` for the light variant. Keep the installed filenames
as supplied so they match these configuration values. Preserve your other
settings and use a single `[tui]` section.

The theme controls syntax highlighting; the surrounding terminal UI uses
terminal colors. Pair it with the matching [Ghostty theme](../ghostty/) for
a consistent appearance. Switch variants with `/theme` when changing your
terminal appearance.

See the official [Codex CLI customization documentation](https://learn.chatgpt.com/docs/cli-customization#syntax-highlighting-and-themes).
