# Apps

> Source files: [16-default-terminal-apps.sh](../installation/scripts/16-default-terminal-apps.sh) [dot-manage-terminal-app](../scripts/dot-manage-terminal-app) [dot-manage-desktop-app](../scripts/dot-manage-desktop-app) [installation script](../installation/install.sh)

A good set of default apps to be able to do pretty much anything on a fresh installation, without bloating the system.

## Philosophy

The concept of these dotfiles being minimalism and efficiency, most of its apps are TUI apps, launched from a terminal and costing as few ressources as possible.

However to keep the user experience correct, these utility TUI apps are put into a desktop entry for the launcher and launched into a floating terminal window, which allows the user to use them like real apps.

In this quest to a clean and debloated system the installation script also removes some default installed apps on a fresh arch linux X hyprland installation, and hide some of them having a desktop entry but being useless to be launched by themselves.

## The terminal app script

[dot-manage-terminal-app](../scripts/dot-manage-terminal-app) creates an entry for a terminal app. This script takes the program and verify it exists, takes an optional display name, and an icon. It can also be launched as a TUI to ask these information from the user step by step.

During the installation, the [16-default-terminal-apps.sh](../installation/scripts/16-default-terminal-apps.sh) script uses [dot-manage-terminal-app](../scripts/dot-manage-terminal-app) to create a list of terminal apps with an icon and an entry in the launcher.

## Apps hiding & removing

[03-remove-unwanted-apps.sh](../installation/scripts/03-remove-unwanted-apps.sh) hides apps installed by default on a fresh arch installation but that we don't want (currently only `dolphin` and `kitty`)

And in the main [installation script](../installation/install.sh) the [dot-manage-desktop-app](../scripts/dot-manage-desktop-app) script is called to hide a list of default apps we want to keep but not have in our launcher get hidden, the hiding process copies the `.desktop` file from **/usr/share/applications/** to **~/.local/share/applications/**, and add a `NoDisplay=true` in their description.

The path **~/.local/share/applications/** takes precedence over **/usr/share/applications/** so these desktop apps are not visible anymore.
