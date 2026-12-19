#!/usr/bin/env bash

# Start docker and add user to group

SCRIPTS_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
. "$SCRIPTS_ROOT/common.sh"

set -euo pipefail

if [[ $(systemctl is-active docker.service) == "active" ]]; then
  info "Docker already running, exiting"
  exit 0
else
  sudo systemctl enable --now docker.service
  info "Started docker service"
fi

# Add user in group
if [[ $(groups) == *docker* ]]; then
  info "User already in docker group, exiting"
  exit 0
else
  sudo usermod -aG docker "$USER"
  info "Added user $USER to group docker"
fi
