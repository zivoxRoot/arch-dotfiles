#!/usr/bin/env bash

# Start the TLP service

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

set -euo pipefail

[[ $(systemctl is-active tlp.service) == "active" ]] && { info "TLP already running, exiting"; exit 0; }

sudo systemctl enable --now tlp.service

[[ $? -eq 0 ]] && info "TLP started" || warn "Error starting TLP"
