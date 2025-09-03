# Development Environment Setup Files

This directory contains everything needed to set up a complete macOS development environment for new team members.

## 📁 Contents

### Main Files
- **`README.md`** - Complete setup guide with features and instructions
- **`install.sh`** - User-friendly installer script (recommended)
- **`bootstrap.sh`** - Main installation script with all automation
- **`QUICK_REFERENCE.md`** - Essential commands and shortcuts
- **`TROUBLESHOOTING.md`** - Solutions for common issues

### Configuration Files
- **`zshrc`** - Shell configuration with PATH exports and aliases
- **`p10k.zsh`** - Powerlevel10k theme configuration
- **`wezterm.lua`** - Terminal configuration with keybindings
- **`gitconfig`** - Git configuration with aliases (needs user customization)
- **`config/nvim/`** - Complete Neovim configuration with plugins

## 🚀 For New Developers

### Quick Start
1. Download this entire folder
2. Open Terminal and navigate to the folder
3. Run: `chmod +x install.sh && ./install.sh`
4. Follow the prompts
5. See README.md for post-installation steps

### What Gets Installed
- Homebrew package manager
- WezTerm terminal with custom config
- Zsh with Powerlevel10k theme
- Neovim with comprehensive plugins
- Python (pyenv), Flutter (fvm), Node.js, Go, Ruby
- VS Code, Docker, Terraform, Google Cloud SDK
- Optional: Lightning-core project setup

## 📋 For Wiki Upload

### Structure for Wiki
```
Development Environment Setup/
├── README.md (main guide)
├── Installation Files/
│   ├── install.sh
│   ├── bootstrap.sh
│   ├── zshrc
│   ├── p10k.zsh
│   ├── wezterm.lua
│   ├── gitconfig
│   └── config/ (Neovim configuration)
├── Quick Reference/
│   └── QUICK_REFERENCE.md
└── Troubleshooting/
    └── TROUBLESHOOTING.md
```

### Upload Instructions
1. Create main page from README.md
2. Upload all files to a downloadable package/folder
3. Link to QUICK_REFERENCE.md and TROUBLESHOOTING.md as separate pages
4. Ensure files maintain executable permissions when downloaded

## 🔧 Customization Notes

### Git Configuration
The `gitconfig` file contains placeholders that users must customize:
- `<<First Last>>` - Replace with actual name
- `<<Email>>` - Replace with company email
- `<<Short Name>>` - Replace with username
- `<<Your Email>>` - Replace with Bitbucket email

### SSH Keys
The scripts provide guidance for SSH key generation but users must:
- Generate keys with appropriate naming
- Add public keys to Bitbucket/GitHub accounts
- Configure SSH agent

### Company-Specific
Update these references for your organization:
- Bitbucket repository URLs
- Docker registry URLs  
- Company-specific tools or configurations
- Internal documentation links

## ✅ Verification

After setup, users should have:
- Modern terminal with transparency and vim-style navigation
- Intelligent shell with autocompletion and syntax highlighting  
- Full-featured code editor with LSP support
- Complete language toolchain for major languages
- Professional Git workflow with helpful aliases
- Ready-to-use project environment

## 📞 Support

Direct users to:
- TROUBLESHOOTING.md for common issues
- Team documentation for project-specific help
- Development team channels for assistance
- System administrators for enterprise tool issues
