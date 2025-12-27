#!/bin/bash
set -e

echo "==> Installing fish shell..."
if command -v apt-get &> /dev/null; then
    apt-get update
    apt-get install -y fish
elif command -v dnf &> /dev/null; then
    dnf install -y fish
elif command -v yum &> /dev/null; then
    yum install -y fish
elif command -v pacman &> /dev/null; then
    pacman -S --noconfirm fish
elif command -v brew &> /dev/null; then
    brew install fish
else
    echo "Unsupported package manager. Please install fish manually."
    exit 1
fi

echo "==> Creating fish config directory..."
mkdir -p ~/.config/fish

echo "==> Copying config files..."
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp "$SCRIPT_DIR/config.fish" ~/.config/fish/
cp "$SCRIPT_DIR/fish_plugins" ~/.config/fish/

echo "==> Installing Fisher plugin manager..."
fish -c 'curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher'

echo "==> Installing plugins from fish_plugins..."
fish -c 'fisher update'

echo "==> Setting fish as default shell..."
FISH_PATH=$(which fish)
if ! grep -q "$FISH_PATH" /etc/shells; then
    echo "$FISH_PATH" | sudo tee -a /etc/shells
fi
chsh -s "$FISH_PATH" || echo "Could not change default shell. Run: chsh -s $FISH_PATH"

echo "==> Done! Start a new terminal or run 'fish' to use fish shell."
echo "==> Run 'tide configure' to customize your prompt."
