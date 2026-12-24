#!/usr/bin/env bash

set -e

# Package manager for lua
echo "Installing luarocks"

release="3.12.2"
cd ./sources
wget -O luarocks.tar.gz https://luarocks.github.io/luarocks/releases/luarocks-$release.tar.gz
tar -xzvf luarocks.tar.gz
cd "./luarocks-$release"
./configure --with-lua-include=/usr/include/lua5.4
make
sudo make install
luarocks --version
