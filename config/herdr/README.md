# Herdr Shortcuts

Defined in [`config.toml`](config.toml). The prefix is `Ctrl + A`. Run `./init.sh herdr` to install Herdr, the plugins pinned in `HERDR_PLUGINS` and the agent integrations. Press `Prefix` `?` to see every active binding, and `Prefix` `r` to reload the configuration.

## Panes

| Keys | Action |
| --- | --- |
| `Prefix` `\|` / `Prefix` `-` | Split side by side / stacked |
| `Prefix` `h/j/k/l` | Focus left / down / up / right |
| `Alt + H/J/K/L` (no prefix) | Resize left / down / up / right |
| `Prefix` `Shift + H/J/K/L` | Swap left / down / up / right |
| `Prefix` `Tab` / `Prefix` `Shift + Tab` | Next / previous pane |
| `Prefix` `;` | Last pane |
| `Prefix` `z` | Zoom pane |
| `Prefix` `x` | Close pane |
| `Prefix` `m` | Move pane (drovr) |
| `Prefix` `Shift + P` | Copy pane ID to the clipboard |
| `Prefix` `Shift + Y` | Copy the pane's current directory to the clipboard (same key as tmux) |

## Tabs, workspaces and agents

| Keys | Action |
| --- | --- |
| `Prefix` `c` | New tab |
| `Prefix` `n` / `Prefix` `p` | Next / previous tab |
| `Prefix` `1-9` | Go to tab |
| `Prefix` `Shift + T` | Rename tab |
| `Prefix` `Shift + X` | Close tab |
| `Prefix` `Shift + M` | Move tab (drovr) |
| `Prefix` `Shift + N` | New workspace |
| `Prefix` `(` / `Prefix` `)` | Previous / next workspace |
| `Prefix` `w` | Workspace picker |
| `Prefix` `Shift + W` | Rename workspace |
| `Prefix` `Shift + D` | Close workspace |
| `Prefix` `Shift + G` / `Prefix` `Alt + W` | New / open worktree |
| `Prefix` `Alt + H` / `Prefix` `Alt + L` | Previous / next agent |
| `Prefix` `Ctrl + 1-9` | Focus agent |
| `Prefix` `g` | Go to any agent or pane |
| `Prefix` `o` | Open the notification target |
| `Prefix` `b` | Toggle sidebar |
| `Prefix` `s` | Settings |
| `Prefix` `q` | Detach |

## Search and copy

| Keys | Action |
| --- | --- |
| `Prefix` `Shift + S` / `Prefix` `Shift + R` | Regex search forward / backward (copy-search) |
| `Prefix` `u` | Pick text from the pane (copy-search) |
| `Prefix` `[` | Copy mode |
| `Prefix` `e` | Edit scrollback |

Inside search and copy mode: `n` / `N` jump between matches, `v` selects, `y` copies, `Esc` or `q` leaves. copy-search reads roughly the last 1000 lines; use native copy mode (`Prefix` `[`) for older output.

## Plugins and popups

| Keys | Action |
| --- | --- |
| `Prefix` `t` | Jump to anything (herdr-navigator) |
| `Prefix` `f` / `Prefix` `Shift + F` | Projects / quick actions (herdr-plus) |
| `Prefix` `d` | Toggle diff review (reviewr) |
| `Prefix` `a` | Annotate the selection (herdr-annotate) |
| `Prefix` `Ctrl + S` / `Prefix` `Ctrl + R` | Save / restore session (herdr-resurrect) |
| `Prefix` `Alt + G` | lazygit popup |
| `Prefix` `Alt + B` | btop popup |
