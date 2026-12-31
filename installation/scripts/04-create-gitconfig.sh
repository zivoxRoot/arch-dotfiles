#!/usr/bin/env bash

# Prompt the user for his git username and email, then create ~/.gitconfig

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

set -euo pipefail

TARGET="$HOME/.gitconfig"

# ~/.gitconfig already exists, skip
[[ -e "$TARGET" ]] && { info "~/.gitconfig already exists, exiting"; exit 0; }

read -p "Enter your git username: " username
read -p "Enter your git email: " email

cat <<EOF > "$HOME/.gitconfig"
[user]
  name = $username
  email = $email

[init]
  defaultBranch = main

[core]
  pager = "delta"
EOF

[[ $? -eq 0 ]] && ok "Created ~/.gitconfig" || warn "Error creating gitconfig"
