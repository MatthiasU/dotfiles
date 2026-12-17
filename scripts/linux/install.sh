#!/usr/bin/env bash
set -e

PACKAGES=()

check_and_queue() {
    local cmd="$1"
    local pkg="${2:-$1}"
    if command -v "$cmd" >/dev/null 2>&1; then
        echo "[OK] $cmd is already installed."
    else
        echo "[INSTALL] Queuing $pkg..."
        PACKAGES+=("$pkg")
    fi
}

check_and_queue "git"
check_and_queue "rg" "ripgrep"
check_and_queue "tmux"
check_and_queue "unzip"
check_and_queue "make" "build-essential"
check_and_queue "zsh"
check_and_queue "stow"

if [[ ${#PACKAGES[@]} -gt 0 ]]; then
    sudo apt-get install -y "${PACKAGES[@]}"
fi

# Install Oh My Zsh for rich colors and git prompt
if [[ -d "$HOME/.oh-my-zsh" ]]; then
    echo "[OK] Oh My Zsh is already installed."
else
    echo "[INSTALL] Installing Oh My Zsh..."
    RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

# Set Zsh as default shell using $(id -un) instead of $USER
TARGET_USER="$(id -un)"
CURRENT_SHELL=$(getent passwd "$TARGET_USER" | cut -d: -f7)
ZSH_PATH=$(command -v zsh)
if [[ "$CURRENT_SHELL" != "$ZSH_PATH" ]]; then
    echo "[CONFIG] Changing default shell to $ZSH_PATH for $TARGET_USER..."
    sudo chsh -s "$ZSH_PATH" "$TARGET_USER"
else
    echo "[OK] Default shell is already zsh."
fi

# Install FZF
if command -v fzf >/dev/null 2>&1 || [[ -d "$HOME/.fzf" ]]; then
    echo "[OK] fzf is already installed."
else
    echo "[INSTALL] Installing fzf from GitHub..."
    git clone --depth 1 https://github.com/junegunn/fzf "$HOME/.fzf"
    "$HOME/.fzf/install" --all --no-fish
fi

# nvim
if command -v nvim >/dev/null 2>&1; then
    echo "[OK] neovim is already installed ($(nvim --version | head -n1))."
    exit 0
fi

echo "[INSTALL] Installing latest Neovim..."
ARCH=$(uname -m)
if [[ "$ARCH" == "aarch64" || "$ARCH" == "arm64" ]]; then
    NVIM_ARCHIVE="nvim-linux-arm64.tar.gz"
    NVIM_DIR="nvim-linux-arm64"
else
    NVIM_ARCHIVE="nvim-linux-x86_64.tar.gz"
    NVIM_DIR="nvim-linux-x86_64"
fi

curl -fLO "https://github.com/neovim/neovim/releases/latest/download/{$NVIM_ARCHIVE}"
sudo rm -rf "/opt/${NVIM_DIR}"
sudo tar -C /opt -xzf "${NVIM_ARCHIVE}"
sudo ln -sf "/opt/${NVIM_DIR}/bin/nvim" /usr/local/bin/nvim
rm -f "${NVIM_ARCHIVE}"

echo "[OK] Installed $(nvim --version | head -n1)"

# Install treesitter
if command -v tree-sitter >/dev/null 2>&1; then
    echo "[OK] tree-sitter is already installed ($(tree-sitter --version))."
    exit 0
fi

echo "[INSTALL] Installing latest tree-sitter CLI..."
ARCH=$(uname -m)
if [[ "$ARCH" == "aarch64" || "$ARCH" == "arm64" ]]; then
    TS_ARCHIVE="tree-sitter-cli-linux-arm64.zip"
else
    TS_ARCHIVE="tree-sitter-cli-linux-x64.zip"
fi

curl -fLO "https://github.com/tree-sitter/tree-sitter/releases/latest/download/${TS_ARCHIVE}"
unzip -o "${TS_ARCHIVE}"
sudo mv tree-sitter /usr/local/bin/tree-sitter
sudo chmod +x /usr/local/bin/tree-sitter
rm -f "${TS_ARCHIVE}"

echo "[OK] Installed $(tree-sitter --version)"

# Install lazygit
if command -v lazygit >/dev/null 2>&1; then
    echo "[OK] lazygit is already installed ($(lazygit --version | head -n 1))."
else
    echo "[INSTALL] Installing latest lazygit..."
    curl -fsSL https://raw.githubusercontent.com/jesseduffield/lazygit/HEAD/install.sh | sh
    export PATH="$HOME/.local/bin:$PATH"
    echo "[OK] Installed $(lazygit --version | head -n 1)"
fi

# Ensure ~/.local/bin is in ~/.zshrc
if ! grep -qE '^[[:space:]]*export[[:space:]]+PATH=.*\.local/bin' "$HOME/.zshrc" 2>/dev/null; then
    cat << 'EOF' >> "$HOME/.zshrc"

# User local binaries (e.g., lazygit)
export PATH="$HOME/.local/bin:$PATH"
EOF
    echo "[CONFIG] Added ~/.local/bin to PATH in ~/.zshrc"
else
    echo "[OK] ~/.local/bin already in ~/.zshrc"
fi
