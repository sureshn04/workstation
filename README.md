# Workstation Setup

Automated setup script for macOS/Linux workstations. One command to get a new machine configured.

## Quick Start

```bash
git clone https://github.com/sureshn04/workstation.git
cd workstation
./bootstrap.sh  # Run once
./install.sh    # Run to install/update
```

## What Gets Installed

From your `Brewfile`:
- **Shell**: Oh My Zsh with Powerlevel10k theme
- **Plugins**: zsh-syntax-highlighting, zsh-autosuggestions
- **Tools**: colorls, git, nvm
- **Apps**: Ghostty (terminal), Zed, Visual Studio Code
- **Languages/CLI**: NVM for Node.js management, Amp CLI

## Customization

- **Brewfile**: Add/remove packages with `brew bundle install`
- **.zshrc**: Shell configuration (linked from repo)
- **bootstrap.sh**: One-time setup (Homebrew, Oh My Zsh)
- **install.sh**: Repeatable setup (dependencies, plugins)

## After Setup

1. Run `p10k configure` to customize Powerlevel10k prompt
2. Generate SSH key: `ssh-keygen -t ed25519 -C "your_email@example.com"`
3. Add key to GitHub: `pbcopy < ~/.ssh/id_ed25519.pub`
4. Open Ghostty and set it as default terminal (if preferred)
