# Optional extras

Omarchy treats themes installed from a git repository as untrusted for
executable content. When it stages an installed theme it drops `foot.ini`,
`*.lua`, `alacritty.toml`, `kitty.conf`, and `vscode.json`. That is why the
core theme works without this folder, and why these files are shipped with
`.example` names.

## Gold foot cursor

Omarchy 4.6 resolves the terminal cursor from `bright_foreground`, ignoring the
`cursor` key in `colors.toml`. New foot windows can use `foot.ini.example`; for
terminals already open, install the companion hook:

```bash
./extras/install-foot-cursor.sh
```

The hook lives at `~/.config/omarchy/hooks/theme-set.d/40-foot-cursor.sh` and
reapplies the explicit cursor color after each theme switch. It reads the active
theme's `colors.toml`, so it also works for any other theme that defines a
`cursor` key.

## Neovim

`neovim.lua.example` is the full aether.nvim configuration used by the theme:
the v2 palette plus `cursor = "#c49a45"`. Omarchy generates its own
`neovim.lua` from `colors.toml` for installed themes; that generated file
already has the v2 colors but uses `bright_foreground` for the cursor.

If you want the gold cursor in Neovim, use the example as a reference in your
own Neovim config, or copy it over the staged theme file after selecting the
theme:

```bash
cp extras/neovim.lua.example ~/.local/state/omarchy/current/theme/neovim.lua
```

That copy is replaced on the next theme switch. Keep the example in your
dotfiles if you want it permanently.

## Manual foot config

`foot.ini.example` is the complete terminal palette with the gold cursor. It is
useful as a reference or for a manual install:

```bash
cp extras/foot.ini.example ~/.local/state/omarchy/current/theme/foot.ini
```

Again, Omarchy rewrites the staged theme on the next switch. The hook above is
the persistent path for the cursor; the ANSI palette itself is already generated
correctly from `colors.toml`.

## Note

If you apply the theme from inside an OpenCode terminal, Omarchy restarts
OpenCode as part of the retint and may interrupt the hook stage. If the cursor
does not change, run the hook manually:

```bash
~/.config/omarchy/hooks/theme-set.d/40-foot-cursor.sh estoicismo-axiomatico
```
