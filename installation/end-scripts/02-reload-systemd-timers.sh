#!/usr/bin/env bash

# Reload systemd timers

set -euo pipefail

SCRIPTS_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
. "$SCRIPTS_ROOT/common.sh"

info "Reloading custom systemd timers"

systemctl --user daemon-reload
systemctl --user enable --now daily-note.timer
