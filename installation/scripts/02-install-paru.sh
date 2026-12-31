#!/usr/bin/env bash

# Install paru AUR helper

set -euo pipefail

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

if command -v paru >/dev/null 2>&1; then
	info "paru already installed, exiting script"
	exit 0
fi

TARGET="$(mktemp -d)"
trap 'rm -rf "$TARGET"' EXIT

if git clone --quiet --depth=1 https://aur.archlinux.org/paru-bin.git "$TARGET"; then
	ok "Paru repository downloaded"
else
	die "Couldn't download paru repository"
fi

if makepkg -D "$TARGET" -si; then
	ok "Paru installed successfully"
else
	die "Couldn't build paru"
fi
