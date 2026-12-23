#! /usr/bin/env bash

echo "Enable unattended upgrades"
sudo apt install -y unattended-upgrades &&
  sudo dpkg-reconfigure unattended-upgrades
