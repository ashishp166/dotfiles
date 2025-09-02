# ---------- Node (nvm) ----------
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
# bash completion (ok for bash)
[ -s "$NVM_DIR/bash_completion" ] && . "$NVM_DIR/bash_completion"

# ---------- Conda ----------
# If you want base to auto-activate in bash, keep the next line.
# Otherwise remove it and run `conda config --set auto_activate_base false`.
source /Users/ashish/anaconda3/bin/activate

# ---------- Starship prompt ----------
eval "$(starship init bash)"

# ---------- Rust ----------
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# ---------- Bun ----------
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# ---------- SUMO ----------
export SUMO_HOME="/usr/share/sumo"

# ---------- Homebrew (Apple Silicon first) ----------
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

# ---------- zoxide (bash) ----------
# Use 'cd' as the command (or change --cmd if you prefer 'z')
eval "$(zoxide init --cmd cd bash)"
alias cdi='z' # your requested alias mapping to z

# ---------- fzf keybindings (bash) ----------
[ -f ~/.fzf.bash ] && source ~/.fzf.bash

# ---------- Shared aliases (optional) ----------
[ -f "$HOME/.shell/aliases.sh" ] && . "$HOME/.shell/aliases.sh"
