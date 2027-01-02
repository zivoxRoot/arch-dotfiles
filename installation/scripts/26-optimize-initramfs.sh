#!/usr/bin/env bash

# Trim the initramfs and quiet the boot

set -euo pipefail

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

PRESET="/etc/mkinitcpio.d/linux-zen.preset"
CMDLINE="/etc/kernel/cmdline"

# A wrong command line won't boot
if [[ ! -s "$CMDLINE" ]]; then
  info "$CMDLINE is missing or empty, nothing changed"
  exit 0
fi

# Build a fallback image
sudo sed -i "s/^PRESETS=.*/PRESETS=('default' 'fallback')/; s/^#fallback_options=/fallback_options=/" "$PRESET"

if [[ $(findmnt -no FSTYPE) == "btrfs" ]]; then
  sudo sed -i '/^HOOKS=/ s/ fsck\b//' /etc/mkinitcpio.conf
fi

if ! grep -qw quiet "$CMDLINE"; then
  sudo sed -i '1 s/$/ quiet loglevel=3/' "$CMDLINE"
fi

sudo mkinitcpio -P
info "Boot images rebuilt"
