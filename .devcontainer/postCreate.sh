#!/bin/bash
set -euo pipefail
sudo apt-get update
sudo apt-get install -y sl
line='export PATH="$PATH:/usr/games"'
for rc in "$HOME/.bashrc" "$HOME/.zshrc"; do
  touch "$rc"
  grep -Fxq "$line" "$rc" || printf "%s\n" "$line" >> "$rc"
done
