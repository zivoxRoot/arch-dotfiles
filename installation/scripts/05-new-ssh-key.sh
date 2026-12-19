#!/usr/bin/env bash

# Create a new SSH key using the email in ~/.gitconfig

SCRIPTS_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
. "$SCRIPTS_ROOT/common.sh"

set -euo pipefail

CONFIG="$HOME/.gitconfig"
KEY_PATH="$HOME/.ssh/id_ed25519"
EMAIL=""

# SSH key already exists, exit
[[ -e "$KEY_PATH" ]] && { warn "SSH key already exists at $KEY_PATH, exiting script"; exit 0; }

# ~/.gitconfig doesn't exist, exit
[[ -e "$CONFIG" ]] || { warn "~/.gitconfig doesn't exist, you must first create it with your git credentials, exiting the script"; exit 0; }

# Get email
EMAIL=$(awk '/email/ { print $3 }' "$CONFIG")
[[ $EMAIL == "" ]] && die "Could not get email from ~/.gitconfig"

# Create the key
ssh-keygen -t ed25519 -C "$EMAIL" -N "" -f "$KEY_PATH"
eval "$(ssh-agent -s)"
ssh-add "$KEY_PATH"
