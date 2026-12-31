#!/usr/bin/env bash

# Install AUR packages with paru

set -euo pipefail

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

info "Installing AUR packages"
mapfile -t packages < <(grep -Ev '^[[:space:]]*(#|$)' "$REPO/packages/aur.txt")
mapfile -t missing < <(pacman -T "${packages[@]}")

(( ${#missing[@]} == 0 )) || paru -S --needed --noconfirm "${missing[@]}" && info "All AUR packages up to date"
