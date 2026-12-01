#!/usr/bin/env bash
set -euo pipefail

# ===================================
# METADATA
# ===================================
readonly SCRIPT_NAME="$(basename "$0")"
readonly VERSION="1.0.0"

# ===================================
# COLORS
# ===================================
if [[ -t 1 ]] && [[ "${TERM:-}" != "dumb" ]]; then
  readonly RED=$'\033[0;31m'
  readonly GREEN=$'\033[0;32m'
  readonly YELLOW=$'\033[0;33m'
  readonly BLUE=$'\033[0;34m'
  readonly MAGENTA=$'\033[0;35m'
  readonly BOLD=$'\033[1m'
  readonly DIM=$'\033[2m'
  readonly NC=$'\033[0m'
else
  readonly RED='' GREEN='' YELLOW='' BLUE='' MAGENTA='' BOLD='' DIM='' NC=''
fi

# ===================================
# CONFIGURATION
# ===================================
DEBUG=false
QUIET=false
SKIP_BANNER=false
BASE_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
USER=$(whoami)
TIMEZONE="America/El_Salvador"
GREENCLIP_URL="https://github.com/erebe/greenclip/releases/latest/download/greenclip"
ROFI_BLUETOOTH_URL="https://raw.githubusercontent.com/nickclyde/rofi-bluetooth/master/rofi-bluetooth"
NETWORKMANAGER_DMENU_URL="https://raw.githubusercontent.com/firecat53/networkmanager-dmenu/main/networkmanager_dmenu"
CLI_PACKAGES=(
  atool             # archive extractor
  bat               # cat clone with syntax highlighting
  bluez             # bluetooth protocol stack
  bc                # precision calculator
  btop              # modern resource monitor
  brightnessctl     # control screen brightness
  build-essential   # c toolchain (builds herdr plugins)
  chafa             # image-to-ascii converter (fallback for previews)
  cmatrix           # matrix-style terminal animation
  curl              # download utility
  dos2unix          # convert text file line endings
  ffmpeg            # media processing and conversion
  fd-find           # fast and user-friendly find alternative
  highlight         # syntax highlighter (used in ranger previews)
  htop              # process viewer
  imagemagick       # image conversion and manipulation
  jq                # json processor
  lazygit           # terminal ui for git
  lsd               # modern ls with icons and colors
  mediainfo         # display media metadata
  fastfetch         # system information tool
  ncdu              # terminal disk usage analyzer
  poppler-utils     # pdf text and metadata tools
  python3           # python interpreter
  pipx              # python package installer for user-level packages
  playerctl         # media control from cli
  pamixer           # pulseaudio volume control
  ranger            # terminal file manager
  ripgrep           # fast recursive search (grep alternative)
  rsync             # file synchronization tool
  scrub             # secure file eraser
  screen            # terminal multiplexer (alternative to tmux)
  shellcheck        # shell script linter
  systemd-timesyncd # time synchronization service
  sqlite3           # sqlite cli and library (used by data-viewer.nvim)
  tmux              # terminal multiplexer
  trash-cli         # move files to trash
  tree              # recursive directory listing
  tty-clock         # terminal-based clock
  ueberzug          # image previews in terminal (for ranger)
  unzip             # unzip utility
  w3m               # terminal web browser (html preview fallback)
  yq                # yaml processor (jq-like syntax)
  zip               # archive utility
  zoxide            # smarter directory navigator
)
DESKTOP_PACKAGES=(
  arandr                  # gui for xrandr
  autorandr               # auto display profile loader
  bspwm                   # tiling window manager
  curl                    # download utility (used for Greenclip)
  dunst                   # lightweight notification daemon
  exo-utils               # open files and urls with default apps
  feh                     # image viewer and wallpaper setter
  flameshot               # screenshot tool
  firejail                # application sandboxing
  kitty                   # gpu-accelerated terminal
  i3lock-fancy            # stylish screen locker
  lxappearance            # gtk theme and icon manager
  numlockx                # enable num lock at startup
  numix-icon-theme-circle # numix circle icon variant
  mpd                     # music server
  network-manager         # network connection manager
  picom                   # compositor (transparency, shadows)
  python3-gi              # Python GObject bindings for NetworkManager
  gir1.2-nm-1.0           # NetworkManager GObject introspection bindings
  polybar                 # customizable status bar
  rofi                    # launcher and clipboard-history UI
  sxhkd                   # simple hotkey daemon
  xclip                   # X11 clipboard support for Greenclip
  xss-lock                # auto screen lock based on inactivity
)

