#!/usr/bin/env bash

# Clones the repo and launch the install script, made for one liner installation with `curl` or `wget`
# Do not launch manually after cloning the repo!

set -euo pipefail
shopt -s nullglob

REPO="https://github.com/zivoxRoot/arch-dotfiles.git"
INSTALL_DIR="$HOME/arch-dotfiles"

main() {
  echo "This script will install Arch Linux packages and clone arch-dotfiles."
  read -rp "Do you want to continue? [y/N] " answer

  [[ "$answer" =~ ^[Yy]$ ]] || {
    echo "Installation cancelled."
    exit 0
  }

  echo -e "\n=== Updating packages and installing git"
  sudo pacman -Syu --needed git

  echo -e "\n=== Cloning repository at ~"
  if [[ -d "$INSTALL_DIR" ]]; then
    echo "ERROR: $INSTALL_DIR already exists"
    exit 1
  fi
  git clone --depth=1 "$REPO" "$HOME/arch-dotfiles"

  echo -e "\n=== Launching the installation script"
  "$INSTALL_DIR/installation/install.sh"
}

main
