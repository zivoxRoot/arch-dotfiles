#!/usr/bin/env bash

# Reload systemd timers

set -euo pipefail

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

info "Reloading custom systemd timers"

systemctl --user daemon-reload
systemctl --user enable --now daily-note.timer