# "name url"
OHMYZSH_PLUGINS=(
  # UX Enhancements
  "zsh-autosuggestions https://github.com/zsh-users/zsh-autosuggestions"
  "zsh-syntax-highlighting https://github.com/zsh-users/zsh-syntax-highlighting"
  "zsh-history-substring-search https://github.com/zsh-users/zsh-history-substring-search"
  "you-should-use https://github.com/MichaelAquilina/zsh-you-should-use"
  "zsh-navigation-tools https://github.com/psprint/zsh-navigation-tools"
  "zsh-autopair https://github.com/hlissner/zsh-autopair"
  "zsh-ascii-art https://github.com/cabrera-evil/zsh-ascii-art"
  "fzf-tab https://github.com/Aloxaf/fzf-tab"
  # Git
  "git-open https://github.com/paulirish/git-open"
)
# GitHub "owner/repo"
RANGER_PLUGINS=(
  "maximtrp/ranger-archives"
  "alexanderjeurissen/ranger_devicons"
  "MuXiu1997/ranger-fzf-filter"
  "laggardkernel/ranger-fzf-marks"
  "jchook/ranger-zoxide"
)
# "id repo ref": pinned so every machine gets the same plugins
HERDR_PLUGINS=(
  "persiyanov.reviewr persiyanov/herdr-reviewr v0.52.2"                                      # agent diff review
  "herdr.auto-title kryptamine/herdr-auto-title v0.26.0"                                     # tab and pane names
  "ntindle.herdr-resurrect ntindle/herdr-resurrect dab5bed632ccb28b480ae1bd601b4f60a41f66f1" # session restore
  "herdr-navigator thanhdat77/herdr-navigator v0.3.6"                                        # fuzzy jump
  "cloudmanic.herdr-plus cloudmanic/herdr-plus v0.1.24"                                      # project templates
  "annotate plannotator/herdr-annotate 12bbd87fabfcf8bd68f2db93ba332117782812f6"             # annotations
  "drovr AVGVSTVS96/herdr-drovr 03f38edba501f63d3f7044fc99cf3ae55438401e"                    # move panes and tabs
  "copy-search qq88976321/herdr-copy-search v0.2.0"                                          # pane search
)
HERDR_AGENTS=(claude codex opencode pi)
NVM_VERSION="v0.40.3"
RUST_MIN_VERSION="1.88.0"
NODE_MIN_MAJOR=23

# ===================================
# LOGGING
# ===================================
log() { [[ "$QUIET" != true ]] && printf "${BLUE}▶${NC} %s\n" "$*" || true; }
warn() { printf "${YELLOW}⚠${NC} %s\n" "$*" >&2; }
error() { printf "${RED}✗${NC} %s\n" "$*" >&2; }
success() { [[ "$QUIET" != true ]] && printf "${GREEN}✓${NC} %s\n" "$*" || true; }
debug() { [[ "$DEBUG" == true ]] && printf "${MAGENTA}⚈${NC} DEBUG: %s\n" "$*" >&2 || true; }
abort() {
  error "$*"
  exit 1
}

# ===================================
# UTILITIES
# ===================================
require_cmd() {
  command -v "$1" >/dev/null 2>&1 || abort "'$1' is not installed or not in PATH."
}

