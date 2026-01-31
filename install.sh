#!/bin/bash
set -e

USERNAME=$(whoami)
echo "👤 Installing for user: $USERNAME"

# Source Homebrew if not already in PATH
if ! command -v brew &> /dev/null; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

echo "📦 Installing packages from Brewfile..."
brew bundle install --file=./Brewfile

echo "🔧 Installing Oh My Zsh plugins..."
# zsh-syntax-highlighting
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git \
  ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting 2>/dev/null || true

# zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-autosuggestions \
  ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions 2>/dev/null || true

# Powerlevel10k theme
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
  ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k 2>/dev/null || true

echo "🔗 Linking shell config..."
ln -sf $(pwd)/.zshrc "$HOME/.zshrc"

echo "✅ Installation complete!"
echo "🔄 Restart your terminal or run: source ~/.zshrc"
