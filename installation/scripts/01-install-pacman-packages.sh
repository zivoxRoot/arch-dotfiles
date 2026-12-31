#!/usr/bin/env bash

# Install standard packages with pacman

set -euo pipefail

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

info "Installing pacman packages"
grep -Ev '^[[:space:]]*(#|$)' "$REPO/packages/packages.txt" | sudo pacman -S --needed --noconfirm -
