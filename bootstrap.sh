#!/bin/bash
set -e

# Detect username (current user)
USERNAME=$(whoami)
echo "👤 Setting up for user: $USERNAME"

echo "🍎 Installing Homebrew..."
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install.sh)" << EOF
y
EOF

# Add Homebrew to shell environment
echo "🔧 Configuring Homebrew in shell..."
(echo; echo 'eval "$(/opt/homebrew/bin/brew shellenv)"') >> "/Users/${USERNAME}/.zprofile"
eval "$(/opt/homebrew/bin/brew shellenv)"

echo "🎨 Setting up Oh My Zsh..."
RUNZSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended || true

git config --global user.name "Suresh"
git config --global user.email "suresh.04n@gmail.com"

echo "✅ Bootstrap complete!"
echo "📝 Run: ./install.sh to continue setup"
