#!/usr/bin/env bash

# Update standards packages

set -euo pipefail

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

info "Updating standard packages"
sudo pacman -Syu
