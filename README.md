# Omarchy Weyland-Yutani Theme

A dark industrial Omarchy theme built from smoked machinery, aged terminal bone, hazard yellow, phosphor telemetry, and burnt-orange fault states. Its restrained geometry and dense equipment surfaces take their cues from corporate shipboard systems rather than modern glass UI.

## Preview

![Weyland-Yutani theme preview](preview.png)

## Install

Install and apply the theme directly from GitHub:

```bash
omarchy theme install https://github.com/OldJobobo/omarchy-weyland-yutani-theme.git
```

### Local development

From a local checkout, link the repository into Omarchy and apply it:

```bash
ln -s "$(pwd)" ~/.config/omarchy/themes/weyland-yutani
omarchy theme set weyland-yutani
```

The link command can be skipped when that theme path already exists.

## What's Included

- A Hyprland 0.55+ Lua treatment with restrained 6 px equipment-frame rounding, mechanical motion, phosphor shadow, and animated telemetry borders
- Coordinated Omarchy shell, GTK, launcher, notification, lock-screen, terminal, and editor surfaces
- Standalone Base24, Zed, VS Code, Helix, Neovim, Obsidian, Pi, and Vencord palette coverage
- A MU/TH/UR-inspired Vencord interface with operational communications-log anatomy, a phosphor coordinate-grid history surface, an operator dock, crew-manifest navigation, diagnostic overlays, and semantic equipment states
- Seven matching corporate, terminal, and hazard-display wallpapers

## Integration Notes

Omarchy applies the core palette, shell, Hyprland, wallpaper, terminal, and generated app themes when the theme is selected. The root `vscode-theme.json` also participates in Omarchy 4's generated local-extension workflow for VS Code, VSCodium, and Cursor.

The standalone `vscode-extension/` package and the GTK, Aether, Vencord, Zed, Zellij, Warp, and Base24 files are optional integration assets. They require the corresponding application plus an app-specific import, Aether workflow, THPM setup, or manual installation; their presence in the theme directory alone does not activate them.

With THPM's standard Discord integration enabled, `vencord.theme.css` is installed into supported Vencord and Vesktop theme directories when this theme is applied. It intentionally uses no remote CSS imports.

## Wallpapers

<table>
  <tr>
    <td><img src="backgrounds/01-special-services.png" width="220" alt="Weyland-Yutani Special Services insignia"></td>
    <td><img src="backgrounds/02-asset-tag.png" width="220" alt="Weyland-Yutani corporate asset tag"></td>
    <td><img src="backgrounds/03-better-worlds.jpg" width="220" alt="Building Better Worlds corporate mark"></td>
  </tr>
  <tr>
    <td><img src="backgrounds/04-synthetic-network.png" width="220" alt="Weyland-Yutani synthetic network"></td>
    <td><img src="backgrounds/05-frontier-expansion.jpg" width="220" alt="Weyland-Yutani frontier expansion graphic"></td>
    <td><img src="backgrounds/06-mother-terminal.jpg" width="220" alt="Retro-futurist MU-TH-UR terminal"></td>
  </tr>
  <tr>
    <td><img src="backgrounds/07-xenomorph-warning.png" width="220" alt="Weyland-Yutani xenomorph warning placard"></td>
  </tr>
</table>

## Attribution

- Visual direction inspired by the Weyland-Yutani corporate systems and industrial interfaces of the *Alien* series.
- `backgrounds/06-mother-terminal.jpg`: artwork by [Miroslav Baev](https://www.artstation.com/marshall95), credited in the image.
- Original source links for the remaining wallpaper artwork were not preserved in the repository history.
