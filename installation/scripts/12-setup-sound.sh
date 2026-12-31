#!/usr/bin/env bash

# Start sound services

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

set -euo pipefail

if [[ $(systemctl is-active pipewire.service pipewire-pulse.service wireplumber.service | grep inactive) == "" ]]; then
  info "Sound services already running, exiting"
  exit 0
else
  # sudo systemctl enable --now pipewire.service pipewire-pulse.service wireplumber.service
  info "Started sound services"
fi
