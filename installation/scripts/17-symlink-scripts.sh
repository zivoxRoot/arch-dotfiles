#!/usr/bin/env bash

# Symlink all scripts

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

set -euo pipefail

TARGET="$HOME/.local/bin"

mkdir -p "$TARGET"

[[ -e "$TARGET/dot-link-each" ]] || "$REPO/scripts/dot-link-one" "$REPO/scripts/dot-link-each" "$TARGET"
[[ -e "$TARGET/dot-link-one" ]] || "$REPO/scripts/dot-link-one" "$REPO/scripts/dot-link-one" "$TARGET"
export PATH="$TARGET:$PATH"
dot-link-each "$REPO/scripts" "$TARGET"
