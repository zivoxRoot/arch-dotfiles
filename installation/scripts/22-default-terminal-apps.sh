#!/usr/bin/env bash

# Create default terminal apps

set -euo pipefail

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

apps=(
"impala|Wi-Fi|network-wireless"
"bluetui|Bluetooth|bluetooth"
"dot-wallpaper-selector|Wallpapers|preferences-desktop-wallpaper"
"yazi|Yazi|yazi"
"dot-usb-flasher|USB flasher|drive-removable-media-usb"
)

big_apps=(
"hyprmon|Monitors|video-display"
"lazydocker|Docker|docker-desktop"
"htop|Ressources|htop"
)

main() {
  local entry program name icon

  for entry in "${apps[@]}"; do
    IFS='|' read -r program name icon <<< "$entry"
    info "Creating terminal app $name if it doesn't exist"
    "$HOME/.local/bin/dot-manage-terminal-app" --nocheck --name "$name" --icon "$icon" "$program" || warn "Could not create $name"
  done

  for entry in "${big_apps[@]}"; do
    IFS='|' read -r program name icon <<< "$entry"
    info "Creating terminal app $name if it doesn't exist"
    "$HOME/.local/bin/dot-manage-terminal-app" --nocheck --name "$name" --icon "$icon" --big "$program" || warn "Could not create $name"
  done

  echo
  ok "Terminal apps are created"
}

main
