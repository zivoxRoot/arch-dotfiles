#!/usr/bin/env bash

# Start docker and add user to group

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

set -euo pipefail

sudo systemctl disable docker.service containerd.service
sudo systemctl enable docker.socket
info "Docker will start on first use"

sudo usermod -aG docker "$USER"
info "Added user $USER to group docker"
