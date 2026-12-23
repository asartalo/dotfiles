#!/usr/bin/env bash

# YouTube downloader
echo "Installing yt-dlp"
wget https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -O ~/.local/bin/yt-dlp &&
chmod a+rx ~/.local/bin/yt-dlp  # Make executable