function install_ohmyzsh() {
  local ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
  [[ -d "$HOME/.oh-my-zsh" ]] || {
    log "Installing Oh My Zsh..."
    local installer
    installer=$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh) ||
      abort "Failed to download the Oh My Zsh installer."
    sh -c "$installer" "" --unattended --keep-zshrc
  }
  local entry name url
  for entry in "${OHMYZSH_PLUGINS[@]}"; do
    read -r name url <<<"$entry"
    [[ -d "$ZSH_CUSTOM/plugins/$name" ]] || git clone "$url" "$ZSH_CUSTOM/plugins/$name"
  done
  [[ -d "$ZSH_CUSTOM/themes/powerlevel10k" ]] || git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$ZSH_CUSTOM/themes/powerlevel10k"
  # Copy Oh My Zsh setup to root
  if [[ $EUID -ne 0 ]]; then
    sudo rsync -a --chown=root:root "$HOME/.oh-my-zsh" /root/
  fi
  success "Oh My Zsh plugins installed successfully."
}

function install_starship() {
  if command -v starship &>/dev/null; then
    log "Starship already installed"
    return
  fi
  log "Installing Starship..."
  curl -sS https://starship.rs/install.sh | sh -s -- --yes
  success "Starship installed successfully."
}

function install_greenclip() {
  if [[ -x /usr/local/bin/greenclip ]]; then
    log "Greenclip already installed"
    return
  fi
  local tmp_file
  tmp_file=$(mktemp)

  log "Installing the latest Greenclip release..."
  if ! curl -fL "$GREENCLIP_URL" -o "$tmp_file"; then
    rm -f "$tmp_file"
    return 1
  fi
  if ! sudo install -m 0755 "$tmp_file" /usr/local/bin/greenclip; then
    rm -f "$tmp_file"
    return 1
  fi
  rm -f "$tmp_file"
  /usr/local/bin/greenclip --help >/dev/null
  success "Latest Greenclip release installed successfully."
}

function install_rofi_bluetooth() {
  if [[ -x /usr/local/bin/rofi-bluetooth ]]; then
    log "rofi-bluetooth already installed"
    return
  fi
  local tmp_file
  tmp_file=$(mktemp)

  log "Installing the latest rofi-bluetooth version..."
  if ! curl -fL "$ROFI_BLUETOOTH_URL" -o "$tmp_file"; then
    rm -f "$tmp_file"
    return 1
  fi
  if ! bash -n "$tmp_file"; then
    rm -f "$tmp_file"
    return 1
  fi
  if ! sudo install -m 0755 "$tmp_file" /usr/local/bin/rofi-bluetooth; then
    rm -f "$tmp_file"
    return 1
  fi
  rm -f "$tmp_file"
  success "Latest rofi-bluetooth version installed successfully."
}

function install_networkmanager_dmenu() {
  if [[ -x /usr/local/bin/networkmanager_dmenu ]]; then
    log "networkmanager-dmenu already installed"
    return
  fi
  local tmp_file
  tmp_file=$(mktemp)

  log "Installing the latest networkmanager-dmenu version..."
  if ! curl -fL "$NETWORKMANAGER_DMENU_URL" -o "$tmp_file"; then
    rm -f "$tmp_file"
    return 1
  fi
  if ! python3 -m py_compile "$tmp_file"; then
    rm -f "$tmp_file"
    return 1
  fi
  if ! sudo install -m 0755 "$tmp_file" /usr/local/bin/networkmanager_dmenu; then
    rm -f "$tmp_file"
    return 1
  fi
  rm -f "$tmp_file"
  success "Latest networkmanager-dmenu version installed successfully."
}

function install_tpm() {
  [[ -d "$HOME/.tmux/plugins/tpm" ]] || {
    log "Installing Tmux Plugin Manager..."
    git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
    success "Tmux Plugin Manager installed."
  }
}

function install_herdr() {
  if command -v herdr &>/dev/null; then
    log "Herdr already installed"
    return
  fi
  log "Installing Herdr..."
  curl -fsSL https://herdr.dev/install.sh | sh
  success "Herdr installed successfully."
}

# rustc --version alone passes on a half-installed toolchain (missing cargo or
# rust-std), so prove that cargo runs and that rustc can link a binary against std.
function rust_toolchain_works() {
  local tmp_dir status=0
  tmp_dir=$(mktemp -d) || return 1
  printf 'fn main() {}\n' >"$tmp_dir/main.rs"
  cargo --version &>/dev/null &&
    rustc --edition 2021 -o "$tmp_dir/main" "$tmp_dir/main.rs" &>/dev/null || status=1
  rm -rf "$tmp_dir"
  return "$status"
}

