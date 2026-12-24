#!/usr/bin/env bash

set -e

source installers/all/ohmyzsh.main.sh

export ZSH="$HOME/.oh-my-zsh"
source $ZSH/oh-my-zsh.sh

git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
