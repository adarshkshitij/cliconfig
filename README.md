# Minimal CLI Configs 🚀

A lightning-fast, minimal, terminal-only dotfiles repository optimized for headless servers and local environments like **AWS EC2, WSL (Windows Subsystem for Linux), DigitalOcean Droplets, or any Ubuntu/Debian instance**.

It instantly transforms a boring default terminal into a beautiful, highly productive environment using **Zsh, Tmux, and Starship Prompt**, managed effortlessly by [GNU Stow](https://www.gnu.org/software/stow/).

## 📦 What's Included?
- **Zsh** (`.zshrc`) - Configured with essential plugins and aliases.
- **Tmux** (`.tmux.conf`) - Mouse support enabled for easy scrolling and window management.
- **Starship** (`starship.toml`) - A blazing fast, customizable, and visually stunning prompt.

## 🏗️ Architecture Flow

Here is how the automated setup works behind the scenes:

```mermaid
sequenceDiagram
    participant User
    participant AWS as Fresh AWS Instance
    participant GitHub
    
    User->>AWS: Runs one-liner curl command
    AWS->>GitHub: Fetches install.sh script
    Note over AWS: Script execution begins
    AWS->>AWS: Installs Zsh, Tmux, Git, Stow
    AWS->>GitHub: git clone /cliconfig
    AWS->>AWS: GNU Stow creates symlinks
    Note over AWS: ~/cliconfig/zsh/.zshrc ➔ ~/.zshrc
    AWS->>AWS: Changes default shell to Zsh
    AWS-->>User: Setup Complete!
```

---

## ⚡ One-Command Installation (Recommended)

The easiest way to set up your environment on a fresh server. This script will automatically update packages, install Zsh/Tmux/Stow, install Starship, clone this repository, and apply the configurations.

Copy and paste this single command into your terminal:

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/adarshkshitij/cliconfig/main/install.sh)"
```

> **Note:** Once the installation is complete, close the terminal and log back in (or start a new SSH session) for the Zsh shell and Starship prompt to fully activate.

---

## 🛠️ Manual Installation

If you prefer to see exactly what is happening or want to install it manually step-by-step:

### 1. Prerequisites
Ensure you have the required packages installed:
```bash
sudo apt update
sudo apt install -y git stow zsh tmux curl
```
Install Starship manually:
```bash
curl -sS https://starship.rs/install.sh | sh
```

### 2. Clone & Stow
Clone this repository to your home directory and use GNU Stow to create the symlinks:
```bash
git clone https://github.com/adarshkshitij/cliconfig.git ~/cliconfig
cd ~/cliconfig

# Link configurations
stow zsh
stow tmux
stow starship
```

### 3. Set Default Shell
Finally, set Zsh as your default shell:
```bash
sudo chsh -s $(which zsh) $USER
```
Restart your terminal session to see the magic! ✨
