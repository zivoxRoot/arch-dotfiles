#!/usr/bin/env bash

# Start sound services

SCRIPTS_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
. "$SCRIPTS_ROOT/common.sh"

set -euo pipefail

if ! systemctl is-enabled libvirtd >/dev/null 2>&1; then
  info "Enabling libvirtd"
  sudo systemctl enable --now libvirtd
else
  info "Service already enabled: libvirtd"
fi

# Add user in group
if [[ $(groups) == *libvirt* ]]; then
  info "User already in libvirt group, exiting"
  exit 0
else
  sudo usermod -aG libvirt "$USER"
  info "Added user $USER to group libvirt"
fi
