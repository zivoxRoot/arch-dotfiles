#!/usr/bin/env bash

# Hide unwanted desktop apps

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

set -euo pipefail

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

"$HOME/.local/bin/dot-manage-desktop-app" "${APPS_TO_HIDE[@]}"
