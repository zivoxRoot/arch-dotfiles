#!/usr/bin/env bash

# Symlink all config files

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

set -euo pipefail

mkdir -p "$HOME/.config"
dot-link-each "$REPO/config" "$HOME/.config" --backup
