#!/bin/bash

echo "Starting CLI environment setup..."

# 1. Update and install required packages
echo "Installing dependencies..."
sudo apt update
sudo apt install -y git stow zsh tmux curl

# 2. Install Starship prompt
echo "Installing Starship..."
curl -sS https://starship.rs/install.sh | sh -s -- -y

# 3. Clone the dotfiles repository if it doesn't exist
REPO_URL="https://github.com/YOUR_GITHUB_USERNAME/cliconfig.git"
TARGET_DIR="$HOME/cliconfig"

if [ ! -d "$TARGET_DIR" ]; then
    echo "Cloning repository..."
    git clone "$REPO_URL" "$TARGET_DIR"
else
    echo "Repository already exists at $TARGET_DIR. Pulling latest changes..."
    cd "$TARGET_DIR" && git pull
fi

# 4. Use stow to apply configurations
echo "Applying configurations using Stow..."
cd "$TARGET_DIR"
stow zsh
stow tmux
stow starship

# 5. Change default shell to Zsh
echo "Setting default shell to Zsh..."
sudo chsh -s $(which zsh) $USER

echo "======================================================="
echo "Setup Complete! Please log out and log back in to see the changes."
echo "======================================================="
