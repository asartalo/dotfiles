#! /usr/bin/env bash

echo "Use timesync instead of ntp"
sudo apt purge ntp &&
  sudo apt install -y systemd-timesyncd &&
  sudo systemctl start systemd-timesyncd  &&
  timedatectl # check status
