#!/bin/sh

set -eu

# Speed up Homebrew: skip per-invocation auto-update and download in parallel
export HOMEBREW_NO_AUTO_UPDATE=1
export HOMEBREW_NO_INSTALL_CLEANUP=1
export HOMEBREW_DOWNLOAD_CONCURRENCY=auto

# Install homebrew if it doesn't exist yet (~/.zprofile, managed by chezmoi,
# picks it up for future shells; the eval covers this script and this bootstrap)
if [ ! -x /opt/homebrew/bin/brew ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

# CLI packages
brew install \
  fzf \
  ripgrep \
  fd \
  eza \
  jq \
  wget \
  btop \
  git \
  git-lfs \
  mise \
  zoxide \
  gh \
  neovim \
  starship

# Casks (--adopt takes over apps IT already installed instead of failing)
brew install --cask --adopt \
  1password \
  1password-cli \
  google-chrome \
  grok-build-app \
  rectangle-pro \
  rex-app \
  slack \
  zed

# Install fonts
brew install --cask font-iosevka-nerd-font font-iosevka-term-nerd-font

# Antidote for zsh
[ -d "${ZDOTDIR:-$HOME}/.antidote" ] || git clone --depth=1 https://github.com/mattmc3/antidote.git "${ZDOTDIR:-$HOME}/.antidote"

# Claude code setup
command -v claude >/dev/null 2>&1 || curl -fsSL https://claude.ai/install.sh | bash

echo ""
echo "============================================"
echo " Next steps:"
echo "============================================"
echo "  - Sign in to 1Password (desktop app)"
echo "  - Enable 1Password SSH agent in app settings"
echo "  - Add the Snyk signing key to ~/.config/git/config (see the TODO in the dotfiles repo)"
echo "  - Run: gh auth login"
echo "  - Run: claude /login"
echo "  - Restart terminal for PATH changes to take effect"
echo "============================================"
