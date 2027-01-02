#!/usr/bin/env bash

# Hide the systemd-boot menu

set -euo pipefail

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

CONF="$(bootctl --print-esp-path)/loader/loader.conf"

if sudo grep -q '^timeout' "$CONF"; then
  sudo sed -i 's/^timeout.*/timeout 0/' "$CONF"
else
  echo "timeout 0" | sudo tee -a "$CONF" >/dev/null
fi
info "Boot menu timeout set to 0"
