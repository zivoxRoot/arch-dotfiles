#!/usr/bin/env bash

# Setup iwd standalone

set -euo pipefail

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

IWD_CONF="/etc/iwd/main.conf"
IWD_CONTENT=$'[General]\nEnableNetworkConfiguration=true\n\n[Network]\nNameResolvingService=systemd\n'
changed=false

if systemctl is-enabled -q NetworkManager &>/dev/null || systemctl is-active -q Networkmanager; then
  info "Disabling NetworkManager"
  sudo systemctl disable --now NetworkManager
  changed=true
fi
sudo rm -f /etc/NetworkManager/conf.d/wifi_backend.conf

if [[ -e "$IWD_CONF" ]] && [[ $(< "$IWD_CONF") == "$IWD_CONTENT" ]]; then
  info "Iwd already configured"
else
  info "Writing $IWD_CONF"
  sudo mkdir -p $(dirname "$IWD_CONF")
  printf '%s\n' "$IWD_CONTENT" | sudo tee "$IWD_CONF" >/dev/null
fi

info "Enabling iwd and systemctl-resolved"
sudo systemctl enable --now systemd-resolved

if $changed; then
  sudo systemctl enable iwd
  sudo systemctl restart iwd
fi

sudo ln -sf /run/systemd/resolve/stub.resolv.conf /etc/resolv.conf
