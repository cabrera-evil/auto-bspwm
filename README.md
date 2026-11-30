<!--

********************************************************************************

WARNING:

    DO NOT EDIT "auto-bspwm/README.md"

    IT IS PARTIALLY AUTO-GENERATED

    (based on init.sh, keybindings, and system configuration)

********************************************************************************

-->

# Quick reference

- **Maintained by**:  
  [Douglas Cabrera](https://cabrera-dev.com)

- **Where to get help**:  
  [GitHub Issues](https://github.com/cabrera-evil/auto-bspwm/issues)

# What is auto-bspwm?

**auto-bspwm** is a Bash-based automation script that provisions a customized, keyboard-centric, and professional desktop environment for Kali Linux using the [bspwm](https://github.com/baskerville/bspwm) window manager. It includes curated defaults for hacking, productivity, and aesthetics with minimal post-install configuration.

# Installation

1. **Update the system**

```bash
sudo apt update
sudo apt upgrade -y
```

2. **Clone the repository**

```bash
git clone https://github.com/cabrera-evil/auto-bspwm.git
cd auto-bspwm
```

3. **Make the script executable**

```bash
chmod +x init.sh
```

4. **Run the setup**

```bash
./init.sh
```

   `./init.sh` alone lists every command. Use `./init.sh desktop` for the full setup, or run one step, for example `./init.sh herdr`, `./init.sh tmux` or `./init.sh ranger`.

5. **Reboot and select `bspwm`**

After rebooting, select the `bspwm` session from your login manager.

# Environment overview

![overview1](/assets/overview1.png)
![overview2](/assets/overview2.png)
![overview3](/assets/overview3.png)

# Keyboard shortcuts

Each tool documents its shortcuts next to its configuration.

| Tool | Prefix or modifier | Shortcuts |
| --- | --- | --- |
| bspwm, sxhkd and polybar | <kbd>Super</kbd> | [config/bspwm](config/bspwm/README.md) |
| tmux | <kbd>Ctrl</kbd> + <kbd>S</kbd> | [config/tmux](config/tmux/README.md) |
| Herdr | <kbd>Ctrl</kbd> + <kbd>A</kbd> | [config/herdr](config/herdr/README.md) |
| kitty | <kbd>Ctrl</kbd> + <kbd>Shift</kbd> | [config/kitty](config/kitty/README.md) |
| Neovim | <kbd>Space</kbd> | [config/nvim](config/nvim/README.md) |
| ranger | none | [config/ranger](config/ranger/README.md) |

Shell aliases are defined in [`.zshrc`](.zshrc).

# Software stack

Includes the following tools and components:

- **WM**: bspwm
- **Hotkey Daemon**: sxhkd
- **Bar**: polybar + polybar-themes
- **Terminal**: kitty, qterminal
- **Launcher**: rofi
- **Compositor**: picom
- **File Manager**: thunar
- **Wallpaper**: feh
- **Shell**: zsh + powerlevel10k + oh-my-zsh
- **Color Scheme**: pywal
- **Browsers**: firefox, google-chrome
- **Screenshot**: flameshot
- **Fonts**: iosevka, hack

# License

This project is released under the [MIT License](LICENSE).
