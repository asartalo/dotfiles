#!/usr/bin/env bash
###############################
# Set up a fresh debian install
###############################

set -e

echo "Add Debian Non-Free and Contrib Sources"

if ! [ -e "/etc/apt/sources.list.d/contrib.sources" ]; then
  # Contrib
  content="Types: deb
URIs: http://ftp.us.debian.org/debian/
Suites: trixie
Components: main contrib
Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg
"
  echo "$content" | sudo tee "/etc/apt/sources.list.d/contrib.sources" > /dev/null
fi

# sudo apt update

installers=(
  # system setup
  # with-apt
  # unattended-upgrades
  # timesync
  # codecs
  # fonts
  # gufw

  # other package managers
  # flatpak
  # snap
  # cargo-binstall

  # cli stuff
  # alacritty
  # zsh
  # zellij
  # starship
  # tree-sitter-cli
  # luarocks
  # skim
  # pay-respects
  # neovim

  # development
  vscode
  android-studio
  fnm
  ponyup

  # other apps
  firefox
  flatpak-apps
  diligence
  yt-dlp
)
echo "$installers"

# for installer in "${installers[@]}"; do
#   bash "./installers/debian/$installer.sh"
# done

all=(
  ohmyzsh
  go
)
for app in "${all[@]}"; do
  bash "./installers/all/$app.sh"
done


echo "Next Steps:"
echo "- Install Printer drivers: https://support.brother.com/g/b/downloadlist.aspx?c=us_ot&lang=en&prod=dcpt310_all&os=128"