function install_rust() {
  export PATH="$HOME/.cargo/bin:$PATH"
  local version=""
  version=$(rustc --version 2>/dev/null | awk '{print $2}') || true
  if [[ -n "$version" ]] && printf '%s\n%s\n' "$RUST_MIN_VERSION" "$version" | sort -CV; then
    if rust_toolchain_works; then
      log "Rust $version already installed"
      return
    fi
    warn "Rust $version is installed but broken (missing cargo or std); reinstalling."
  fi
  log "Installing Rust with rustup..."
  if command -v rustup &>/dev/null; then
    # A partial toolchain can't be repaired by "rustup update", which trusts its
    # component manifest; reinstall it from scratch instead.
    if [[ -n "$version" ]] && ! rust_toolchain_works; then
      rustup toolchain uninstall stable
    fi
    rustup toolchain install stable --profile minimal
    rustup default stable
  else
    # --no-modify-path: shell profiles are symlinks into this repo
    curl --proto '=https' --tlsv1.2 -fsSL https://sh.rustup.rs |
      RUSTUP_INIT_SKIP_PATH_CHECK=yes sh -s -- -y --profile minimal --no-modify-path
  fi
  success "Rust installed successfully."
}

# nvm runs in its own shell: it clashes with this script's readonly VERSION and strict mode
function run_nvm() {
  bash -c '. "$NVM_DIR/nvm.sh" --no-use && nvm "$@"' nvm "$@"
}

function node_is_recent() {
  local major
  major=$("${1:-node}" -p 'process.versions.node.split(".")[0]' 2>/dev/null) || return 1
  ((major >= NODE_MIN_MAJOR))
}

function install_node() {
  export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
  if node_is_recent; then
    log "Node.js already installed"
    return
  fi
  # An nvm install may exist without being loaded in this shell
  local node_path=""
  if [[ -s "$NVM_DIR/nvm.sh" ]]; then
    node_path=$(run_nvm which node 2>/dev/null) || node_path=""
  fi
  if [[ -n "$node_path" ]] && node_is_recent "$node_path"; then
    log "Node.js already installed with nvm"
  else
    log "Installing Node.js with nvm..."
    # PROFILE=/dev/null: shell profiles are symlinks into this repo
    [[ -s "$NVM_DIR/nvm.sh" ]] ||
      curl -fsSL "https://raw.githubusercontent.com/nvm-sh/nvm/${NVM_VERSION}/install.sh" | PROFILE=/dev/null bash
    run_nvm install node || abort "Failed to install Node.js."
    node_path=$(run_nvm which node) || abort "Failed to locate Node.js."
    success "Node.js installed successfully."
  fi
  export PATH="${node_path%/*}:$PATH"
  # Warn only: changing the nvm default is the user's choice
  if ! { node_path=$(run_nvm which default 2>/dev/null) && node_is_recent "$node_path"; }; then
    warn "New shells may not get Node.js ${NODE_MIN_MAJOR}+. To fix it, run: nvm alias default node"
  fi
}

