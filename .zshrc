# ---------- PATH base ----------
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

# ---------- Starship prompt ----------
eval "$(starship init zsh)"

# ---------- Conda (managed by conda init) ----------
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/Users/ashish/anaconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
  eval "$__conda_setup"
else
  if [ -f "/Users/ashish/anaconda3/etc/profile.d/conda.sh" ]; then
    . "/Users/ashish/anaconda3/etc/profile.d/conda.sh"
  else
    export PATH="/Users/ashish/anaconda3/bin:$PATH"
  fi
fi
unset __conda_setup
# <<< conda initialize <<<

# ---------- Node (nvm) ----------
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
# (don’t source bash_completion here; it’s for bash)

# ---------- Rust ----------
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# ---------- Bun ----------
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# ---------- SUMO ----------
export SUMO_HOME="/usr/share/sumo"

# ---------- zoxide (zsh) ----------
eval "$(zoxide init zsh)"
alias cdi='z'

# ---------- fzf keybindings (zsh) ----------
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# ---------- Shared aliases (optional) ----------
[ -f "$HOME/.shell/aliases.sh" ] && . "$HOME/.shell/aliases.sh"

