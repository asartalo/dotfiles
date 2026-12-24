#!/usr/bin/env bash

args=(
  apt
  -y
  install

  # APPS start here
  curl
  bat # cat replacement
  eza # ls upgrade
  fastfetch # neofetch alternative - display os information
  flatseal # for managing flatpak apps' permissions
  git
  gnupg
  gufw # firewall
  htop
  lua5.4
  liblua5.4-dev
  ripgrep
  tree
  wget2
)

# The following command basically does:
#   sudo apt -y install curl...
sudo "${args[@]}"
