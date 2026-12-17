#!/bin/bash

if [[ $(uname) != "Darwin" ]]; then
    echo "Executed not on macOS"
fi

BREWFILE="$(dirname $0)/brewfile"
echo "Installing from brewfile $BREWFILE"

brew bundle install --file="$BREWFILE" --verbose
