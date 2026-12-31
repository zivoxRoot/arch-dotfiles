#!/usr/bin/env bash

# Start bluetooth

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

set -euo pipefail

if [[ $(systemctl is-active bluetooth.service) == "active" ]]; then
  info "Bluetooth already running, exiting"
  exit 0
else
  sudo systemctl enable --now bluetooth.service
  info "Started bluetooth service"
fi
