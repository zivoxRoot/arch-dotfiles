# Arch dotfiles

## Installation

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

### Manually

```bash
git clone --depth 1 https://github.com/zivoxRoot/arch-dotfiles.git $HOME/arch-dotfiles
cd $HOME/arch-dotfiles
./installation/install.sh
```
