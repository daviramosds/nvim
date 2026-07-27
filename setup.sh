#!/usr/bin/env bash
# setup.sh — install Neovim + this LazyVim config (JetBrainsMono Nerd Font, icons) on Ubuntu.
# Idempotent: safe to re-run. Two ways to use it —
#   1. From a clone:      ./setup.sh
#   2. Fresh machine:     bash <(curl -fsSL https://raw.githubusercontent.com/daviramosds/nvim/main/setup.sh)
set -euo pipefail

REPO="https://github.com/daviramosds/nvim.git"
UPSTREAM="https://github.com/davirdsousa/nvim.git"   # LazyVim-derived upstream (git merge upstream/main)
TARGET="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
FONT_DIR="$HOME/.local/share/fonts"
NF_VER="v3.3.0"   # Nerd Fonts release used for JetBrainsMono

log()  { printf '\033[1;32m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m!! \033[0m%s\n' "$*"; }
have() { command -v "$1" >/dev/null 2>&1; }

# 1. base tools -------------------------------------------------------------
if ! have git || ! have curl || ! have unzip || ! have fc-cache; then
  log "installing base tools (git curl unzip fontconfig)"
  sudo apt-get update -qq
  sudo apt-get install -y git curl unzip fontconfig
fi

# 2. neovim (LazyVim needs a recent build) ----------------------------------
if have nvim; then
  log "Neovim already installed ($(nvim --version | head -1))"
elif have brew; then
  log "installing Neovim via Homebrew"
  brew install neovim
elif have snap; then
  log "installing Neovim via snap (classic)"
  sudo snap install nvim --classic
else
  log "installing Neovim via the unstable PPA"
  sudo add-apt-repository -y ppa:neovim-ppa/unstable
  sudo apt-get update -qq
  sudo apt-get install -y neovim
fi
# Build tools LazyVim/treesitter want at runtime.
have cc || have gcc || { log "installing build-essential (treesitter compiler)"; sudo apt-get install -y build-essential; }
have rg || { log "installing ripgrep (telescope grep)"; sudo apt-get install -y ripgrep; }

# 3. config into ~/.config/nvim ---------------------------------------------
if [ -d "$TARGET/.git" ]; then
  log "updating existing config at $TARGET"
  git -C "$TARGET" pull --ff-only || warn "pull skipped — local changes present, resolve manually"
elif [ -e "$TARGET" ]; then
  warn "$TARGET exists but is not a git repo — backing it up"
  mv "$TARGET" "$TARGET.bak.$(date +%s)"
  git clone "$REPO" "$TARGET"
else
  log "cloning config into $TARGET"
  git clone "$REPO" "$TARGET"
fi
# keep the upstream remote so `git fetch upstream && git merge upstream/main` works
git -C "$TARGET" remote get-url upstream >/dev/null 2>&1 || git -C "$TARGET" remote add upstream "$UPSTREAM"

# 4. fonts ------------------------------------------------------------------
if fc-list | grep -qi "JetBrainsMono Nerd Font"; then
  log "JetBrainsMono Nerd Font already present"
else
  log "installing JetBrainsMono Nerd Font ($NF_VER)"
  tmp="$(mktemp -d)"
  curl -fsSL -o "$tmp/JBM.zip" \
    "https://github.com/ryanoasis/nerd-fonts/releases/download/$NF_VER/JetBrainsMono.zip"
  mkdir -p "$FONT_DIR/JetBrainsMonoNerdFont"
  unzip -oq "$tmp/JBM.zip" -d "$FONT_DIR/JetBrainsMonoNerdFont"
  rm -rf "$tmp"
  fc-cache -f "$FONT_DIR" >/dev/null
fi

# termicons — lua/plugins/icons.lua routes every icon provider through
# termicons.nvim, which maps them onto U+D000..U+D200. No Nerd Font covers that
# range, so without this font the icon cells render blank.
if fc-list | grep -qi "termicons"; then
  log "termicons already present"
else
  log "installing termicons font"
  mkdir -p "$FONT_DIR/termicons"
  curl -fsSL -o "$FONT_DIR/termicons/termicons.ttf" https://termicons.mskelton.dev/termicons.ttf
  fc-cache -f "$FONT_DIR" >/dev/null
fi
# The terminal must map that range to termicons: wezterm.lua lists it in
# font_with_fallback; kitty needs `symbol_map U+D000-U+D200 termicons`.

# 5. bootstrap plugins headless (pinned by lazy-lock.json) ------------------
log "bootstrapping plugins (Lazy sync) — this may take a minute"
nvim --headless "+Lazy! sync" +qa 2>/dev/null || warn "headless sync had warnings — open nvim and run :Lazy sync"

log "done. Run: nvim"
