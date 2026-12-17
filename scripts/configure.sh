#!/bin/bash

if ! command -v stow >/dev/null 2>&1; then
   echo stow is not installed!
   exit 1
fi

stow --dir="$PWD" \
     --target="$HOME" \
     -Sv editor shell tmux bin

ZSHRC="$HOME/.zshrc"
touch "$ZSHRC"

if ! grep -Fq '# >>> dotfiles zshrc >>>' "$ZSHRC"; then
    cat >> "$ZSHRC" <<'EOF'

# >>> dotfiles zshrc >>>
if [[ -f "$HOME/.config/zsh/zshrc" ]]; then
    source "$HOME/.config/zsh/zshrc"
fi
# <<< dotfiles zshrc <<<
EOF
fi

ZPROFILE="$HOME/.zprofile"

touch "$ZPROFILE"

if ! grep -Fq '# >>> dotfiles zprofile >>>' "$ZPROFILE"; then
    cat >> "$ZPROFILE" <<'EOF'

# >>> dotfiles zprofile >>>
if [[ $(uname) == "Darwin" && -f "$HOME/.config/zsh/zprofile" ]]; then
    source "$HOME/.config/zsh/zprofile"
fi
# <<< dotfiles zprofile <<<
EOF
fi

echo "configuration done"
