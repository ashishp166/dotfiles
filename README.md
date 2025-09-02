# Dotfiles (Shell + LazyVim) 🚀

A portable, reproducible setup for macOS that includes:

- **Shell tooling**: zoxide, fzf (+Ctrl-T / Ctrl-R), fd, ripgrep (rg), eza (modern ls), bat, httpie, tldr, asciinema, colordiff, diff-so-fancy, tree, litecli, pgcli, ncdu
- **Neovim (LazyVim)**: Telescope (+fzf-native), Neo-tree, ToggleTerm, flash.nvim, indent-blankline (ibl), Gruvbox theme, LSP (pyright/gopls), nvim-cmp, smear-cursor
- **Starship** prompt, Conda, nvm, Rust wired via rc files
- Works in **Warp** or **iTerm2** (set a Nerd Font for icons)

> ✅ **All Lua files are included.** This repo tracks your entire `~/.config/nvim` (including `lua/` and plugin specs). The installer **symlinks** it to your home directory on any new machine.

---

## One-time install on a new Mac

```bash
git clone https://github.com/ashishp16/dotfiles ~/dotfiles
cd ~/dotfiles
./install_mac.sh

# Reload shell and sync Neovim plugins
source ~/.zshrc          # or: source ~/.bashrc if you use bash
nvim --headless "+Lazy! sync" +qa
````

**Tip:** Set your terminal font to **JetBrains Mono Nerd Font** (installed by the script) so icons show in eza / Neo-tree / Telescope.

---

## What’s included

### Shell tools

* **zoxide** — smarter `cd` (`z <name>` / `cdi <name>`)
* **fzf** — fuzzy picking (**Ctrl-T** files, **Ctrl-R** history)
* **fd** — fast file finder (fzf’s default source)
* **ripgrep (rg)** — recursive text search
* **eza** — pretty `ls` with icons & git info (`ls`, `ll`, `lt`, `la`)
* **bat** — pretty `cat` + manpage viewer
* **httpie** — human-friendly HTTP client
* **tldr** — example-driven “man pages” (`tldr rg`)
* **asciinema** — record/play terminal sessions
* **colordiff** + **diff-so-fancy** — readable diffs
* **tree** — folder tree
* **litecli / pgcli** — nicer SQLite / Postgres CLIs
* **ncdu** — interactive disk usage

### Neovim (LazyVim)

* **Telescope** + `telescope-fzf-native` (super fast fuzzy)
* **Neo-tree** (file explorer)
* **ToggleTerm** (`Ctrl-\`)
* **folke/flash** (superjump: `s`, `S`, `<C-s>`)
* **indent-blankline (ibl)** (indent guides)
* **Gruvbox** theme
* **LSP** (pyright, gopls) via Mason
* **nvim-cmp** (completion with `<Tab>` / `<S-Tab>`, `<CR>` confirm)
* **smear-cursor** (kitty-style cursor trail)

---

## Repo layout

```
dotfiles/
├─ install_mac.sh               # one-shot bootstrapper
├─ Brewfile                     # exact Homebrew apps
├─ .bashrc                      # bash config (loads fzf bindings, aliases)
├─ .bash_profile                # ensures bash loads .bashrc (macOS)
├─ .zshrc                       # zsh config (Warp default)
├─ .shell/
│  └─ aliases.sh                # shared aliases/env (both shells)
└─ .config/
   └─ nvim/
      ├─ init.lua               # LazyVim starter
      └─ lua/
         ├─ config/
         │  └─ keymaps.lua      # optional; also map <C-n> via plugin spec
         └─ plugins/
            ├─ ui.lua           # Gruvbox + smear-cursor
            ├─ flash.lua        # folke/flash + keys
            ├─ terminal.lua     # ToggleTerm
            ├─ indent.lua       # IBL
            ├─ lsp.lua          # pyright/gopls via Mason
            ├─ telescope-fzf.lua# fzf-native (depends on telescope; guarded)
            └─ neotree-keys.lua # maps <C-n> to Neo-tree toggle
