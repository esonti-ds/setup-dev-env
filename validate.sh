#!/bin/bash

# Validation script to check if the development environment is properly set up
# Run this after installation to verify everything is working correctly

echo "🔍 Development Environment Validation"
echo "====================================="
echo

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

success_count=0
total_checks=0

check_command() {
    local name="$1"
    local command="$2"
    local expected="$3"
    
    total_checks=$((total_checks + 1))
    echo -n "Checking $name... "
    
    if command -v "$command" &> /dev/null; then
        echo -e "${GREEN}✓ Found${NC}"
        success_count=$((success_count + 1))
        if [[ -n "$expected" ]]; then
            echo "  └─ Version: $($command --version 2>/dev/null | head -1)"
        fi
    else
        echo -e "${RED}✗ Missing${NC}"
    fi
}

check_file() {
    local name="$1"
    local file="$2"
    
    total_checks=$((total_checks + 1))
    echo -n "Checking $name... "
    
    if [[ -f "$file" ]]; then
        echo -e "${GREEN}✓ Found${NC}"
        success_count=$((success_count + 1))
    else
        echo -e "${RED}✗ Missing${NC}"
    fi
}

check_directory() {
    local name="$1"
    local dir="$2"
    
    total_checks=$((total_checks + 1))
    echo -n "Checking $name... "
    
    if [[ -d "$dir" ]]; then
        echo -e "${GREEN}✓ Found${NC}"
        success_count=$((success_count + 1))
    else
        echo -e "${RED}✗ Missing${NC}"
    fi
}

echo "📦 Core Tools"
echo "─────────────"
check_command "Homebrew" "brew"
check_command "Git" "git"
check_command "Curl" "curl"
check_command "Wget" "wget"
check_command "Make" "make"
check_command "CMake" "cmake"
echo

echo "🖥️  Terminal & Shell"
echo "──────────────────"
check_command "WezTerm" "wezterm"
check_command "Zoxide" "zoxide"
check_file "Zsh config" "$HOME/.zshrc"
check_file "P10k config" "$HOME/.p10k.zsh"
check_file "WezTerm config" "$HOME/.wezterm.lua"
echo

echo "📝 Development Tools"
echo "──────────────────"
check_command "Neovim" "nvim"
check_command "Visual Studio Code" "code"

# Special check for Docker (can be installed via Homebrew cask or manually)
total_checks=$((total_checks + 1))
echo -n "Checking Docker... "
if command -v docker &> /dev/null; then
    echo -e "${GREEN}✓ Found${NC}"
    success_count=$((success_count + 1))
    echo "  └─ Version: $(docker --version 2>/dev/null | head -1)"
elif [[ -d "/Applications/Docker.app" ]]; then
    echo -e "${GREEN}✓ Found (App installed)${NC}"
    success_count=$((success_count + 1))
    echo "  └─ Location: /Applications/Docker.app"
else
    echo -e "${RED}✗ Missing${NC}"
fi

check_command "Terraform" "terraform"
check_command "Git Credential Manager" "git-credential-manager"
check_directory "Neovim config" "$HOME/.config/nvim"
check_file "Git config" "$HOME/.gitconfig"
echo

echo "🐍 Language Runtimes"
echo "───────────────────"
check_command "Python" "python"
check_command "pyenv" "pyenv"
check_command "Node.js" "node"
check_command "npm" "npm"
check_command "Go" "go"
check_command "Ruby" "ruby"
check_command "fvm" "fvm"

# Check Dart and Flutter via fvm
total_checks=$((total_checks + 1))
echo -n "Checking Dart (via fvm)... "
if command -v fvm &> /dev/null && fvm dart --version &> /dev/null; then
    echo -e "${GREEN}✓ Found${NC}"
    success_count=$((success_count + 1))
    echo "  └─ Version: $(fvm dart --version 2>/dev/null | head -1)"
else
    echo -e "${RED}✗ Missing${NC}"
fi

total_checks=$((total_checks + 1))
echo -n "Checking Flutter (via fvm)... "
if command -v fvm &> /dev/null && fvm flutter --version &> /dev/null; then
    echo -e "${GREEN}✓ Found${NC}"
    success_count=$((success_count + 1))
    echo "  └─ Version: $(fvm flutter --version 2>/dev/null | head -1)"
else
    echo -e "${RED}✗ Missing${NC}"
fi
echo

