#!/usr/bin/env bash

# Start syncthing

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

set -euo pipefail

if [[ $(systemctl is-active syncthing@$USER.service) == "active" ]]; then
  info "Syncthing already running, exiting"
  exit 0
else
  sudo systemctl enable --now syncthing@$USER.service
  info "Started syncthing service for user $USER"
fi
