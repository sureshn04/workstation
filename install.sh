#!/bin/bash
set -e

echo "📦 Installing packages from Brewfile..."
brew bundle install --file=./Brewfile

echo "🔧 Installing Oh My Zsh plugins..."
# zsh-syntax-highlighting
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git \
  ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting || true

# zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-autosuggestions \
  ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions || true

# Powerlevel10k theme
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
  ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k || true

echo "🔗 Linking shell config..."
ln -sf $(pwd)/.zshrc ~/.zshrc

echo "✅ Installation complete!"
echo "⚠️  Run: source ~/.zshrc (or restart terminal)"
