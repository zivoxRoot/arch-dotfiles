#!/usr/bin/env bash

# Setup libvirt and docker to have network access

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

set -euo pipefail

info "Using socket activation for libvirtd"
sudo systemctl disable libvirtd.service
sudo systemctl enable --now libvirtd.socket

# Start libvirt default network
info "Enabling libvirt default network"
sudo virsh -c qemu:///system net-autostart default >/dev/null
if [[ $(sudo virsh -c qemu:///system net-list --name) != *default* ]]; then
  sudo virsh -c qemu:///system net-start default
fi

sudo usermod -aG libvirt "$USER"
info "Added user $USER to group libvirt"

# Make docker not drop packets for VMs
DROPIN="/etc/systemd/system/docker.service.d/libvirt.conf"
DROPIN_CONTENT=$(cat <<'EOF'
[Service]
ExecStartPost=-/usr/bin/iptables -I DOCKER-USER -i virbr0 -j ACCEPT
ExecStartPost=-/usr/bin/iptables -I DOCKER-USER -o virbr0 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
EOF
)

if [[ -e "$DROPIN" ]] && [[ $(< "$DROPIN") == "$DROPIN_CONTENT" ]]; then
  info "Docker already lets libvirt traffic through"
else
  info "Writing $DROPIN"
  sudo mkdir -p "$(dirname "$DROPIN")"
  printf '%s\n' "$DROPIN_CONTENT" | sudo tee "$DROPIN" >/dev/null
  sudo systemctl daemon-reload
  sudo systemctl try-restart docker.service
fi
