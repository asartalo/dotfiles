#!/usr/bin/env bash

# Terminal alternative
echo "Installing Alacritty"
sudo apt -y install cmake g++ pkg-config libfontconfig1-dev libxcb-xfixes0-dev libxkbcommon-dev python3 &&
  cargo install alacritty
