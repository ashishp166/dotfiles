# Ensure Homebrew paths take priority
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

# Truecolor (UI)
export TERM=xterm-256color
export COLORTERM=truecolor

# fzf uses fd for listings
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"

# ripgrep defaults (create once)
[ -f "$HOME/.ripgreprc" ] || printf '%s\n' '--hidden' '--glob=!node_modules/**' >"$HOME/.ripgreprc"
export RIPGREP_CONFIG_PATH="$HOME/.ripgreprc"

# eza replaces ls (icons + nice defaults)
if command -v eza >/dev/null 2>&1; then
	alias ls='eza -al --group-directories-first --icons'
	alias ll='eza -l --git --icons'
	alias la='eza -a --icons'
	alias lt='eza -T --git-ignore --level=2 --icons' # tree view
fi

# bat prettifies man/cat
export BAT_THEME="gruvbox-dark"
export MANPAGER="sh -c '\''col -bx | bat -l man -p'\'"
alias cat='bat --pager=never' # remove if you want original cat

# better diffs
alias diff='colordiff'
git config --global core.pager "diff-so-fancy | less --tabs=4 -RFX"

# short helpers
alias https='http --default-scheme=https' # httpie
alias help='tldr --theme base16'
alias duh='ncdu -x'
alias lite='litecli'
alias pg='pgcli'

# brew (x86) helper
alias brow='arch --x86_64 /usr/local/Homebrew/bin/brew'

# neovim habit
alias vim='nvim'
