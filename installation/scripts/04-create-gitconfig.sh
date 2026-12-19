#!/usr/bin/env bash

# Prompt the user for his git username and email, then create ~/.gitconfig

SCRIPTS_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
. "$SCRIPTS_ROOT/common.sh"

set -euo pipefail

TARGET="$HOME/.gitconfig"

# ~/.gitconfig already exists, skip
[[ -e "$TARGET" ]] && { warn "~/.gitconfig already exists, exiting the script"; exit 0; }

read -p "Enter your git username: " username
read -p "Enter your git email: " email

cat <<EOF > "$HOME/.gitconfig"
[user]
  username = $username
  email = $email

[init]
  defaultBranch = main

[core]
  pager = "delta"
EOF

[[ $? -eq 0 ]] && ok "Created ~/.gitconfig" || warn "Error creating gitconfig"
