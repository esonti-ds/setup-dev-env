# Quick Reference Guide

## Installation Commands

```bash
# Make executable and run
chmod +x install.sh && ./install.sh

# Or run bootstrap directly
chmod +x bootstrap.sh && ./bootstrap.sh
```

## Essential Commands

### Terminal (WezTerm)
- Split horizontal: `Alt + |`
- Split vertical: `Alt + -`
- Navigate panes: `Alt + h/j/k/l`
- New tab: `Cmd + t`
- Switch tabs: `Cmd + Shift + h/l`

### Neovim
- Open file explorer: `Space + ee`
- Find files: `Space + ff`
- Live grep: `Space + fs`
- Git status: `Space + lg`
- Go to definition: `gd`
- Show references: `gr`
- Code actions: `Space + ca`

### Shell
- Smart cd: `z <directory>`
- Git status: `git s`
- Git log graph: `git lg`
- Add all & commit: `git cam "message"`

### Version Management
- Python versions: `pyenv versions`
- Flutter versions: `fvm list`
- Switch Flutter: `fvm use 3.27.4`

## Project Setup

### Lightning-Core
```bash
cd ~/Code/lightning-core
./utils/set_environment.sh d2
cd apps/lightning
flutter run -d chrome --web-port 8080
```

### Authentication
```bash
gcloud auth login
gcloud auth application-default login
docker login artifactory.dentsplysirona.com
```

## Troubleshooting

### Common Fixes
- Restart terminal: `source ~/.zshrc`
- Update Neovim plugins: `:Lazy sync`
- Check health: `:checkhealth`
- Flutter doctor: `flutter doctor`
- Reset pyenv: `pyenv rehash`

### File Locations
- Zsh config: `~/.zshrc`
- Neovim config: `~/.config/nvim/`
- Git config: `~/.gitconfig`
- Terminal config: `~/.wezterm.lua`
