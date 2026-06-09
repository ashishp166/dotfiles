#!/bin/bash
# ===========================================
# Dotfiles Install Script
# Run this on any new machine:
#   git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles
#   cd ~/dotfiles && bash install.sh
# ===========================================

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Installing dotfiles from $DOTFILES_DIR"

# ---- Neovim ----
echo "==> Setting up Neovim config..."
mkdir -p ~/.config/nvim
ln -sf "$DOTFILES_DIR/nvim/init.lua" ~/.config/nvim/init.lua
echo "    Neovim config linked"

# ---- tmux ----
echo "==> Setting up tmux config..."
mkdir -p ~/.config/tmux
ln -sf "$DOTFILES_DIR/tmux/tmux.conf" ~/.config/tmux/tmux.conf
echo "    tmux config linked"

# ---- Check dependencies ----
echo ""
echo "==> Checking dependencies..."

check() {
  if command -v "$1" &>/dev/null; then
    echo "    [OK] $1"
  else
    echo "    [MISSING] $1 — install with: $2"
  fi
}

check "nvim"    "brew install neovim  (mac) | sudo apt install neovim  (linux)"
check "tmux"    "brew install tmux    (mac) | sudo apt install tmux    (linux)"
check "rg"      "brew install ripgrep (mac) | sudo apt install ripgrep (linux)"
check "git"     "brew install git     (mac) | sudo apt install git     (linux)"
check "node"    "brew install node    (mac) | sudo apt install nodejs  (linux)"

echo ""
echo "==> Done! Start nvim and run :Lazy sync to install plugins."
echo "==> Start tmux with: tmux new -s main"
