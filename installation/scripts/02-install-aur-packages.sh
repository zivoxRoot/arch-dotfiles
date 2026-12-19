#!/usr/bin/env bash

# Install AUR packages with paru

set -euo pipefail

SCRIPTS_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
. "$SCRIPTS_ROOT/common.sh"

info "Installing paru packages"
paru -S --needed --noconfirm - < "$SCRIPTS_ROOT/../packages/aur.txt"
