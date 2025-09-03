# macOS Developer Environment Setup

This guide provides a complete, automated setup for a modern macOS development environment. Perfect for new developers joining the team or setting up a fresh machine.

## 🎯 What You'll Get

### Core Development Environment
- **Terminal**: WezTerm with custom configuration and transparency
- **Shell**: Zsh with Powerlevel10k theme, autosuggestions, and syntax highlighting
- **Editor**: Neovim with comprehensive plugin ecosystem (LSP, Treesitter, Telescope, etc.)
- **Package Management**: Homebrew for macOS packages
- **Version Control**: Git with extensive aliases and enhanced diff viewing

### Language & Runtime Management
- **Python**: pyenv for version management (3.9.23, 3.13.5)
- **Node.js**: Latest LTS version
- **Go**: Latest version with protocol buffer tools
- **Ruby**: Latest version with CocoaPods
- **Flutter**: fvm for version management (3.27.4, 3.29.0)
- **Dart**: With CLI completion and protoc plugin

### Development Tools
- **VS Code**: Popular code editor
- **Docker Desktop**: Containerization platform
- **Terraform**: Infrastructure as code
- **Google Cloud SDK**: GCP CLI tools with GKE auth plugin
- **Protocol Buffers**: Complete toolchain for gRPC development

### Project Setup (Optional)
- **Lightning-Core**: Automated setup of the main Flutter project
- **SSH Configuration**: Guided setup for Bitbucket access
- **Build Pipeline**: Protocol buffer generation and Flutter builds

## 🚀 Quick Start

### Prerequisites
- macOS 12+ (tested on Apple Silicon and Intel Macs)
- Internet connection
- Administrative privileges on your machine
- **APFS Volume**: Create a dedicated APFS volume named "Code" mounted at `/Volumes/Code` for code repositories

#### Setting Up the Code Volume
1. Open **Disk Utility** (Applications → Utilities → Disk Utility)
2. Select your main disk (usually "Macintosh HD")
3. Click the **"+"** button to add a new APFS volume
4. Name the volume **"Code"**
5. Set size as needed (recommend 100GB+ for development projects)
6. Ensure it mounts at `/Volumes/Code`

### Installation Steps

1. **Download the setup files** (from your wiki or shared location)
2. **Open Terminal** (Applications → Utilities → Terminal)
3. **Navigate to the downloaded folder**:
   ```bash
   cd ~/Downloads/setup-dev-env  # Adjust path as needed
   ```
4. **Make the script executable**:
   ```bash
   chmod +x bootstrap.sh
   ```
5. **Run the setup**:
   ```bash
   ./bootstrap.sh
   ```

The script will guide you through the entire setup process with clear prompts and status messages.

## 📋 Setup Process

### Automated Steps
The bootstrap script will automatically:

1. **Install Homebrew** - macOS package manager
2. **Install Essential Tools** - Git, curl, wget, cmake, make, etc.
3. **Setup Terminal** - WezTerm with custom configuration
4. **Configure Shell** - Zsh with Powerlevel10k theme and plugins
5. **Install Development Tools** - Languages, runtimes, and IDEs
6. **Setup Neovim** - Complete plugin ecosystem with LSP support
7. **Configure Environment** - PATH, aliases, and shell integrations
8. **Link Configuration Files** - All dotfiles properly symlinked

### Interactive Prompts
You'll be asked about:
- **Lightning-Core Project**: Whether to clone and set up the main project
- **SSH Keys**: Guidance for setting up Bitbucket access
- **Flutter App**: Whether to build and run the app after setup

## 🔧 Post-Installation

### Required Steps
After the script completes, you'll need to:

1. **Restart your terminal** or run:
   ```bash
   source ~/.zshrc
   ```

2. **Configure Powerlevel10k theme**:
   ```bash
   p10k configure
   ```

3. **Set up Git credentials**:
   ```bash
   git config --global user.name "Your Full Name"
   git config --global user.email "your.email@company.com"
   ```

4. **Initialize Google Cloud SDK**:
   ```bash
   gcloud init
   ```

5. **Verify Neovim setup**:
   ```bash
   nvim
   :checkhealth
   ```

6. **Check Flutter setup**:
   ```bash
   flutter doctor
   ```

