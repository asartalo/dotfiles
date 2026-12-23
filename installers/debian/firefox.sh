#!/usr/bin/env bash

# Browser of choice
echo "Installing Firefox"

# Remove Firefox-ESR
sudo apt remove firefox-esr

sudo install -d -m 0755 /etc/apt/keyrings &&
wget -q https://packages.mozilla.org/apt/repo-signing-key.gpg -O- | sudo tee /etc/apt/keyrings/packages.mozilla.org.asc > /dev/null

expected="35BAA0B33E9EB396F59CA838C0BA5CE6DC6315A3"
keyring="/etc/apt/keyrings/packages.mozilla.org.asc"

fingerprint=$(
  gpg -n -q --import --import-options import-show "$keyring" \
    | awk '/pub/{getline; gsub(/^[[:space:]]+|[[:space:]]+$/, ""); print; exit}'
)

if [ "$fingerprint" = "$expected" ]; then
  printf '\nThe key fingerprint matches (%s).\n\n' "$fingerprint"
  echo "deb [signed-by=/etc/apt/keyrings/packages.mozilla.org.asc] https://packages.mozilla.org/apt mozilla main" | sudo tee -a /etc/apt/sources.list.d/mozilla.list > /dev/null
  echo '
  Package: *
  Pin: origin packages.mozilla.org
  Pin-Priority: 1000
  ' | sudo tee /etc/apt/preferences.d/mozilla

  # Install the foxes!
  sudo apt update && sudo apt install firefox-devedition
  sudo apt update && sudo apt install firefox
else
  printf '\nVerification failed: the fingerprint (%s) does not match the expected one.\n\n' "$fingerprint"
  exit 1
fi
