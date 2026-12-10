# tmux Shortcuts

Defined in [`tmux.conf`](tmux.conf). The prefix is `Ctrl + S`: press it, release, then press the key.

## Panes

| Keys | Action |
| --- | --- |
| `Prefix` `\|` / `Prefix` `-` | Split side by side / stacked |
| `Prefix` `h/j/k/l` | Focus left / down / up / right |
| `Alt + H/J/K/L` (no prefix) | Resize left / down / up / right |
| `Prefix` `Shift + H/J/K/L` | Swap left / down / up / right |
| `Prefix` `t` / `Prefix` `Shift + T` | Even horizontal / even vertical layout |
| `Prefix` `z` | Zoom pane |
| `Prefix` `x` | Close pane |
| `Prefix` `!` | Move pane to a new window |
| `Prefix` `Shift + P` | Copy pane ID to the clipboard |

## Windows and sessions

| Keys | Action |
| --- | --- |
| `Prefix` `c` | New window |
| `Prefix` `n` / `Prefix` `p` | Next / previous window |
| `Prefix` `,` | Rename window |
| `Prefix` `&` | Close window |
| `Prefix` `w` / `Prefix` `s` | Window / session list |
| `Prefix` `Shift + N` | New session named after the current directory |
| `Prefix` `d` | Detach |
| `Prefix` `r` | Reload configuration |
| `Prefix` `?` | List all keys |

## Search and copy

| Keys | Action |
| --- | --- |
| `Prefix` `Shift + S` / `Prefix` `Shift + R` | Search forward / backward |
| `Prefix` `[` | Enter copy mode (vi keys) |
| `/` / `?`, then `n` / `N` | Search in copy mode |
| `Space` | Start selection |
| `v` | Toggle rectangle selection |
| `y` | Copy to clipboard and exit |
| `Shift + Y` | Copy and paste into the pane |
| `Prefix` `]` | Paste |
| `Prefix` `y` | Copy the current command line |
| `Prefix` `Shift + Y` | Copy the current directory (same key in herdr) |

## Plugins

| Keys | Action |
| --- | --- |
| `Prefix` `Shift + I` | Install plugins (run this once on a new machine) |
| `Prefix` `Shift + U` | Update plugins |
| `Prefix` `Alt + U` | Remove plugins that are no longer listed |
| `Prefix` `Ctrl + S` | Save the session (tmux-resurrect) |
| `Prefix` `Ctrl + R` | Restore the session (tmux-resurrect) |

Sessions are also saved every 15 minutes and restored on start (tmux-continuum).

> **Note:** `tmux.conf` binds `Prefix` `Ctrl + S` to send the prefix to a nested tmux, but tmux-resurrect takes the same key once plugins are installed.
