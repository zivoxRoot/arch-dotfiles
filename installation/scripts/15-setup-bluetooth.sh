#!/usr/bin/env bash

# Setup bluetooth

set -euo pipefail

SCRIPTS_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
. "$SCRIPTS_ROOT/common.sh"

if sudo systemctl is-active bluetooth.service; then
  info "Bluetooth service already running"
else
  info "Starting bluetooth service"
  sudo systemctl enable --now bluetooth.service
fi
