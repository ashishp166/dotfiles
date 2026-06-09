# Dotfiles

My personal config for Neovim and tmux.

> Previous configs are archived in the [`old/`](old/) folder.

## What's included

| Tool | Config |
|------|--------|
| Neovim | `nvim/init.lua` — plugins, LSP, keymaps |
| tmux | `tmux/tmux.conf` — prefix, splits, pane nav |

## Install on a new machine

```bash
# 1. Install dependencies

# Mac:
brew install neovim tmux ripgrep git node

# Linux:
sudo apt install neovim tmux ripgrep git nodejs

# 2. Clone this repo
git clone https://github.com/ashishp166/dotfiles.git ~/dotfiles

# 3. Run install script (symlinks configs to the right places)
cd ~/dotfiles && bash install.sh

# 4. Open nvim and install plugins
nvim
# Inside nvim run:
:Lazy sync
```

## Neovim plugins

- **lazy.nvim** — plugin manager
- **catppuccin** — colorscheme
- **nvim-treesitter** — syntax highlighting
- **nvim-lspconfig + mason** — language servers (C/C++ via clangd, run `:Mason` to add more)
- **nvim-cmp + luasnip** — autocompletion and snippets
- **telescope.nvim** — fuzzy file finder and grep
- **nvim-tree** — file explorer
- **bufferline** — IDE-style tabs at the top
- **lualine** — status line
- **gitsigns** — git diff indicators in gutter
- **Comment.nvim** — comment toggling
- **nvim-autopairs** — auto close brackets/quotes
- **which-key** — keymap popup on Space

## Adding a new language server

Open nvim, run `:Mason`, find the server (e.g. `pyright` for Python), press `i` to install. Then add to `nvim/init.lua`:

```lua
vim.lsp.enable("pyright")
```

## Cheat sheet

See [CHEATSHEET.md](CHEATSHEET.md)
