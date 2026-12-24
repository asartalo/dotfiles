#!/usr/bin/env bash

set -e

echo "Installing fonts"

# Fira Code Nerd Font Complete
DEST_DIR="$HOME/.local/share/fonts"
mkdir -p "$DEST_DIR"
cd "$HOME/dotfiles/fonts/fira-code-nf-complete/main"
cp Fira*.otf $DEST_DIR
fc-cache -fv "$DEST_DIR"

echo "Install Microsoft Fonts"
sudo apt install -y ttf-mscorefonts-installer

