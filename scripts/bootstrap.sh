#!/usr/bin/env bash
set -e

echo "Clone dotfiles"

git clone https://github.com/matthiasu/dotfiles
cd dotfiles

echo "Installing dependencies"

if [[ $(uname) == "Darwin" ]]; then
    ./scripts//macos/install.sh
else
    ./scripts/linux/install.sh
fi

echo "Configurre dotfiles"
./scripts/configure.sh

echo "Done"

