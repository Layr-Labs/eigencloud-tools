#!/usr/bin/env bash
set -euo pipefail

# Check if npm is installed, if not install it
if ! command -v npm &> /dev/null; then
    echo "⚠️  npm not found. Installing Node.js (includes npm)..."
    
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS - use Homebrew
        if command -v brew &> /dev/null; then
            brew install node
        else
            echo "❌ Homebrew not found. Please install Homebrew first: https://brew.sh"
            exit 1
        fi
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
        # Linux - try apt, then yum, then dnf
        if command -v apt-get &> /dev/null; then
            sudo apt-get update && sudo apt-get install -y nodejs npm
        elif command -v yum &> /dev/null; then
            sudo yum install -y nodejs npm
        elif command -v dnf &> /dev/null; then
            sudo dnf install -y nodejs npm
        else
            echo "❌ No supported package manager found. Please install Node.js manually."
            exit 1
        fi
    else
        echo "❌ Unsupported OS. Please install Node.js manually: https://nodejs.org"
        exit 1
    fi
    
    echo "✅ npm installed successfully."
else
    echo "✅ npm is already installed ($(npm --version))"
fi

# Install eigenx
echo "Installing ecloud-cli..."
npm install -g @layr-labs/ecloud-cli
echo "✅ ecloud-cli installed successfully."
echo "ecloud-cli version: $(ecloud --version)"

# Install devkit
curl -fsSL https://raw.githubusercontent.com/Layr-Labs/devkit-cli/main/install-devkit.sh | bash

echo "✅ Installation of ecloud-cli and devkit-cli completed."