function install_herdr_plugins() {
  local entry id repo ref installed failed=()
  for entry in "${HERDR_PLUGINS[@]}"; do
    read -r id repo ref <<<"$entry"
    installed=$(herdr plugin list --plugin "$id" --json 2>/dev/null) || installed=""
    if [[ "$installed" == *"\"$id\""* ]]; then
      log "Herdr plugin $id already installed"
      continue
    fi
    log "Installing Herdr plugin $id ($ref)..."
    # herdr-plus downloads its latest release unless VERSION is set; env avoids our readonly VERSION
    local build_env=()
    [[ "$id" == cloudmanic.herdr-plus ]] && build_env=("VERSION=$ref")
    env "${build_env[@]}" herdr plugin install "$repo" --ref "$ref" --yes </dev/null || failed+=("$id")
  done
  ((${#failed[@]} == 0)) || abort "Failed to install Herdr plugins: ${failed[*]}"
  success "Herdr plugins installed successfully."
}

function setup_herdr_config() {
  local source_dir="$BASE_DIR/config/herdr" target="$HOME/.config/herdr"
  if [[ ! -e "$target" && ! -L "$target" ]]; then
    mkdir -p "$HOME/.config"
    ln -s "$source_dir" "$target"
  fi
  [[ "$target" -ef "$source_dir" ]] ||
    abort "$target is not linked to $source_dir. Move it aside and run '$SCRIPT_NAME herdr' again."
  # Restore sessions on startup, like tmux-continuum. An existing file is kept.
  local resurrect_dir="$target/plugins/config/ntindle.herdr-resurrect"
  mkdir -p "$resurrect_dir"
  [[ -f "$resurrect_dir/settings.json" ]] || printf '{ "autoRestore": true }\n' >"$resurrect_dir/settings.json"
}

function setup_herdr_integrations() {
  local agent
  for agent in "${HERDR_AGENTS[@]}"; do
    command -v "$agent" &>/dev/null || continue
    herdr integration install "$agent" || warn "Failed to install the Herdr integration for $agent."
  done
}

install_zscroll() {
  if command -v zscroll &>/dev/null; then
    log "Zscroll already installed"
    return
  fi
  local tmp_dir
  tmp_dir=$(mktemp -d)
  git clone https://github.com/noctuid/zscroll "$tmp_dir/zscroll"
  cd "$tmp_dir/zscroll"
  sudo python3 setup.py install
}

function install_ranger_plugins() {
  local dir="$BASE_DIR/config/ranger/plugins"

  mkdir -p "$dir" || return 1

  local plugin
  for plugin in "${RANGER_PLUGINS[@]}"; do
    [[ -d "$dir/${plugin##*/}" ]] && continue
    git -C "$dir" clone --depth 1 "https://github.com/$plugin.git" || return 1
  done

  success "Ranger plugins installed."
}

install_fzf() {
  if command -v fzf &>/dev/null || [[ -x "$HOME/.fzf/bin/fzf" ]]; then
    log "fzf already installed"
    return
  fi
  log "Installing fzf..."
  [[ -d "$HOME/.fzf" ]] || git clone --depth 1 https://github.com/junegunn/fzf.git "$HOME/.fzf"
  # --no-update-rc: shell profiles are symlinks into this repo
  "$HOME/.fzf/install" --all --no-update-rc
}

function setup_wallpapers() {
  local wallpapers_dir="$HOME/Pictures/Wallpapers"
  log "Setting up wallpapers..."
  mkdir -p "$wallpapers_dir"
  cp -rv "$BASE_DIR/wallpapers/"* "$wallpapers_dir"
  wal -nqi "$wallpapers_dir/archkali.png" || warn "Failed to set wallpaper with pywal."
  success "Wallpapers set up successfully."
}

function setup_xorg() {
  local xorg_dir="/etc/X11/xorg.conf.d"
  log "Applying Xorg configuration..."
  sudo mkdir -p "$xorg_dir"
  sudo cp -rv "$BASE_DIR/xorg/"* "$xorg_dir"
}

function setup_sysctl() {
  local sysctl_dir="/etc/sysctl.d"
  log "Applying sysctl configuration..."
  sudo mkdir -p "$sysctl_dir"
  sudo cp -rv "$BASE_DIR/sysctl/"* "$sysctl_dir"
  sudo sysctl --system
}

function install_desktop_packages() {
  log "Installing Desktop packages..."
  sudo apt update -y && sudo apt install -y "${CLI_PACKAGES[@]}" "${DESKTOP_PACKAGES[@]}"
  sudo pipx install pywal --break-system-packages
  install_greenclip
  install_rofi_bluetooth
  install_networkmanager_dmenu
  setup_xorg
  setup_sysctl
  setup_wallpapers
  success "Desktop packages installed successfully."
}

function prompt_install_zscroll() {
  if [[ "$QUIET" != true ]]; then
    read -rp "${BLUE}Install zscroll? (y/N):${NC} " reply
    if [[ "$reply" =~ ^[Yy]$ ]]; then
      install_zscroll
    fi
  fi
}

function prompt_reboot() {
  read -rp "${BLUE}Do you want to reboot now? (y/N):${NC} " reply
  if [[ "$reply" =~ ^[Yy]$ ]]; then
    success "Rebooting..."
    sudo reboot
  else
    success "Please reboot to apply changes."
  fi
}

function banner() {
  printf '%s' "$MAGENTA"
  cat <<'EOF'
 █████╗ ██╗   ██╗████████╗ ██████╗
██╔══██╗██║   ██║╚══██╔══╝██╔═══██╗
███████║██║   ██║   ██║   ██║   ██║
██╔══██║██║   ██║   ██║   ██║   ██║
██║  ██║╚██████╔╝   ██║   ╚██████╔╝
╚═╝  ╚═╝ ╚═════╝    ╚═╝    ╚═════╝
██████╗ ███████╗██████╗ ██╗    ██╗███╗   ███╗
██╔══██╗██╔════╝██╔══██╗██║    ██║████╗ ████║
██████╔╝███████╗██████╔╝██║ █╗ ██║██╔████╔██║
██╔══██╗╚════██║██╔═══╝ ██║███╗██║██║╚██╔╝██║
██████╔╝███████║██║     ╚███╔███╔╝██║ ╚═╝ ██║
╚═════╝ ╚══════╝╚═╝      ╚══╝╚══╝ ╚═╝     ╚═╝
EOF
  printf '%28s%s(%sBy %s@cabrera-evil%s)%s\n' '' "$YELLOW" "$NC$DIM" "$NC$MAGENTA" "$YELLOW" "$NC"
}

# ===================================
# COMMANDS
# ===================================
function cmd_help() {
  banner
  cat <<EOF
${BOLD}${SCRIPT_NAME}${NC} - A script to bootstrap and configure your environment.

${BOLD}USAGE:${NC}
  $SCRIPT_NAME [OPTIONS] COMMAND

${BOLD}COMMANDS:${NC}
  ${GREEN}cli${NC}            Install terminal tools (zsh, starship, tmux, CLI packages)
  ${GREEN}desktop${NC}        Install complete desktop environment (cli, packages, fonts, dotfiles, timezone)
  ${GREEN}dotfiles${NC}       Apply dotfiles and symlinks (user + root)
  ${GREEN}fonts${NC}          Install custom fonts
  ${GREEN}herdr${NC}          Install Herdr, its plugins and agent integrations
  ${GREEN}tz${NC}             Set timezone to \$TIMEZONE
  ${GREEN}shell${NC}          Set default shell to 'zsh'
  ${GREEN}terminal${NC}       Set default terminal emulator to 'kitty'
  ${GREEN}agents${NC}         Install AI agent configs (Claude Code, Codex)
  ${GREEN}help${NC}           Show this help message
  ${GREEN}version${NC}        Show script version

${BOLD}SINGLE STEPS:${NC}
  ${GREEN}ohmyzsh${NC}        Install Oh My Zsh, its plugins and powerlevel10k
  ${GREEN}starship${NC}       Install the Starship prompt
  ${GREEN}tmux${NC}           Install the Tmux Plugin Manager
  ${GREEN}ranger${NC}         Install ranger plugins
  ${GREEN}fzf${NC}            Install fzf
  ${GREEN}rust${NC}           Install Rust (rustup) if missing or too old
  ${GREEN}node${NC}           Install Node.js (nvm) if missing or too old
  ${GREEN}packages${NC}       Install desktop packages, system tools, Xorg, sysctl and wallpapers
  ${GREEN}greenclip${NC}      Install Greenclip
  ${GREEN}rofi-bluetooth${NC} Install rofi-bluetooth
  ${GREEN}nm-dmenu${NC}       Install networkmanager-dmenu
  ${GREEN}zscroll${NC}        Install zscroll
  ${GREEN}xorg${NC}           Apply the Xorg configuration
  ${GREEN}sysctl${NC}         Apply the sysctl configuration
  ${GREEN}wallpapers${NC}     Copy and set wallpapers

${BOLD}OPTIONS:${NC}
  ${YELLOW}-q, --quiet${NC}                  Minimize output
  ${YELLOW}-d, --debug${NC}                  Enable debug output
  ${YELLOW}-h, --help${NC}                   Show help
  ${YELLOW}-v, --version${NC}                Show version

${BOLD}EXAMPLES:${NC}
  # Run full environment setup
  $SCRIPT_NAME desktop
EOF
}

function cmd_cli() {
  [[ "$SKIP_BANNER" != true ]] && banner
  log "Installing CLI packages..."
  sudo apt update -y && sudo apt install -y "${CLI_PACKAGES[@]}"
  install_ohmyzsh
  install_starship
  install_tpm
  install_ranger_plugins
  install_fzf
  success "CLI tools installed successfully."
}

function cmd_herdr() {
  [[ "$SKIP_BANNER" != true ]] && banner
  [[ "$USER" == "root" ]] && abort "Do not run this as root!"
  export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$HOME/.fzf/bin:$PATH"
  require_cmd git
  require_cmd curl
  require_cmd jq
  require_cmd cc
  install_fzf
  install_rust
  install_node
  install_herdr
  setup_herdr_config
  install_herdr_plugins
  setup_herdr_integrations
  # Apply to a running server; both fail harmlessly when none is running
  herdr server reload-config &>/dev/null || debug "No Herdr server to reload."
  herdr plugin action invoke herdr.auto-title.restart &>/dev/null || debug "auto-title starts with the next server."
  success "Herdr configured successfully."
}

function cmd_desktop() {
  # Root user check
  [[ "$USER" == "root" ]] && {
    banner
    abort "Do not run this as root!"
  }

  # Display banner and check prerequisites
  banner
  require_cmd git
  require_cmd curl

  # Skip banner for sub-commands
  SKIP_BANNER=true

  # Install CLI tools first
  cmd_cli

  # Install desktop packages
  install_desktop_packages

  # Interactive zscroll prompt
  prompt_install_zscroll

  # Apply dotfiles, fonts, and timezone
  cmd_dotfiles
  cmd_fonts
  cmd_tz

  # Herdr needs the linked config, so it runs after dotfiles
  cmd_herdr

  success "Environment configured successfully."

  # Reboot prompt
  prompt_reboot
}

function cmd_dotfiles() {
  [[ "$SKIP_BANNER" != true ]] && banner
  local config_dir="$HOME/.config"
  log "Applying dotfiles to user and root..."
  # Backup old .zshrc if it exists
  if [[ -f "$HOME/.zshrc" && ! -L "$HOME/.zshrc" ]]; then
    local backup="$HOME/.zshrc.backup"
    mv "$HOME/.zshrc" "$backup"
    success "Backed up existing .zshrc to $backup"
  fi
  # Create symlinks for non-root user
  mkdir -p "$config_dir"
  ln -sfv "$BASE_DIR/.zshrc" "$HOME/.zshrc"
  ln -sfv "$BASE_DIR/.p10k.zsh" "$HOME/.p10k.zsh"
  ln -sfv "$BASE_DIR/.bashrc" "$HOME/.bashrc"
  ln -sfv "$BASE_DIR/config/"* "$config_dir/"
  # Symlink dotfiles to root (forces override and keeps synced)
  sudo mkdir -p /root/.config
  sudo ln -sfv "$BASE_DIR/.zshrc" /root/.zshrc
  sudo ln -sfv "$BASE_DIR/.p10k.zsh" /root/.p10k.zsh
  sudo ln -sfv "$BASE_DIR/.bashrc" /root/.bashrc
  sudo ln -sfv "$BASE_DIR/config/"* /root/.config/
  success "Dotfiles applied successfully."
}

cmd_fonts() {
  [[ "$SKIP_BANNER" != true ]] && banner
  local font_dir="$HOME/.local/share/fonts"
  log "Installing fonts..."
  mkdir -p "$font_dir"
  ln -sfn "$BASE_DIR/fonts" "$font_dir/custom-fonts"
  fc-cache -fv "$font_dir"
  success "Fonts installed successfully (symlink created)."
}

function cmd_tz() {
  [[ "$SKIP_BANNER" != true ]] && banner
  log "Setting timezone to ${TIMEZONE}..."
  sudo timedatectl set-timezone "$TIMEZONE"
  success "Timezone set to ${TIMEZONE}."
  log "Configuring RTC to UTC..."
  sudo timedatectl set-local-rtc 0
  success "RTC set to UTC."
  log "Enabling NTP synchronization..."
  sudo timedatectl set-ntp true || {
    warn "NTP not available, trying to start systemd-timesyncd..."
    if command -v systemctl &>/dev/null; then
      sudo systemctl enable --now systemd-timesyncd || warn "systemd-timesyncd not installed."
    fi
  }
  success "NTP synchronization enabled."
  timedatectl
}

function cmd_default_shell() {
  [[ "$SKIP_BANNER" != true ]] && banner
  if [[ "$SHELL" != /usr/bin/zsh ]]; then
    log "Changing default shell to zsh..."
    chsh -s "$(which zsh)"
    sudo chsh -s "$(which zsh)" root
    success "Default shell changed to zsh."
  else
    log "Default shell is already zsh."
  fi
}

function cmd_default_terminal_emulator() {
  [[ "$SKIP_BANNER" != true ]] && banner
  kitty_path="$(command -v kitty)"
  local priority=100

  if [[ -z "$kitty_path" ]]; then
    warn "Kitty is not installed. Skipping terminal emulator setup."
    return
  fi
  if command -v x-terminal-emulator &>/dev/null; then
    if update-alternatives --query x-terminal-emulator 2>/dev/null | grep -q "$kitty_path"; then
      log "Removing existing kitty alternative..."
      sudo update-alternatives --remove x-terminal-emulator "$kitty_path"
    fi
    log "Installing kitty as x-terminal-emulator with priority $priority..."
    sudo update-alternatives --install /usr/bin/x-terminal-emulator x-terminal-emulator "$kitty_path" "$priority"
    log "Setting kitty as default terminal emulator..."
    sudo update-alternatives --set x-terminal-emulator "$kitty_path"
    success "Kitty set as default terminal emulator."
  else
    warn "x-terminal-emulator is not available on this system."
  fi
}

cmd_version() {
  banner
  printf "%s %s\n" "$SCRIPT_NAME" "$VERSION"
}

# ===================================
# ARGUMENT PARSING
# ===================================
parse_arguments() {
  while [[ $# -gt 0 ]]; do
    case "$1" in
    -q | --quiet)
      QUIET=true
      shift
      ;;
    -d | --debug)
      DEBUG=true
      shift
      ;;
    -h | --help)
      cmd_help
      exit 0
      ;;
    -v | --version)
      cmd_version
      exit 0
      ;;
    -*)
      abort "Unknown option: $1"
      ;;
    *)
      shift
      ;;
    esac
  done
}

