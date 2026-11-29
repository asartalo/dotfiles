#!/usr/bin/env bash

echo "Installing VS Code"
echo "code code/add-microsoft-repo boolean true" | sudo debconf-set-selections
sudo apt install wget gpg &&
wget -qO- https://packages.microsoft.com/keys/microsoft.asc | sudo gpg --dearmor -o /usr/share/keyrings/microsoft.gpg
content="Types: deb
URIs: https://packages.microsoft.com/repos/code
Suites: stable
Components: main
Architectures: amd64,arm64,armhf
Signed-By: /usr/share/keyrings/microsoft.gpg
"
echo "$content" | sudo tee "/etc/apt/sources.list.d/vscode.sources" > /dev/null
sudo apt update &&
sudo apt install code # or code-insiders
