#!/usr/bin/env bash

# Set the default shell for the user to zsh

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

set -euo pipefail

if [[ $(echo "$SHELL" | grep "zsh") == "" ]]; then
  chsh -s /bin/zsh
  info "User shell set to zsh"
else
  info "User shell already set to zsh, exiting"
  exit 0
fi
