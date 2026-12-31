#!/usr/bin/env bash

# Install AUR packages with paru

set -euo pipefail

SCRIPTS_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
. "$SCRIPTS_ROOT/common.sh"

info "Installing AUR packages"
mapfile -t packages < <(grep -Ev '^[[:space:]]*(#|$)' "$SCRIPTS_ROOT/../packages/aur.txt")
mapfile -t missing < <(pacman -T "${packages[@]}")

(( ${#missing[@]} == 0 )) || paru -S --needed --noconfirm "${missing[@]}" && info "All AUR packages up to date"
