#!/usr/bin/env bash

# Create default basic ~/.zshrc

SCRIPTS_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
. "$SCRIPTS_ROOT/common.sh"

set -euo pipefail

zshrc="$HOME/.zshrc"
[[ -f "$zshrc" ]] || echo "source ~/.config/zsh/zshrc" > "$zshrc"

info "Default ~/.zshrc setup"
