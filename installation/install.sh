#!/usr/bin/env bash

set -uo pipefail
shopt -s nullglob

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
. "$REPO/installation/common.sh"

FAILURES=0
FAILED_SCRIPTS_FOLDER="$HOME/.local/state/dotfiles"
FAILED_SCRIPTS_LIST="$FAILED_SCRIPTS_FOLDER/failed-scripts.txt"

launch_script() {
	local name
	name=$(basename $1)
	echo -e "\n$C_G=== $name ===$C_0"
	"$1"
	if [[ $? -ne 0 ]]; then
    echo "$name" >> "$FAILED_SCRIPTS_LIST"
		FAILURES=$((FAILURES + 1))
	fi
}

main() {
  mkdir -p "$FAILED_SCRIPTS_FOLDER"
  echo "" > "$FAILED_SCRIPTS_LIST"

	for script in $REPO/installation/scripts/*.sh; do
		launch_script "$script"
	done

	echo -e "\n$C_G=============================$C_0"
	echo -e "$C_G=== Installation finished ===$C_0"
	echo -e "$C_G=============================$C_0\n"

	if [[ FAILURES -eq 0 ]]; then
    ok "Installation finished with no error"
	else
		warn "Installation finished, $FAILURES scripts failed"
    info "List of failed scripts at $FAILED_SCRIPTS_LIST:"
    cat "$FAILED_SCRIPTS_LIST"
	fi

  if is_first_install; then
    info "Please reboot your machine"
  fi

  mark_first_install_done
}

main
