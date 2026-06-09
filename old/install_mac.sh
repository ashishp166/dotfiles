#!/usr/bin/env bash
set -euo pipefail

# Xcode Command Line Tools (if missing)
xcode-select -p >/dev/null 2>&1 || xcode-select --install || true

# Homebrew (Apple Silicon path)
if ! command -v brew >/dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/instal  /bin/bash -c "$("
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Install your apps from Brewfile (if present)
if [ -f "./Brewfile" ]; then
  brew bundl  brew bundl  brew bundl  brew bundl  brew bundl  brew bundl  brew bundl  brew bundl  brew bundl  brew bundl  brew bundl  breo-update-rc || true

# Symlink dotfiles int# Symlink dotfiles int# Symlink name "$HOME/$2")"; ln -snf "$PWD/$1" "$HOME/$2"; echo "Linked ~/$2 → $1"; }
link ".bashrc" ".bashrc"
[ -f .bash_profile ] && link ".bash_profile" ".bash_profile"
link ".zshrc" ".zslink ".zshrc" ".zslink ".zshrc" ".zslink ".zs"
link ".config/nvim" ".config/nvim"

# Default shell zsh (safe if# Default shell zsh (safe if# Def true

echo "Done. Open a new terminal or run: source ~/.zshrc"
echo "Then sync Neovim plugins once:  nvim --headless \"+Lazy! sync\" +qa"
