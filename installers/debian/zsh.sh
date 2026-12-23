#!/usr/bin/env bash

echo "Installing ZSH"
sudo apt -y install zsh &&
  chsh -s $(which zsh)

