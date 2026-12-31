#!/usr/bin/env bash

# Install standard packages with pacman

set -euo pipefail

SCRIPTS_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
. "$SCRIPTS_ROOT/common.sh"

info "Installing pacman packages"
grep -Ev '^[[:space:]]*(#|$)' "$SCRIPTS_ROOT/../packages/packages.txt" | sudo pacman -S --needed --noconfirm -
