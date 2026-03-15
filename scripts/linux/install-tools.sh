#!/usr/bin/env bash
set -euo pipefail

if command -v apt-get >/dev/null 2>&1; then
  sudo apt-get update
  sudo apt-get install -y git php-cli
elif command -v dnf >/dev/null 2>&1; then
  sudo dnf install -y git php-cli
elif command -v pacman >/dev/null 2>&1; then
  sudo pacman -Sy --noconfirm git php
else
  echo "Gerenciador de pacotes nao suportado. Instale git e php-cli manualmente."
  exit 1
fi

php -v
git --version
