# Cheat Sheet

## Neovim — Leader = `Space`

### Files
| Key | Action |
|-----|--------|
| `Space e` | Toggle file tree |
| `Space ff` | Find file by name |
| `Space fg` | Search text across all files (grep) |
| `Space fb` | Show all open tabs/buffers |
| `Space fd` | Show all errors/warnings |
| `Ctrl+l/h` | Move focus: tree ↔ editor |

### File Tree (inside `Space e`)
| Key | Action |
|-----|--------|
| `Enter` | Open file |
| `v` | Open in vertical split |
| `s` | Open in horizontal split |
| `a` | Create file (`folder/file.txt` creates both) |
| `a` + `name/` | Create folder (trailing `/`) |
| `d` | Delete |
| `r` | Rename |
| `x` / `c` / `p` | Cut / Copy / Paste |
| `m` | Move (prompts for destination) |

### Tabs / Buffers
| Key | Action |
|-----|--------|
| `Shift+L` | Next tab |
| `Shift+H` | Previous tab |
| `Space x` | Close current tab |

### LSP
| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gr` | Find all references |
| `K` | Hover docs |
| `Space rn` | Rename symbol |
| `Space ca` | Code action / quick fix |
| `Space f` | Format file |
| `[d` / `]d` | Previous / next error |

### Autocompletion
| Key | Action |
|-----|--------|
| `Ctrl+Space` | Trigger completion |
| `Ctrl+n` / `Ctrl+p` | Navigate suggestions |
| `Enter` | Confirm selection |
| `Tab` | Next item or expand snippet |

### Editing
| Key | Action |
|-----|--------|
| `gcc` | Toggle comment (line) |
| `gc` (visual) | Toggle comment (selection) |
| `J` / `K` (visual) | Move lines down / up |
| `>` / `<` (visual) | Indent right / left |
| `Ctrl+d` / `Ctrl+u` | Scroll half page (centered) |

### Splits
| Key | Action |
|-----|--------|
| `:vsp` | Vertical split |
| `:sp` | Horizontal split |
| `Ctrl+h/j/k/l` | Move between splits |

---

## tmux — Prefix = `Ctrl+a`

### Panes
| Key | Action |
|-----|--------|
| `Ctrl+a \|` | Split vertically |
| `Ctrl+a -` | Split horizontally |
| `Ctrl+h/j/k/l` | Move between panes |
| `Ctrl+a H/J/K/L` | Resize pane |
| `exit` or `Ctrl+d` | Close pane |

### Windows (full screen tabs)
| Key | Action |
|-----|--------|
| `Ctrl+a c` | New window |
| `Shift+Left/Right` | Previous / next window |
| `Ctrl+a 1/2/3` | Jump to window by number |

### Sessions
| Key | Action |
|-----|--------|
| `Ctrl+a d` | Detach (keep running in background) |
| `tmux attach` | Re-attach last session |
| `tmux new -s name` | New named session |
| `tmux ls` | List sessions |

### Copy Mode
| Key | Action |
|-----|--------|
| `Ctrl+a [` | Enter scroll/copy mode |
| `j/k` | Scroll line by line |
| `Ctrl+u/d` | Scroll half page |
| `v` | Start selection |
| `y` | Copy and exit |
| `q` | Quit without copying |
| `Ctrl+a ]` | Paste |

### Other
| Key | Action |
|-----|--------|
| `Ctrl+a r` | Reload tmux config |
