#!/usr/bin/env bash

set -uo pipefail
shopt -s nullglob

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
. "$REPO/installation/common.sh"

SCRIPTS_DIR="$REPO/installation/scripts"
LAUNCH_FAILED=0
FAILURES=0
FAILED_SCRIPTS_FOLDER="$HOME/.local/state/dotfiles"
FAILED_SCRIPTS_LIST="$FAILED_SCRIPTS_FOLDER/failed-scripts.txt"

forget_failed() {
  grep -vxF "$1" "$FAILED_SCRIPTS_LIST" > "$FAILED_SCRIPTS_LIST.tmp"
  mv "$FAILED_SCRIPTS_LIST.tmp" "$FAILED_SCRIPTS_LIST"
}

remember_failed() {
  grep -qxF -- "$1" "$FAILED_SCRIPTS_LIST" || echo "$1" >> "$FAILED_SCRIPTS_LIST"
}

launch_script() {
	local name
	name=${1##*/}
	echo -e "\n$C_G=== $name ===$C_0"
	if "$1"; then
    forget_failed "$name"
  else
    remember_failed "$name"
		FAILURES=$((FAILURES + 1))
	fi
}

usage() {
  cat <<EOF
Install the dotfiles, launch all scripts in ./scripts

Usage: $0 [OPTIONS]

OPTIONS
  -h, --help    show help menu
  -f, --failed  only launch scripts that failed at last run
EOF
}

while [[ $# -gt 0 ]]; do
  case $1 in
    --help|-h) usage; exit 0 ;;
    --failed|-f) LAUNCH_FAILED=1; shift ;;
    *) die "Unknown option: $1"
  esac
done

main() {
  mkdir -p "$FAILED_SCRIPTS_FOLDER"

  if (( LAUNCH_FAILED )); then
    if [[ ! -s $FAILED_SCRIPTS_LIST ]]; then
      ok "No failed scripts to run"
      exit 0
    fi
    local name failed
    mapfile -t failed < "$FAILED_SCRIPTS_LIST"
    for name in "${failed[@]}"; do
      if [[ -f "$SCRIPTS_DIR/$name" ]]; then
        launch_script "$SCRIPTS_DIR/$name"
      else
        warn "$name no longer exists, removing it from the list"
        forget_failed "$name"
      fi
    done
  else
    : > "$FAILED_SCRIPTS_LIST"
    for script in "$SCRIPTS_DIR"/*.sh; do
      launch_script "$script"
    done
  fi

  echo -e "\n$C_G=============================$C_0"
  echo -e "$C_G=== Installation finished ===$C_0"
  echo -e "$C_G=============================$C_0\n"

  if (( FAILURES == 0 )); then
    ok "Installation finished with no error"
  else
    warn "Installation finished, $FAILURES scripts failed"
    info "List of failed scripts at $FAILED_SCRIPTS_LIST:"
    info "Rerun this script with --failed to launch only failed scripts"
    cat "$FAILED_SCRIPTS_LIST"
  fi

  if is_first_install; then
    info "Please reboot your machine"
  fi

  mark_first_install_done
}

main