### Lightning-Core Project (if enabled)

7. **Set up SSH keys for Bitbucket**:
   ```bash
   mkdir -p ~/Code/access && cd ~/Code/access
   ssh-keygen -t ed25519 -b 4096 -C developer-mac -f developer-bitbucket
   cat developer-bitbucket.pub  # Add this to your Bitbucket account
   eval $(ssh-agent) && ssh-add developer-bitbucket
   ```

8. **Complete authentication**:
   ```bash
   gcloud auth login
   gcloud auth application-default login
   docker login artifactory.dentsplysirona.com
   ```

9. **Work with the project**:
   ```bash
   cd ~/Code/lightning-core
   ./utils/set_environment.sh d2
   cd apps/lightning
   flutter run -d chrome --web-port 8080
   ```

## 🎮 Key Features & Shortcuts

### WezTerm Terminal
- **Create Panes**: `Alt + |` (horizontal), `Alt + -` (vertical)
- **Navigate Panes**: `Alt + h/j/k/l` (vim-style)
- **Create Tabs**: `Cmd + t`
- **Navigate Tabs**: `Cmd + Shift + h/l`
- **Workspaces**: `Ctrl + Shift + [/]` (navigate), `Ctrl + Shift + s` (switcher)

### Neovim Editor
- **Leader Key**: `Space`
- **File Explorer**: `<leader>ee` (toggle), `<leader>ef` (find current file)
- **Fuzzy Finding**: `<leader>ff` (files), `<leader>fs` (live grep), `<leader>fr` (recent)
- **Git Integration**: `<leader>lg` (LazyGit)
- **LSP Features**: `gd` (definition), `gr` (references), `K` (hover), `<leader>ca` (code actions)
- **Diagnostics**: `<leader>xw` (workspace), `<leader>xd` (document)

### Shell Enhancements
- **Better cd**: `z <directory>` (zoxide with fuzzy matching)
- **History**: Up/Down arrows for history search
- **Autosuggestions**: Accept with `→` (right arrow)

### Git Aliases
- **Status**: `git s` or `git sb` (short)
- **Log**: `git l` (oneline) or `git lg` (graph)
- **Add & Commit**: `git cam "message"` (add all + commit)
- **Push**: `git ps` (push), `git psu` (push -u), `git psf` (force push)

## 🔍 Troubleshooting

### Common Issues

**Homebrew Installation**
- Ensure you have admin privileges
- Check internet connection
- For Apple Silicon Macs, verify `/opt/homebrew/bin/brew` exists

**Neovim Plugins**
- Run `:checkhealth` in Neovim
- Update plugins with `:Lazy sync`
- Check that all LSP servers are installed via `:Mason`

**Python/pyenv Issues**
- Verify pyenv is in PATH: `which pyenv`
- Check versions: `pyenv versions`
- Reinstall if needed: `pyenv install 3.13.5`

**Flutter/fvm Issues**
- Check installation: `fvm --version`
- List versions: `fvm list`
- Set global version: `fvm global 3.27.4`

**Lightning-Core Project**
- Ensure SSH keys are added to Bitbucket
- Verify repository access
- Complete all authentication steps (gcloud, docker)

### Getting Help
- Check the setup logs for error messages
- Run health checks for individual tools
- Consult team documentation or ask for assistance

## 📁 Configuration Files

The setup includes these key configuration files:

- **`.zshrc`** - Shell configuration with all PATH exports and aliases
- **`.p10k.zsh`** - Powerlevel10k theme configuration
- **`.wezterm.lua`** - Terminal configuration with keybindings and themes
- **`.gitconfig`** - Git configuration with aliases and diff tools
- **`~/.config/nvim/`** - Complete Neovim configuration with plugins

All files are automatically linked and ready to use after setup.

## 🎉 Success!

Once setup is complete, you'll have a fully configured development environment that includes:

✓ Modern terminal with transparency and advanced features  
✓ Powerful shell with intelligent autocompletion  
✓ Feature-rich code editor with LSP support  
✓ Complete language toolchain for Python, Node.js, Go, Flutter  
✓ Professional Git workflow with helpful aliases  
✓ Ready-to-use project environment  

Welcome to your new development setup! 🚀
