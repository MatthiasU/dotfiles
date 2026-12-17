#!/bin/bash

if [[ $(uname) != "Darwin" ]]; then
    echo "Executed not on macOS"
fi

BREWFILE="$(dirname $0)/brewfile"
echo "Installing from brewfile $BREWFILE"

brew bundle install --file="$BREWFILE" --verbose

# Install Oh My Zsh for rich colors and git prompt
if [[ -d "$HOME/.oh-my-zsh" ]]; then
    echo "[OK] Oh My Zsh is already installed."
else
    echo "[INSTALL] Installing Oh My Zsh..."
    RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi
