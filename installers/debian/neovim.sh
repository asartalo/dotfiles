#!/usr/bin/env bash
set -euo pipefail

# Text editor of choice
echo "Installing Neovim"

arch=$(uname -m)
case "$arch" in
  x86_64|aarch64) ;;
  *) echo "Unsupported arch: $arch" >&2; exit 1 ;;
esac
[ "$arch" = "aarch64" ] && arch="arm64"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

deb="$tmp/nvim-linux-${arch}.deb"
url="https://github.com/neovim/neovim-releases/releases/latest/download/nvim-linux-${arch}.deb"

curl -fsSL "$url" -o "$deb"
sudo apt-get install -y "$deb"
nvim --version | head -n 1

