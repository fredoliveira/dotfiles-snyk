#!/bin/sh

set -eu

# Keyboard: fast key repeat; keep the press-and-hold accent popup on (used for typing Portuguese)
defaults write NSGlobalDomain InitialKeyRepeat -int 15
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool true

# Keyboard: substitutions
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false

# Appearance: glass diffusion
defaults write NSGlobalDomain NSGlassDiffusionSetting -int 1

# Trackpad: tap to click
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1
defaults write NSGlobalDomain com.apple.mouse.tapBehavior -int 1

# Trackpad: disable force click
defaults write com.apple.AppleMultitouchTrackpad ForceSuppressed -bool true
defaults write com.apple.AppleMultitouchTrackpad FirstClickThreshold -int 2
defaults write com.apple.AppleMultitouchTrackpad SecondClickThreshold -int 2

# Finder: default to list view, search current folder
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"
defaults write NSGlobalDomain "NSTableViewDefaultSizeMode" -int "1"

# Tahoe BS
defaults write NSGlobalDomain AppleReduceDesktopTinting -bool true

# Screenshots: save to ~/Documents/sync/screenshots
mkdir -p "$HOME/Documents/sync/screenshots"
defaults write com.apple.screencapture location -string "$HOME/Documents/sync/screenshots"

# Disable Tahoe desktop widgets
defaults write com.apple.WindowManager StandardHideWidgets -bool true

killall Finder SystemUIServer 2>/dev/null || true
