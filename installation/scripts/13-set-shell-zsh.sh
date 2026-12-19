#!/usr/bin/env bash

# Set the default shell for the user to zsh

SCRIPTS_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
. "$SCRIPTS_ROOT/common.sh"

set -euo pipefail

if [[ $(echo "$SHELL" | grep -q "zsh") == "" ]]; then
  info "User shell already set to zsh, exiting"
  exit 0
else
  chsh -s /bin/zsh
  info "User shell set to zsh"
fi
