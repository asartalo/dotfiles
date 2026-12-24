#!/usr/bin/env bash

echo "Install Android Studio"
sudo apt install -y qemu-system libvirt-daemon-system libgtk-3-dev clang ninja-build
sudo snap install --classic -y android-studio

