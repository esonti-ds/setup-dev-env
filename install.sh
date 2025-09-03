#!/bin/bash

# Quick Installer for macOS Developer Environment
# This is a user-friendly wrapper for the main bootstrap script

echo "🚀 macOS Developer Environment Setup"
echo "======================================"
echo
echo "This installer will set up a complete development environment including:"
echo "• Homebrew package manager"
echo "• WezTerm terminal with custom configuration" 
echo "• Powerlevel10k theme with zsh enhancements"
echo "• Neovim with comprehensive plugins"
echo "• Python (pyenv), Flutter (fvm), Node.js, Go, Ruby"
echo "• VS Code, Docker, Terraform, Google Cloud SDK"
echo "• Optional: Lightning-core project setup"
echo
echo "Prerequisites:"
echo "• macOS 12+ (Apple Silicon or Intel)"
echo "• Internet connection"
echo "• Administrative privileges"
echo "• About 20-30 minutes for complete setup"
echo

read -p "Continue with installation? (y/N): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Installation cancelled."
    exit 1
fi

echo
echo "🔄 Starting installation..."
echo

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Make sure bootstrap script is executable
chmod +x "$SCRIPT_DIR/bootstrap.sh"

# Run the main bootstrap script
"$SCRIPT_DIR/bootstrap.sh"

echo
echo "✅ Installation complete!"
echo
echo "🎯 Next steps:"
echo "1. Restart your terminal: source ~/.zshrc"
echo "2. Configure theme: p10k configure"
echo "3. Set up Git credentials:"
echo "   git config --global user.name \"Your Name\""
echo "   git config --global user.email \"your.email@company.com\""
echo "   # For HTTPS repositories (recommended):"
echo "   brew install git-credential-manager"
echo "   # If you get 'multiple values' error, use --replace-all:"
echo "   git config --global --replace-all credential.helper manager"
echo "   # For Bitbucket OAuth issues, configure authentication:"
echo "   git config --global credential.bitbucketAuthModes Basic"
echo "4. Initialize gcloud: gcloud init"
echo "5. Open Neovim and run :checkhealth"
echo
echo
echo "�📚 Check the README.md for detailed usage instructions."
echo
echo "🎉 Welcome to your new development environment!"
