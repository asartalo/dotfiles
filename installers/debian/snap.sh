#!/usr/bin/env bash

echo "Install Snap"
sudo apt install -y snapd gnome-software-plugin-snap &&
  sudo snap install core
