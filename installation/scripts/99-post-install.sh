#!/usr/bin/env bash

# Show post-install message

set -euo pipefail

SCRIPTS_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
. "$SCRIPTS_ROOT/common.sh"

FIRST_INSTALL=1
STATE_FOLDER="$HOME/.local/state/dotfiles"
FIRST_INSTALL_FILE="$STATE_FOLDER/not-first-install.txt"
TARGET="$HOME/POST-INSTALL.md"

[[ -e "$FIRST_INSTALL_FILE" ]] && exit 0

cat <<'EOF' > "$TARGET"
# Post install

Here are the next steps for you to have your setup completed

## How to use

> `mainmod` is your windows key (generally between ctrl and alt)

- Open apps using `mainmod + space`
- Open the *main menu* using `alt + space`
- A lot of keyboard shortcuts are already there for you:
  - `mainmod + w` for wifi
  - `mainmod + b` for bluetooth
  - `mainmod + ,` to see all keyboard shortcuts

## Next steps

### Connect to your wifi and your bluetooth devices

### Connect to your accounts on
- Telegram
- In zen browser to your favorite websites

### Restore your files from USB
- Open the main menu and launch **Backup > Restore from USB** or **Backup > Restore from PI**

### Sync laptop with phone
- Open `syncthing`'s web UI on laptop (localhost:8384)

### Dark & light theme

In zen browser about:config page, set

- widget.use-xdg-desktop-portal.settings: 1
- ui.systemUsesDarkTheme: not set
- layout.css.prefers-color-scheme.content-override: 2

### Register your fingerprints for sudo and login
- Open the main menu and launch **Register fingerprint**
EOF

info "Wrote post install guide at $TARGET"

mkdir -p "$STATE_FOLDER"
touch "$FIRST_INSTALL_FILE"
