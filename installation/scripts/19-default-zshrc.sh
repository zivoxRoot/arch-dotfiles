#!/usr/bin/env bash

# Create default basic ~/.zshrc

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

set -euo pipefail

zshrc="$HOME/.zshrc"
[[ -f "$zshrc" ]] || echo "source ~/.config/zsh/zshrc" > "$zshrc"

info "Default ~/.zshrc setup"
