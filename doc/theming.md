# Theming

> Files: [`startup.lua`](../config/hypr/startup.lua) [`dot-switch-wallpaper`](../scripts/dot-switch-wallpaper) [**main menu**](../scripts/dot-main-menu) [`dot-wallpaper-selector`](../scripts/dot-wallpaper-selector) [`16-default-terminal-apps.sh`](../installation/scripts/16-default-terminal-apps.sh)

All components of the system are themed together for a clean cohesive desktop experience, and dark or light mode capabilities.

## Components

`matugen` handles the theming and is symlinked to **~/.config/matugen**. Its **config.toml** handles the generation of the theme files, based on templates in **./templates**

`awww` is the wallpaper engine, it handles setting up a wallpaper with an animation. It needs its daemon `awww-daemon` launched on startup in hyprland's [`startup.lua`](../config/hypr/startup.lua)

The script [`dot-switch-wallpaper`](../scripts/dot-switch-wallpaper) uses these two programs by taking a single argument as the wallpaper to set, and makes `awww` switch to it and `matugen` generate a new color scheme for all its handled applications.

The script also caches the current wallpaper in **~/.local/state/dotfiles/current-wallpaper.jpg**, for it to be used by the dark/light theme switching script.

## Dark and light mode

[`dot-switch-wallpaper`](../scripts/dot-switch-wallpaper) also takes an argument `--toggle-theme` to switch between dark and light mode, if no wallpaper to switch argument is given it reuses the cached wallpaper.

## Matugen themes

`matugen` handles theming for:

- `dunst`
- `foot`
- screen sharing picker
- `neovim`
- `rofi`
- `waybar`

## Wallpapers switcher

A custom terminal app [`dot-wallpaper-selector`](../scripts/dot-wallpaper-selector) is created using [`16-default-terminal-apps.sh`](../installation/scripts/16-default-terminal-apps.sh) to switch wallpapers. It is made of a `fzf` picker in **~/Pictures/Wallpapers** that launches the wallpaper changing script on the selected wallpaper.

## Day to day usage

The **Wallpapers** terminal app can be opened from the app launcher.

The **Toggle theme** option sits under the **Appearance** sub-menu in the [**main menu**](../scripts/dot-main-menu).
