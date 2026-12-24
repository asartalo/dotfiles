#!/usr/bin/env bash

set -e

echo "Install Snap"
sudo apt install -y snapd gnome-software-plugin-snap
sudo snap install -y core
