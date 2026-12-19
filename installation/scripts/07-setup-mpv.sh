#!/usr/bin/env bash

# Download plugins for a better MPV experience

SCRIPTS_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
. "$SCRIPTS_ROOT/common.sh"

set -euo pipefail

TARGET="$HOME/.config/mpv/scripts"

# Scripts already downloaded
[[ -e "$TARGET/thumbfast.lua" || -e "$TARGET/uosc" ]] && { info "Scripts for MPV already installed, exiting"; exit 0; }

mkdir -p "$TARGET"

bash -c "$(curl -fsSL https://raw.githubusercontent.com/tomasklaen/uosc/HEAD/installers/unix.sh)"
curl https://raw.githubusercontent.com/po5/thumbfast/refs/heads/master/thumbfast.lua > "$TARGET/thumbfast.lua"
