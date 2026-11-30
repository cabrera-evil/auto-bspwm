# bspwm Shortcuts

Keys are defined in [`../sxhkd/sxhkdrc`](../sxhkd/sxhkdrc); startup apps and window rules are in [`bspwmrc`](bspwmrc). <kbd>Super</kbd> is the <kbd>Windows</kbd> key.

## Launchers

| Keys | Action |
| --- | --- |
| `Super + Return` | Terminal (kitty) |
| `Super + D` | App launcher (rofi) |
| `Super + V` | Clipboard history (greenclip) |
| `Super + E` | Nautilus |
| `Super + Shift + E` | Ranger in kitty |
| `Super + Shift + G` | Google Chrome |
| `Super + Shift + S` | Spotify |
| `Super + Shift + B` | Bluetooth menu |
| `Super + Ctrl + N` | Network menu |
| `Super + Escape` | Reload sxhkd |

## Window manager

| Keys | Action |
| --- | --- |
| `Super + Alt + Q` | Quit bspwm |
| `Super + Alt + R` | Restart bspwm |
| `Super + W` | Close window |
| `Super + Shift + W` | Kill window |
| `Super + M` | Toggle tiled / monocle layout |
| `Super + Y` | Send the newest marked window to the newest preselection |
| `Super + G` | Swap with the biggest window |

## Window state and flags

| Keys | Action |
| --- | --- |
| `Super + T` | Tiled |
| `Super + Shift + T` | Pseudo-tiled |
| `Super + S` | Floating |
| `Super + F` | Fullscreen |
| `Super + Ctrl + M` | Mark |
| `Super + Ctrl + X` | Lock |
| `Super + Ctrl + Y` | Sticky |
| `Super + Ctrl + Z` | Private |

## Focus and swap

| Keys | Action |
| --- | --- |
| `Super + H/J/K/L` | Focus left / down / up / right |
| `Super + Shift + H/J/K/L` | Swap left / down / up / right |
| `Super + P` | Focus parent |
| `Super + B` | Focus brother |
| `Super + ,` / `Super + .` | Focus first / second child |
| `Super + C` / `Super + Shift + C` | Next / previous window on the workspace |
| `Super + [` / `Super + ]` | Previous / next workspace on the monitor |
| `Super + Grave` | Last window |
| `Super + Tab` | Last workspace |
| `Super + O` / `Super + I` | Older / newer window in focus history |
| `Super + 1-9, 0` | Go to workspace 1-10 |
| `Super + Shift + 1-9, 0` | Send window to workspace 1-10 |

## Preselection

| Keys | Action |
| --- | --- |
| `Super + Ctrl + H/J/K/L` | Preselect left / down / up / right |
| `Super + Ctrl + 1-9` | Preselect ratio 0.1-0.9 |
| `Super + Ctrl + Space` | Cancel preselection on the window |
| `Super + Ctrl + Shift + Space` | Cancel all preselections |

## Resize and move

| Keys | Action |
| --- | --- |
| `Super + Alt + H/J/K/L` | Expand left / down / up / right |
| `Super + Alt + Shift + H/J/K/L` | Contract from the right / top / bottom / left |
| `Super + Arrows` | Move a floating window |
| `Alt + left drag` | Move a window with the mouse |
| `Alt + middle drag` / `Alt + right drag` | Resize by side / corner |

## Monitors

| Keys | Action |
| --- | --- |
| `Super + Shift + M` | Focus next monitor |
| `Super + Shift + N` | Focus previous monitor |

## System, media and screenshots

| Keys | Action |
| --- | --- |
| `Ctrl + Super + Alt + P` | Power off |
| `Ctrl + Super + Alt + R` | Reboot |
| `Ctrl + Super + Alt + S` | Suspend |
| `Ctrl + Super + Alt + L` | Lock (i3lock-fancy) |
| `Play` / `Prev` / `Next` / `Stop` media keys | Control playback (`playerctl`) |
| Volume and mute keys | Adjust or mute output (`amixer`) |
| Mic mute key | Toggle microphone |
| Brightness keys | Adjust brightness (`brightnessctl`) |
| `Print` | Full screenshot to clipboard |
| `Ctrl + Print` | Select an area to the clipboard |

## Polybar clicks (`cuts` theme)

| Module | Action |
| --- | --- |
| Launcher | Left: app launcher. Right: color switcher |
| Color switch | Left: style switcher. Right: color switcher |
| Updates | Click: run updates in kitty |
| Power | Left: power menu |
| Network and VPN | Left: network menu |
| Bluetooth | Left: Bluetooth menu |
| Microphone | Left: toggle microphone |
| Notifications | Left: toggle notifications |
| Spotify | Left: play/pause. Right: next. Scroll: volume |
