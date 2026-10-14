# Luna Adapted for bat

Create the `themes` folder for bat and move the `.tmTheme` files there:

```bash
mkdir -p "$(bat --config-dir)/themes"

cp *.tmTheme "$(bat --config-dir)/themes/"

bat cache --build
```

Add to `.zshrc`:

```bash
export BAT_THEME_DARK="Luna Adapted Dark"
export BAT_THEME_LIGHT="Luna Adapted Light"
```
