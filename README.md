# My CLI Configs

A minimal, terminal-only dotfiles repository optimized for headless servers (like AWS instances). It uses [GNU Stow](https://www.gnu.org/software/stow/) to manage symlinks.

Included configurations:
- **Zsh** (`.zshrc`)
- **Tmux** (`.tmux.conf`)
- **Starship Prompt** (`starship.toml`)

## Prerequisites

Before installing, make sure you have the required packages installed on your system.

For **Ubuntu/Debian**:
```bash
sudo apt update
sudo apt install -y git stow zsh tmux curl
```

Install **Starship**:
```bash
curl -sS https://starship.rs/install.sh | sh
```

## Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/YOUR_GITHUB_USERNAME/cliconfig.git ~/cliconfig
   ```
   *(Make sure to change `YOUR_GITHUB_USERNAME` to your actual GitHub username)*

2. **Navigate to the directory:**
   ```bash
   cd ~/cliconfig
   ```

3. **Use Stow to create symlinks:**
   Run the following commands to link the configurations to your home directory:
   ```bash
   stow zsh
   stow tmux
   stow starship
   ```

## Final Steps

Change your default shell to Zsh so it loads automatically when you log in:
```bash
chsh -s $(which zsh)
```
Log out and log back in, and your beautiful terminal environment will be ready!
