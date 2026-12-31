# Arch dotfiles

My personal arch dotfiles, with an automated installation script.

This setup is made for me and may not correspond to everyone since it is tailored to my personal workflow, use at your own risk or freely take parts of my config for yours.

## Features

- Installation script, easily install this whole system
- Fast, it is made with the least dependencies as possible, least daemons running

## Installation

The repo should live at `~/arch-dotfiles`

### Manual installation

```bash
git clone --depth 1 https://github.com/zivoxRoot/arch-dotfiles.git $HOME/arch-dotfiles
cd $HOME/arch-dotfiles
./installation/install.sh
```

### One liner

Copy and paste this line in your terminal

> [!WARNING]
> Always read a script you run from internet, especially in a one liner like the following ones

**One liner with `curl`**
```bash
bash <(curl -fsSL https://raw.githubusercontent.com/zivoxRoot/arch-dotfiles/refs/heads/main/installation/web_install.sh)
```

**One liner with `wget`**
```bash
bash <(wget -qO- https://raw.githubusercontent.com/zivoxRoot/arch-dotfiles/refs/heads/main/installation/web_install.sh)
```

## Documentation & structure

To learn more about how this system is configured, visit the `doc` folder

Packages to install are in `packages`, all folders in `config` are symlinked to `~/.config`, all scripts in `scripts` are symlinked to `~/.local/bin` and this path is added to `$PATH`, and the main installation script at `installation/install.sh` launches all scripts in `installations/scripts/*.sh`, and they all setup a part of the config.
