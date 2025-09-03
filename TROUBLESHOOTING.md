# Troubleshooting Guide

## Installation Issues

### Homebrew Problems
**Error: Permission denied**
```bash
# Fix permissions
sudo chown -R $(whoami) /opt/homebrew
```

**Error: Command line tools not installed**
```bash
# Install Xcode command line tools
xcode-select --install
```

**Error: Homebrew not in PATH**
```bash
# Add to shell profile
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
source ~/.zprofile
```

### Python/pyenv Issues
**Error: Python version not found**
```bash
# Update pyenv and try again
brew upgrade pyenv
pyenv install --list | grep 3.13
pyenv install 3.13.5
```

**Error: pyenv command not found**
```bash
# Add to PATH manually
export PATH="$HOME/.pyenv/bin:$PATH"
eval "$(pyenv init --path)"
eval "$(pyenv init -)"
```

### Flutter/fvm Issues
**Error: fvm command not found**
```bash
# Reinstall fvm
brew uninstall fvm
brew install fvm
```

**Error: Flutter not found**
```bash
# Check fvm installation
fvm list
fvm global 3.27.4
export PATH="$HOME/fvm/default/bin:$PATH"
```

### Neovim Problems
**Error: Plugins not loading**
```bash
# Reset Neovim configuration
rm -rf ~/.local/share/nvim
nvim --headless "+Lazy! sync" +qa
```

**Error: LSP not working**
```bash
# Check Mason installations
nvim
:Mason
# Install missing language servers
```

**Error: Treesitter highlighting broken**
```bash
# Update parsers
nvim
:TSUpdate
```

## Runtime Issues

### Terminal Problems
**WezTerm not starting**
```bash
# Reset configuration
mv ~/.wezterm.lua ~/.wezterm.lua.backup
# Run installer again
```

**Fonts not displaying correctly**
```bash
# Install Nerd Font manually
brew install --cask font-meslo-lg-nerd-font
# Restart terminal
```

### Git Issues
**SSH key problems**
```bash
# Generate new SSH key
ssh-keygen -t ed25519 -C "your.email@company.com"
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
# Add public key to Bitbucket/GitHub
```

**Git credentials not working**
```bash
# Clear and reset credentials
git config --global --unset credential.helper
git config --global credential.helper store
```

**Bitbucket OAuth Client ID error**
```bash
# Configure Git Credential Manager for Bitbucket
git config --global credential.bitbucketAuthModes Basic
# Alternative: Use SSH instead of HTTPS for Bitbucket
git config --global url."git@bitbucket.dentsplysirona.com:".insteadOf "https://bitbucket.dentsplysirona.com/"
```

### Project-Specific Issues

#### Lightning-Core
**Clone fails**
- Verify SSH key is added to Bitbucket
- Check repository access permissions
- Try HTTPS clone as fallback

**Build errors**
```bash
# Clean and rebuild
cd ~/Code/lightning-core
make clean
make init-project
make generate-all-rpcs
```

**Flutter app won't run**
```bash
# Check Flutter setup
flutter doctor
fvm use 3.27.4
flutter clean
flutter pub get
```

**Protocol buffer errors**
```bash
# Reinstall protoc tools
go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest
```

## Environment Reset

### Complete Reset
If everything is broken, start fresh:

```bash
# Backup current setup
mv ~/.zshrc ~/.zshrc.backup
mv ~/.config/nvim ~/.config/nvim.backup

# Remove installed tools (optional)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/uninstall.sh)"

# Run installer again
./install.sh
```

### Partial Reset
Reset just configuration files:

```bash
# Backup and relink configs
cd setup-dev-env
./bootstrap.sh  # Will backup existing files
```

## Getting Help

### Check System Status
```bash
# Verify installations
brew doctor
pyenv doctor
flutter doctor
nvim --version
```

### Log Files
- Homebrew: `/opt/homebrew/var/log/`
- Neovim: `~/.local/state/nvim/log/`
- Terminal output during installation

### Health Checks
```bash
# Neovim health
nvim -c ':checkhealth'

# Python environment
pyenv versions
python --version
pip --version

# Flutter environment
fvm list
flutter --version
dart --version
```

### Common Solutions
1. **Restart terminal** after any PATH changes
2. **Source configuration** manually: `source ~/.zshrc`
3. **Check permissions** on directories
4. **Update tools** to latest versions
5. **Clear caches** if behavior is inconsistent

### Support Contacts
- Internal team documentation
- Development team Slack/Teams channels
- System administrator for enterprise tools
