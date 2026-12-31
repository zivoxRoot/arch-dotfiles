#!/usr/bin/env bash

# Update standards packages

set -euo pipefail

SCRIPTS_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
. "$SCRIPTS_ROOT/common.sh"

info "Updating standard packages"
sudo pacman -Syu
