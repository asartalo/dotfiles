#!/usr/bin/env bash

echo "Installing fonts"

# Fira Code Nerd Font Complete
DEST_DIR="$HOME/.local/share/fonts"
cp "$HOME/dotfiles/fonts/fira-code-nf-complete/main/Fira*.otf" $DEST_DIR
fc-cache -fv "$DEST_DIR"

echo "Install Microsoft Fonts"
sudo apt install -y ttf-mscorefonts-installer

