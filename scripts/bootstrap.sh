#!/usr/bin/env bash
set -e

echo "Clone dotfiles"

git clone https://github.com/matthiasu/dotfiles
cd dotfiles

echo "Installing dependencies"

if [[ $(uname) == "Darwin" ]]; then
    ./macos/install.sh
else
    ./linux/install.sh
fi

echo "Configurre dotfiles"
./configure.sh

echo "Done"

