#!/usr/bin/env bash

set -euo pipefail
shopt -s nullglob

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
. "$REPO/installation/common.sh"

APPS_TO_HIDE=(
	foot.desktop
	foot-server.desktop
	htop.desktop
	hyprmon.desktop
  rmpc.desktop
	nautilus-autorun-software.desktop
	nm-applet.desktop
	nm-connection-editor.desktop
	org.freedesktop.Xwayland.desktop
	org.gnupg.pinentry-qt.desktop
	org.kde.polkit-kde-authentication-agent-1.desktop
	org.neovim.nvim.desktop
	qv4l2.desktop
	qvidcap.desktop
	rofi.desktop
	rofi-theme-selector.desktop
	user-dirs-update-gtk.desktop
	uuctl.desktop
	vim.desktop
	xdg-desktop-portal-gtk.desktop
	yazi.desktop
  xgps.desktop
  xgpsspeed.desktop
)
FAILURES=0

show_heading() {
	local heading
	heading="$1"

	printf "\n$C_B####"
	for ((i=0; i < ${#heading}; i++)); do
		printf "#"
	done
	printf "####$C_0"
	echo

	echo "$C_B### $1 ###$C_0"

	printf "$C_B####"
	for ((i=0; i < ${#heading}; i++)); do
		printf "#"
	done
	printf "####$C_0"
	echo
}

launch_script() {
	local name
	name=$(basename $1)
	echo -e "\n$C_G=== $name ===$C_0"
	"$1"
	if [[ $? -ne 0 ]]; then
		warn "Error in script $name"
		FAILURES=$((FAILURES + 1))
	fi
}

main() {
	# Update packages
	show_heading "Updating packages"
	sudo pacman -Syu

	# Launch each script in order
	show_heading "Launching scripts"
	for script in $REPO/installation/scripts/*.sh; do
		launch_script "$script"
	done

	# Symlink all scripts
	show_heading "Symlinking scripts"
	mkdir -p "$HOME/.local/bin"
	[[ -e "$HOME/.local/bin/dot-link-each" ]] || "$REPO/scripts/dot-link-one" "$REPO/scripts/dot-link-each" "$HOME/.local/bin"
	[[ -e "$HOME/.local/bin/dot-link-one" ]] || "$REPO/scripts/dot-link-one" "$REPO/scripts/dot-link-one" "$HOME/.local/bin"
	export PATH="$HOME/.local/bin:$PATH"
	dot-link-each "$REPO/scripts" "$HOME/.local/bin"

	# Symlink all config files
	show_heading "Symlinking configuration files"
	mkdir -p "$HOME/.config"
	dot-link-each "$REPO/config" "$HOME/.config" --backup

	# Create default basic ~/.zshrc
  zshrc="$HOME/.zshrc"
	[[ -f "$zshrc" ]] || echo "source ~/.config/zsh/zshrc" > "$zshrc"

	# Hide unwanted desktop apps
	show_heading "Hiding default desktop apps we don't want"
	dot-manage-desktop-app "${APPS_TO_HIDE[@]}"

  # Set default wallpaper and theme
  is_first_install && dot-switch-wallpaper "$REPO/default.jpg" >/dev/null 2>&1

	# Launch end scripts
	show_heading "Launching end scripts"
	for script in $REPO/installation/end-scripts/*.sh; do
		launch_script "$script"
	done

	echo
	if [[ FAILURES -eq 0 ]]; then
    ok "Installation finished"
    if is_first_install; then
      info "Please reboot your machine"
    fi
	else
		warn "Installation finished, $FAILURES scripts failed"
	fi
  mark_first_install_done
}

main
