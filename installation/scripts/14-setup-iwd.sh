#!/usr/bin/env bash

# Setup iwd standalone

set -euo pipefail

SCRIPTS_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
. "$SCRIPTS_ROOT/common.sh"

IWD_CONF="/etc/iwd/main.conf"
IWD_CONTENT=$'[General]\nEnableNetworkConfiguration=true\n\n[Network]\nNameResolvingService=systemd\n'

if systemctl list-unit-files NetworkManager.service &>/dev/null; then
  info "Disabling NetworkManager"
  sudo systemctl disable --now NetworkManager || true
fi
sudo rm -f /etc/NetworkManager/conf.d/wifi_backend.conf

if [[ -e "$IWD_CONF" ]] && [[ $(cat "$IWD_CONF") == "$IWD_CONTENT" ]]; then
  info "Iwd already configured"
else
  info "Writing $IWD_CONF"
  sudo mkdir -p $(dirname "$IWD_CONF")
  printf '%s\n' "$IWD_CONTENT" | sudo tee "$IWD_CONF" 2>/dev/null
fi

info "Enabling iwd and systemctl-resolved"
sudo systemctl enable --now systemd-resolved
sudo systemctl enable iwd
sudo systemctl restart iwd

sudo ln -sf /run/systemd/resolve/stub.resolv.conf /etc/resolv.conf