# ===================================
# MAIN LOGIC
# ===================================
main() {
  local command="${1:-help}"
  parse_arguments "$@"

  case "$command" in
  cli) cmd_cli ;;
  desktop) cmd_desktop ;;
  dotfiles) cmd_dotfiles ;;
  fonts) cmd_fonts ;;
  herdr) cmd_herdr ;;
  ohmyzsh) install_ohmyzsh ;;
  starship) install_starship ;;
  tmux) install_tpm ;;
  ranger) install_ranger_plugins ;;
  fzf) install_fzf ;;
  rust) install_rust ;;
  node) install_node ;;
  packages) install_desktop_packages ;;
  greenclip) install_greenclip ;;
  rofi-bluetooth) install_rofi_bluetooth ;;
  nm-dmenu) install_networkmanager_dmenu ;;
  zscroll) install_zscroll ;;
  xorg) setup_xorg ;;
  sysctl) setup_sysctl ;;
  wallpapers) setup_wallpapers ;;
  tz) cmd_tz ;;
  shell) cmd_default_shell ;;
  terminal) cmd_default_terminal_emulator ;;
  help | "")
    cmd_help
    ;;
  version)
    cmd_version
    ;;
  *)
    abort "Unknown command: '$command'. Use '$SCRIPT_NAME help'."
    ;;
  esac
}

main "$@"
