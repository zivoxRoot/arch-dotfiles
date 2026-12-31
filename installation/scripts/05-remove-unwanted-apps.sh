#!/usr/bin/env bash

# Remove a list of apps installed by default

set -euo pipefail

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

programs=(dolphin kitty)

for p in "${programs[@]}"; do
	if ! command -v "$p" >/dev/null 2>&1; then
		info "Program $p not installed, skipping"
		continue
	fi
	if sudo pacman -Rns --noconfirm "$p"; then
		info "Removed program $p"
	else
		warn "Could not remove program $p"
	fi
done