```

> To update from your live machine:
> `rsync -a --delete ~/.config/nvim ./ .config/` and commit.

---

## Daily cheat sheet

### Shell

* **Jump dirs**: `z <name>` / `cdi <name>`
* **Fuzzy pick file**: **Ctrl-T** (shell)
* **Fuzzy history**: **Ctrl-R**
* **Find files**: `fd PATTERN`
* **Text search**: `rg "needle"`
* **List**: `ls` (icons), `ll` (long+git), `la` (all), `lt` (tree)
* **View**: `bat file.py`
* **Docs**: `tldr rg`
* **HTTP**: `https example.com`
* **Disk**: `duh` (ncdu)
* **DB**: `lite path/to.db`, `pg -h host -U user db`

### Neovim

* **Leader** = **Space** (LazyVim default)
* **File finder**: `<Space> f f`
* **Live grep**: `<Space> f g`
* **Explorer**: `<Space> e` (and **Ctrl-n** toggles Neo-tree)
* **Terminal**: `Ctrl-\`
* **Flash jumps**: `s`, `S`, `<C-s>` during `/` search
* **LSP**: `gd` (def), `gr` (refs), `K` (hover), `[d`/`]d` (diags), `<Space> c a` (actions), `<Space> c r` (rename)
* **Completion**: `<Tab>` / `<S-Tab>` to cycle, `<CR>` confirm

**How `<leader>` works:** it’s a prefix key; in LazyVim it’s **Space**. So `<leader> f f` means press Space, then `f`, then `f`.

**How `Ctrl-T` works (shell):** fzf’s keybindings define a *file widget*. Press **Ctrl-T**, a picker appears (sourced by `fd`), choose files, and their paths are inserted at your cursor in the command line.

---

## Verification (after install)

**Shell**

```bash
# fzf bindings (bash)
bind -S | grep -i fzf-file-widget || true
# fzf bindings (zsh)
bindkey | grep -i fzf || true

printf "cat "
# press Ctrl-T → pick a file → path should insert after "cat "

z ~; z Desktop   # or: cdi ~ / cdi Desktop
ls; ll; lt
tldr rg
rg "TODO" 2>/dev/null || true
```

**Neovim**

* `<Space> f f` → Telescope file finder
* `<Space> f g` → live grep
* `<Space> e` or **Ctrl-n** → Neo-tree
* `Ctrl-\` → ToggleTerm
* `s` / `S` → Flash jumps

---

## Troubleshooting

* **fzf Ctrl-T doesn’t work (bash)**
  macOS uses login shells; make sure bash loads `.bashrc`:

  ```bash
  echo '[ -f ~/.bashrc ] && . ~/.bashrc' >> ~/.bash_profile
  source ~/.bash_profile
  "$(brew --prefix)"/opt/fzf/install --key-bindings --completion --no-update-rc
  source ~/.bashrc
  bind -S | grep -i fzf-file-widget
  ```

* **Telescope error / fzf-native build**
  Install Xcode CLT for `make`: `xcode-select --install`.
  `telescope-fzf.lua` guards `require('telescope')` and checks `make`.

* **Neo-tree `<Ctrl-n>` doesn’t toggle**
  Mapping is in `plugins/neotree-keys.lua`. In Neovim, run `:Lazy` to confirm it loaded.
  Also try `<Space> e` (built-in explorer toggle).

* **Icons missing**
  Set terminal font to **JetBrains Mono Nerd Font** (or any Nerd Font).

* **Conda base auto-activates**
  Disable: `conda config --set auto_activate_base false`, then remove any `source .../activate` in `.bashrc`.

---

## Updating & porting

* **Update Homebrew list** after changes:

  ```bash
  brew bundle dump --force --file=./Brewfile
  git add Brewfile && git commit -m "Update Brewfile" && git push
  ```

* **Update Neovim config**:
  Edit files in `.config/nvim/`, then:

  ```bash
  git add -A && git commit -m "Update nvim config" && git push
  # on other machines
  cd ~/dotfiles && git pull
  nvim --headless "+Lazy! sync" +qa
  ```

* **Resnapshot from a live machine** (if editing outside the repo):

  ```bash
  rsync -a --delete ~/.config/nvim ./ .config/
  cp -f ~/.zshrc ~/.bashrc .
  [ -f ~/.bash_profile ] && cp -f ~/.bash_profile . || true
  [ -d ~/.shell ] && rsync -a ~/.shell/ ./.shell/
  ```

---

## Starship + Terminals

* **Install**: `brew install starship`
* **Init** (already in rc): `eval "$(starship init zsh)"` / `eval "$(starship init bash)"`
* **Config**: `~/.config/starship.toml` (optional).
* **Warp**: uses zsh by default; set Nerd Font in settings.
* **iTerm2**: Profiles → General → Command: login shell (zsh), set Nerd Font.
* **Check**: `starship explain`, `starship --version`.

---

## License

Personal dotfiles; adapt freely.
