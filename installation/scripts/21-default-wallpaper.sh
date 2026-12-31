#!/usr/bin/env bash

# Set default wallpaper and theme

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

set -euo pipefail

awww-daemon >/dev/null 2>&1 &
disown

if is_first_install; then
  info "Setting up default wallpaper"
  "$HOME/.local/bin/dot-switch-wallpaper" "$REPO/default.jpg"
else
  info "Not your first install, not setting up default wallpaper"
fi
