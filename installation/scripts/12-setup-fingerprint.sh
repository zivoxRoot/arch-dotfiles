#!/usr/bin/env bash

# Start fingerprint services and add config to PAM

SCRIPTS_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
. "$SCRIPTS_ROOT/common.sh"

set -euo pipefail

if [[ $(systemctl is-active python3-validity.service) == "active" ]]; then
  info "Python validity already running, exiting"
  exit 0
else
  sudo systemctl enable --now python3-validity.service
  info "Started python validity"
fi

for file in /etc/pam.d/login /etc/pam.d/sudo; do
    if ! grep -qE '^auth[[:space:]]+sufficient[[:space:]]+pam_fprintd\.so$' "$file"; then
      sudo sed -i '1i auth    sufficient    pam_fprintd.so' "$file"
      info "Adding PAM rule to $file"
    else
      info "Necessary PAM rule already in $file"
    fi
done
