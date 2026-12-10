# Optional extras

Omarchy treats themes installed from a git repository as untrusted for
executable content. When it stages an installed theme it drops `foot.ini`,
`*.lua`, `alacritty.toml`, `ghostty.conf`, `kitty.conf`, and `vscode.json`.
That is why the core theme works without this folder.

This folder now carries only the manual foot palette reference. It contains no
scripts, hooks, or installers; tools that go with the theme belong in a separate
repository.

## Manual foot config

`foot.ini.example` is the complete terminal palette with the gold cursor. It is
useful as a reference or for a manual install:

```bash
cp extras/foot.ini.example ~/.local/state/omarchy/current/theme/foot.ini
```

Omarchy rewrites the staged theme on the next theme switch. The ANSI palette
itself is already generated correctly from `colors.toml`.
