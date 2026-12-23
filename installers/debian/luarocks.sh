#!/usr/bin/env bash

# Package manager for lua
echo "Installing luarocks"

release="3.12.2"
cd ./sources
wget -O luarocks.tar.gz https://luarocks.github.io/luarocks/releases/luarocks-$release.tar.gz &&
  tar -xzvf luarocks.tar.gz &&
  ./configure --with-lua-include=/usr/local/include &&
  make &&
  sudo make install &&
  luarocks --version
