#!/usr/bin/env bash
############################
# This script creates symlinks from the home directory to any desired dotfiles in ~/dotfiles
############################

dir=~/dotfiles # dotfiles directory
files="vim talon zshrc"    # list of files/folders to symlink in homedir
configs="nvim nix tmux zellij alacritty starship.toml"

for file in $files; do
  link="$HOME/.$file"
  if [ -e $link ]; then
    echo "$link exists. Skipping creating symlink."
  else
    echo "Creating symlink to $file in home directory."
    ln -s $dir/$file ~/.$file
  fi
done

[[ ! -a "$HOME/.config" ]] && mkdir "$HOME/.config" # Make .config directory if it does not exist
for confdir in $configs; do
  link="$HOME/.config/$confdir"
  if [ -e $link ]; then
    echo "$link exists. Skipping creating symlink."
  else
    echo "Creating symlink $link"
    ln -s $dir/config/$confdir $link
  fi
done

echo "Detecting Operating System..."
DETECTED_OS=$(./utils/detect_os.sh)
if [[ $DETECTED_OS == "ubuntu" ]] || [[ $DETECTED_OS == "debian" ]]; then
  # Install compilers
  echo "Detected: $DETECTED_OS"
  echo "We are on a debian-based system. Installing libs..."
  sudo apt update
  sudo apt install \
    build-essential cmake curl pkg-config libfreetype6-dev libfontconfig1-dev \
    libxcb-xfixes0-dev libxkbcommon-dev python3 libyaml-dev libpq-dev \
    wl-clipboard
fi

# Install rust and other tools
if ! [[ $(which rustup) ]]; then
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
  export PATH=$PATH:$HOME/.cargo/bin
fi

# Install go
/bin/bash ./go-install.sh
content=$(cat<<EOF
# eval "\$(zellij setup --generate-auto-start zsh)"
export GOROOT="\$HOME/.go"
export PATH="\$PATH:\$GOROOT/bin"
export PATH="\$PATH:\$(go env GOPATH)/bin"
export PATH="\$PATH:\$HOME/flutter/bin"
export PATH="\$PATH:\$HOME/.pub-cache/bin"

# Fast Node Manager https://github.com/Schniz/fnm
if ! [[ \$(which fnm) ]]; then
  eval "\$(fnm env --shell zsh)"
  eval "\$(fnm env --use-on-cd --shell zsh)"
fi
EOF
)
echo "$content" | tee "$HOME/.zshrc_home" > /dev/null

# Install starship prompt if it's not already
# NOTE: This is already handled by nix
# if ! [[ $(which starship) ]]; then
#   cargo install starship
# fi

# Install nix
if ! [[ $(which nix) ]]; then
  if [[ $(grep Microsoft /proc/version) ]]; then
    # wsl
    sh <(curl -L https://nixos.org/nix/install) --no-daemon
  else
    sh <(curl -L https://nixos.org/nix/install) --daemon
  fi
fi

if [[ $(which nix-channel) ]]; then
  source ./nix-continue.sh
else
  echo "Start a new terminal session to use nix and run ./nix-continue.sh"
fi

echo "Running Installers"
apps="wget fnm ponyup starship zsh ohmyzsh tree-sitter-cli vscode"

for app in $apps; do
  ./installers/debian/$app.sh
done
