#!/usr/bin/env bash

set -e

# YouTube downloader
echo "Installing yt-dlp"
mkdir -p ~/.local/bin
wget https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -O ~/.local/bin/yt-dlp &&
chmod a+rx ~/.local/bin/yt-dlp  # Make executable
