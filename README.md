# Estoicismo Axiomático

A dark gold-and-slate theme for [Omarchy](https://omarchy.org) — Stoic geometry,
cosmic naturalism, old gold on blue-black.

**Omarchy 4.6** · dark · 6 wallpapers · contrast-checked

![Estoicismo Axiomático — terminal and Neovim](preview.jpg)

## Install

```bash
omarchy theme install https://github.com/lucasthalesmaxi-hub/omarchy-estoicismo-axiomatico-theme
```

The installer clones the repository into
`~/.config/omarchy/themes/estoicismo-axiomatico` and applies it. To come back
later:

```bash
omarchy theme set estoicismo-axiomatico
omarchy theme bg next
```

Manual install:

```bash
git clone https://github.com/lucasthalesmaxi-hub/omarchy-estoicismo-axiomatico-theme \
  ~/.config/omarchy/themes/estoicismo-axiomatico
omarchy theme set estoicismo-axiomatico
```

## What you get

- **Six wallpapers**: a generated axiomatic astrolabe, a telescope with a gold
  beam, a solar eclipse, Saturn, gold sacred geometry, and a veiled marble
  statue.
- **Full Omarchy 4.6 coverage** generated from `colors.toml`: Hyprland, the
  shell, terminals, Neovim, btop, GTK, Obsidian, VS Code, and the rest.
- **A palette built for long sessions**: warm bone text on blue-black, old gold
  as the single accent, slate and sage for secondary information. All ANSI
  colors clear 3:1; body text is 14.2:1 and the accent 7.1:1.
- **Two curated overrides** that survive `omarchy theme install`:
  `shell.toml` (bar alpha 0.94, 1 px popup/tooltip/notification borders) and
  `btop.theme` (readable inactive text, quiet dividers, slate→teal→gold graphs).
- **Optional foot palette** with the gold terminal cursor. Omarchy strips
  terminal configs from themes installed from git, so `extras/foot.ini.example`
  is an opt-in reference; the theme works without it.

## Wallpapers

<table>
  <tr>
    <td align="center"><a href="backgrounds/0-axiomatic-astrolabe.webp"><img src="thumbnails/0-axiomatic-astrolabe.jpg" alt="Axiomatic Astrolabe"></a><br><strong>Axiomatic Astrolabe</strong><br><sub>generated signature</sub></td>
    <td align="center"><a href="backgrounds/1-observatory.jpg"><img src="thumbnails/1-observatory.jpg" alt="Observatory"></a><br><strong>Observatory</strong><br><sub>telescope and gold beam</sub></td>
    <td align="center"><a href="backgrounds/2-eclipse.jpg"><img src="thumbnails/2-eclipse.jpg" alt="Solar Eclipse"></a><br><strong>Solar Eclipse</strong><br><sub>light around the dark</sub></td>
  </tr>
  <tr>
    <td align="center"><a href="backgrounds/3-astronomy.jpg"><img src="thumbnails/3-astronomy.jpg" alt="Saturn"></a><br><strong>Saturn</strong><br><sub>the distant ring</sub></td>
    <td align="center"><a href="backgrounds/4-geometry.jpg"><img src="thumbnails/4-geometry.jpg" alt="Gold Geometry"></a><br><strong>Gold Geometry</strong><br><sub>sacred geometry in duotone</sub></td>
    <td align="center"><a href="backgrounds/5-marble.jpg"><img src="thumbnails/5-marble.jpg" alt="Veiled Marble"></a><br><strong>Veiled Marble</strong><br><sub>the quiet of stone</sub></td>
  </tr>
</table>

Cycle with `omarchy theme bg next`, or open the background switcher. Sources,
original resolutions, and transformations are in [CREDITS.md](CREDITS.md).

## Palette

| Role | Hex | Contrast on background |
| --- | --- | ---: |
| Background | `#0f1419` | — |
| Foreground | `#e6e1d6` | 14.20:1 |
| Accent (old gold) | `#c49a45` | 7.10:1 |
| Muted | `#7b8892` | 5.09:1 |
| Dark foreground | `#66829b` | 4.61:1 |
| Selection | `#26323e` | — |
| Lighter background | `#1e2935` | — |
| Yellow | `#d6b45e` | 9.30:1 |
| Orange | `#c07a3e` | 5.37:1 |
| Blue | `#6b87a0` | 4.94:1 |
| Green | `#76a382` | 6.46:1 |
| Cyan | `#67a0a5` | 6.30:1 |
| Magenta | `#9a7fa6` | 5.25:1 |
| Red | `#cd6558` | 4.93:1 |

The full ANSI palette and the Hyprland border gradient are in
[`colors.toml`](colors.toml). Accent and yellow are intentionally different:
the accent is the identity, yellow is for warnings and modified files, orange is
copper, and blue is information.

## Validation

- `omarchy agent look theme` — no problems, 6 backgrounds.
- `hyprctl configerrors` — empty on Omarchy 4.6 / Hyprland 0.57 (author's machine).
- All wallpapers are at least 1920×1080 and dark enough for light text.
- Foreground 14.20:1, accent 7.10:1, muted 5.09:1, and dark foreground 4.61:1
  on the background. All ANSI colors clear 3:1; the UI small-text colors clear
  4.5:1. Contrast is measured with the WCAG relative-luminance formula.

## Compatibility

- Omarchy 4.6 (Quattro), dark mode only.
- Hyprland Lua config (the Omarchy 4.6 layout).
- 1920×1080 and larger displays; the geometry wallpaper is 3840×2160.

## Optional foot palette

Omarchy treats a theme installed from git as untrusted for executable content:
it drops `foot.ini`, `*.lua`, `alacritty.toml`, `ghostty.conf`, `kitty.conf`,
and `vscode.json`. The core theme is complete without them. If you want the
complete foot palette with the explicit gold cursor, copy
[extras/foot.ini.example](extras/foot.ini.example) over the staged theme file:

```bash
cp ~/.config/omarchy/themes/estoicismo-axiomatico/extras/foot.ini.example \
  ~/.local/state/omarchy/current/theme/foot.ini
```

Omarchy replaces the staged file on the next theme switch; the ANSI palette
itself is already generated correctly from `colors.toml`.

## Credits

Wallpapers are from [Wallhaven](https://wallhaven.cc); the exact sources and
transformations are listed in [CREDITS.md](CREDITS.md). The astrolabe is an
original generated wallpaper. Neovim colors build on
[aether.nvim](https://github.com/omacom/aether.nvim). Omarchy is by DHH and the
Omarchy contributors.

The theme was designed around Stoic ideas — *amor fati*, the obstacle as the
way, virtue as the only good — and Greek geometry. The palette is deliberately
quiet: one gold accent, no neon.

## License

MIT for the theme configuration, documentation, and the generated astrolabe.
The third-party wallpapers are **not** covered by MIT; see
[NOTICE.md](NOTICE.md) and [CREDITS.md](CREDITS.md).

If you are a wallpaper author and want an image removed, open an issue.