echo "☁️  Cloud Tools"
echo "─────────────"
check_command "gcloud" "gcloud"
check_command "GKE auth plugin" "gke-gcloud-auth-plugin"
echo

echo "🔧 Protocol Buffers"
echo "──────────────────"
check_command "protoc" "protoc"
check_command "protoc-gen-go" "protoc-gen-go"
check_command "protoc-gen-go-grpc" "protoc-gen-go-grpc"
echo

# Check environment variables
echo "🌍 Environment Variables"
echo "──────────────────────"
total_checks=$((total_checks + 1))
if [[ -n "$GOPATH" ]]; then
    echo -e "GOPATH... ${GREEN}✓ Set${NC} ($GOPATH)"
    success_count=$((success_count + 1))
else
    echo -e "GOPATH... ${RED}✗ Not set${NC}"
fi

total_checks=$((total_checks + 1))
if [[ -n "$PYENV_ROOT" ]]; then
    echo -e "PYENV_ROOT... ${GREEN}✓ Set${NC} ($PYENV_ROOT)"
    success_count=$((success_count + 1))
else
    echo -e "PYENV_ROOT... ${RED}✗ Not set${NC}"
fi

total_checks=$((total_checks + 1))
if [[ "$EDITOR" == "nvim" ]]; then
    echo -e "EDITOR... ${GREEN}✓ Set to nvim${NC}"
    success_count=$((success_count + 1))
else
    echo -e "EDITOR... ${YELLOW}⚠ Not set to nvim${NC} (current: $EDITOR)"
fi
echo

# Check code volume
echo "💾 Code Storage"
echo "─────────────"
total_checks=$((total_checks + 1))
if [[ -d "/Volumes/Code" ]]; then
    echo -e "APFS Code Volume... ${GREEN}✓ Mounted${NC} (/Volumes/Code)"
    success_count=$((success_count + 1))
    
    # Check if it's writable
    total_checks=$((total_checks + 1))
    if [[ -w "/Volumes/Code" ]]; then
        echo -e "Code Volume Writable... ${GREEN}✓ Yes${NC}"
        success_count=$((success_count + 1))
    else
        echo -e "Code Volume Writable... ${RED}✗ No write access${NC}"
    fi
else
    echo -e "APFS Code Volume... ${RED}✗ Not mounted${NC} (/Volumes/Code)"
    echo "  └─ Create APFS volume for code repositories"
fi
echo

# Check optional project
echo "🚀 Project Setup (Optional)"
echo "─────────────────────────"
check_directory "Lightning-core project" "/Volumes/Code/lightning-core"
check_directory "SSH keys directory" "/Volumes/Code/access"
echo

# Summary
echo "📊 Summary"
echo "─────────"
percentage=$((success_count * 100 / total_checks))

if [[ $percentage -ge 90 ]]; then
    echo -e "${GREEN}Excellent!${NC} $success_count/$total_checks checks passed ($percentage%)"
    echo "Your development environment is fully set up! 🎉"
elif [[ $percentage -ge 70 ]]; then
    echo -e "${YELLOW}Good!${NC} $success_count/$total_checks checks passed ($percentage%)"
    echo "Most components are working. Check the failed items above."
else
    echo -e "${RED}Needs attention${NC} $success_count/$total_checks checks passed ($percentage%)"
    echo "Several components are missing. Consider re-running the installer."
fi

echo
echo "🔧 Next Steps"
echo "────────────"

if [[ $percentage -lt 100 ]]; then
    echo "• Re-run the installer for missing components: ./install.sh"
    echo "• Check TROUBLESHOOTING.md for specific issues"
    echo "• Restart your terminal: source ~/.zshrc"
    if [[ ! -d "/Volumes/Code" ]]; then
        echo "• Create APFS Code volume: Disk Utility → Add APFS Volume → Name: 'Code'"
    fi
fi

echo "• Configure Powerlevel10k theme: p10k configure"
echo "• Set up Git credentials: git config --global user.name/email"
echo "• Initialize Google Cloud: gcloud init"
echo "• Check Neovim health: nvim +checkhealth"
echo "• Verify Flutter setup: fvm flutter doctor"

if [[ -d "/Volumes/Code/lightning-core" ]]; then
    echo "• Set up project authentication (see README.md)"
fi

echo
echo "📚 For help, see:"
echo "• README.md - Complete guide"
echo "• QUICK_REFERENCE.md - Essential commands"
echo "• TROUBLESHOOTING.md - Common solutions"
