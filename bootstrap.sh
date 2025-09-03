#!/bin/bash

# macOS Developer Environment Bootstrap Script
# This script sets up a complete development environment for macOS with:
# - Homebrew package management
# - WezTerm terminal with custom configuration
# - Powerlevel10k theme with zsh enhancements
# - Neovim with comprehensive plugin configuration
# - pyenv for Python version management
# - fvm for Flutter version management
# - Essential development tools

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Logging functions
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if running on macOS
if [[ "$(uname)" != "Darwin" ]]; then
    log_error "This script is designed for macOS only"
    exit 1
fi

log_info "Starting macOS Developer Environment Bootstrap..."

# Get the directory where this script is located
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
log_info "Dotfiles directory: $DOTFILES_DIR"

# Pre-flight checks
log_info "Performing pre-flight checks..."

# Check for problematic private taps that might cause authentication issues
if command -v brew &> /dev/null && brew tap 2>/dev/null | grep -q "dentsplysirona\|private\|enterprise"; then
    log_warning "Detected private Homebrew taps that may require authentication"
    log_info "If you encounter authentication errors, they will be handled gracefully"
fi

# Check internet connectivity
if ! ping -c 1 google.com &> /dev/null; then
    log_warning "No internet connection detected - some installations may fail"
fi

# ============================================================================
# 1. INSTALL HOMEBREW
# ============================================================================
log_info "Setting up Homebrew package manager..."

if ! command -v brew &> /dev/null; then
    log_info "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    
    # Add Homebrew to PATH for Apple Silicon Macs
    if [[ -f "/opt/homebrew/bin/brew" ]] && ! grep -q "/opt/homebrew/bin/brew" ~/.zprofile 2>/dev/null; then
        echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
else
    log_success "Homebrew already installed"
fi

# Update Homebrew
log_info "Updating Homebrew..."
if ! brew update 2>/dev/null; then
    log_warning "Homebrew update failed - this may be due to authentication issues with private taps"
    log_info "Continuing with installation using existing package information..."
fi

# ============================================================================
# 2. INSTALL ESSENTIAL TOOLS
# ============================================================================
log_info "Installing essential development tools..."

# Essential tools
BREW_PACKAGES=(
    "git"
    "curl"
    "wget"
    "openssh"
    "cmake"
    "make"
    "protobuf"
    "go"
    "node"
    "ruby"
    "zoxide"
    "pyenv"
    "pyenv-virtualenv"
)

for package in "${BREW_PACKAGES[@]}"; do
    if brew list "$package" &>/dev/null; then
        log_success "$package already installed"
    else
        log_info "Installing $package..."
        brew install "$package"
    fi
done

# ============================================================================
# 3. INSTALL WEZTERM
# ============================================================================
log_info "Installing WezTerm..."

if brew list --cask wezterm &>/dev/null; then
    log_success "WezTerm already installed"
else
    log_info "Installing WezTerm via Homebrew cask..."
    brew install --cask wezterm
fi

# ============================================================================
# 4. INSTALL ZSH ENHANCEMENTS
# ============================================================================
log_info "Setting up Zsh enhancements..."

# Install Powerlevel10k theme
if brew list powerlevel10k &>/dev/null; then
    log_success "Powerlevel10k already installed"
else
    log_info "Installing Powerlevel10k..."
    brew install powerlevel10k
fi

# Install zsh plugins
ZSH_PLUGINS=(
    "zsh-autosuggestions"
    "zsh-syntax-highlighting"
)

for plugin in "${ZSH_PLUGINS[@]}"; do
    if brew list "$plugin" &>/dev/null; then
        log_success "$plugin already installed"
    else
        log_info "Installing $plugin..."
        brew install "$plugin"
    fi
done

# ============================================================================
# 5. INSTALL GOOGLE CLOUD SDK
# ============================================================================
log_info "Installing Google Cloud SDK..."

if brew list --cask google-cloud-sdk &>/dev/null; then
    log_success "Google Cloud SDK already installed"
else
    log_info "Installing Google Cloud SDK..."
    brew install --cask google-cloud-sdk
fi

# ============================================================================
# 6. INSTALL NEOVIM
# ============================================================================
log_info "Installing Neovim..."

if brew list neovim &>/dev/null; then
    log_success "Neovim already installed"
else
    log_info "Installing Neovim..."
    brew install neovim
fi

# Install MesloLGS Nerd Font for WezTerm
log_info "Installing MesloLGS Nerd Font..."
if brew list --cask font-meslo-lg-nerd-font &>/dev/null; then
    log_success "MesloLGS Nerd Font already installed"
else
    brew tap homebrew/cask-fonts
    brew install --cask font-meslo-lg-nerd-font
fi

# ============================================================================
# 7. SETUP CONFIGURATION FILES
# ============================================================================
log_info "Setting up configuration files..."

# Backup existing configurations
backup_and_link() {
    local source_file="$1"
    local target_file="$2"
    
    if [[ -f "$target_file" ]] && [[ ! -L "$target_file" ]]; then
        log_warning "Backing up existing $target_file to ${target_file}.backup"
        mv "$target_file" "${target_file}.backup"
    fi
    
    if [[ ! -L "$target_file" ]]; then
        log_info "Linking $source_file to $target_file"
        ln -sf "$source_file" "$target_file"
    else
        log_success "$target_file already linked"
    fi
}

# Create necessary directories
mkdir -p ~/.config/nvim
mkdir -p ~/.config/nvim/lua/dscoredeveloper

# Link configuration files
backup_and_link "$DOTFILES_DIR/zshrc" "$HOME/.zshrc"
backup_and_link "$DOTFILES_DIR/p10k.zsh" "$HOME/.p10k.zsh"
backup_and_link "$DOTFILES_DIR/wezterm.lua" "$HOME/.wezterm.lua"

# Handle gitconfig with placeholder replacement
log_info "Setting up Git configuration..."
if [[ -f "$DOTFILES_DIR/gitconfig" ]]; then
    # Check if gitconfig contains placeholders
    if grep -q "<<.*>>" "$DOTFILES_DIR/gitconfig"; then
        log_info "Git configuration contains placeholders. Please provide your details:"
        echo
        
        # Prompt for user details
        read -p "Enter your full name (e.g., John Doe): " git_name
        read -p "Enter your email address: " git_email
        read -p "Enter your username/short name: " git_username
        
        # Create a personalized gitconfig
        log_info "Creating personalized Git configuration..."
        cp "$DOTFILES_DIR/gitconfig" "$HOME/.gitconfig.temp"
        
        # Replace placeholders with actual values
        sed -i '' "s/<<First Last>>/$git_name/g" "$HOME/.gitconfig.temp"
        sed -i '' "s/<<Email>>/$git_email/g" "$HOME/.gitconfig.temp"
        sed -i '' "s/<<Short Name>>/$git_username/g" "$HOME/.gitconfig.temp"
        sed -i '' "s/<<Your Email>>/$git_email/g" "$HOME/.gitconfig.temp"
        
        # Backup existing gitconfig if it exists and isn't a symlink
        if [[ -f "$HOME/.gitconfig" ]] && [[ ! -L "$HOME/.gitconfig" ]]; then
            log_warning "Backing up existing $HOME/.gitconfig to $HOME/.gitconfig.backup"
            mv "$HOME/.gitconfig" "$HOME/.gitconfig.backup"
        fi
        
        # Move the personalized config to the final location
        mv "$HOME/.gitconfig.temp" "$HOME/.gitconfig"
        log_success "Git configuration set up with your personal details"
    else
        # No placeholders, just link normally
        backup_and_link "$DOTFILES_DIR/gitconfig" "$HOME/.gitconfig"
    fi
else
    log_warning "gitconfig file not found in $DOTFILES_DIR"
fi

# Link Neovim configuration
if [[ -d "$DOTFILES_DIR/config/nvim" ]]; then
    backup_and_link "$DOTFILES_DIR/config/nvim/init.lua" "$HOME/.config/nvim/init.lua"
    backup_and_link "$DOTFILES_DIR/config/nvim/lazy-lock.json" "$HOME/.config/nvim/lazy-lock.json"
    
    # Link lua directory
    if [[ -d "$HOME/.config/nvim/lua/dscoredeveloper" ]] && [[ ! -L "$HOME/.config/nvim/lua/dscoredeveloper" ]]; then
        rm -rf "$HOME/.config/nvim/lua/dscoredeveloper"
    fi
    backup_and_link "$DOTFILES_DIR/config/nvim/lua/dscoredeveloper" "$HOME/.config/nvim/lua/dscoredeveloper"
    
    # Link after directory for treesitter text objects
    mkdir -p ~/.config/nvim/after
    if [[ -d "$DOTFILES_DIR/config/nvim/after" ]]; then
        backup_and_link "$DOTFILES_DIR/config/nvim/after" "$HOME/.config/nvim/after"
    fi
fi

# ============================================================================
# 8. SETUP PYTHON ENVIRONMENT
# ============================================================================
log_info "Setting up Python environment with pyenv..."

# Add pyenv to shell if not already present
if ! grep -q 'pyenv init' ~/.zshrc 2>/dev/null; then
    log_info "Adding pyenv initialization to .zshrc..."
    cat >> ~/.zshrc << 'EOF'

# pyenv configuration
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"
eval "$(pyenv init --path)"
if command -v pyenv 1>/dev/null 2>&1; then
  eval "$(pyenv init -)"
fi
eval "$(pyenv virtualenv-init -)"
EOF
fi

# Source the updated .zshrc to get pyenv in current session
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"
eval "$(pyenv init --path)"
if command -v pyenv 1>/dev/null 2>&1; then
  eval "$(pyenv init -)"
fi
eval "$(pyenv virtualenv-init -)"

# Install Python versions
log_info "Installing Python versions..."
PYTHON_VERSIONS=("3.9.23" "3.13.5")

for version in "${PYTHON_VERSIONS[@]}"; do
    if pyenv versions | grep -q "$version"; then
        log_success "Python $version already installed"
    else
        log_info "Installing Python $version..."
        pyenv install "$version"
    fi
done

# Set global Python version
log_info "Setting global Python version to 3.13.5..."
pyenv global 3.13.5

# ============================================================================
# 9. SETUP FLUTTER ENVIRONMENT
# ============================================================================
log_info "Setting up Flutter environment with fvm..."

# Add fvm tap and install fvm
log_info "Adding fvm tap and installing fvm..."
brew tap leoafarias/fvm || true

# Install fvm
if brew list fvm &>/dev/null; then
    log_success "fvm already installed"
else
    log_info "Installing fvm..."
    brew install fvm
fi

# Install specific Flutter versions
log_info "Installing Flutter versions via fvm..."
FLUTTER_VERSIONS=("3.27.4" "3.29.0")

for version in "${FLUTTER_VERSIONS[@]}"; do
    if fvm list | grep -q "$version"; then
        log_success "Flutter $version already installed"
    else
        log_info "Installing Flutter $version..."
        fvm install "$version"
    fi
done

# Set global Flutter version
log_info "Setting global Flutter version to 3.27.4..."
fvm global 3.27.4

# ============================================================================
# 10. SETUP DEVELOPMENT TOOLS
# ============================================================================
log_info "Installing additional development tools..."

# Install Visual Studio Code
if brew list --cask visual-studio-code &>/dev/null; then
    log_success "Visual Studio Code already installed"
else
    log_info "Installing Visual Studio Code..."
    brew install --cask visual-studio-code
fi

# Install Terraform
if brew list terraform &>/dev/null; then
    log_success "Terraform already installed"
else
    log_info "Installing Terraform..."
    brew install terraform
fi

# Install Docker Desktop
if brew list --cask docker &>/dev/null; then
    log_success "Docker Desktop already installed via Homebrew"
elif [[ -d "/Applications/Docker.app" ]]; then
    log_success "Docker Desktop already installed (manual installation detected)"
else
    log_info "Installing Docker Desktop..."
    brew install --cask docker
fi

# Install Git Credential Manager
if brew list git-credential-manager &>/dev/null; then
    log_success "Git Credential Manager already installed"
else
    log_info "Installing Git Credential Manager..."
    brew install git-credential-manager
fi

# Configure Git Credential Manager immediately after installation
log_info "Configuring Git credential helper..."
git config --global --replace-all credential.helper manager
git config --global credential.bitbucketAuthModes Basic

# Pre-configure credentials for the lightning-core repository
log_info "Setting up credentials for Bitbucket repositories..."
echo
log_warning "The lightning-core project requires access to private Bitbucket repositories."
log_info "We'll configure Git to use the credential manager for bitbucket.dentsplysirona.com"
echo

# Configure Git for the specific Bitbucket domain
git config --global credential.https://bitbucket.dentsplysirona.com.helper manager
git config --global credential.https://bitbucket.dentsplysirona.com.useHttpPath true

# Prompt user to test credential setup
echo
read -p "Would you like to test the credential setup now? This will prompt for your Bitbucket credentials (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    log_info "Testing credential setup with a simple git operation..."
    log_info "You will be prompted for your Bitbucket username and password/token"
    echo
    
    # Create a temporary directory for testing
    TEMP_TEST_DIR=$(mktemp -d)
    cd "$TEMP_TEST_DIR"
    
    # Try to clone a small test or just do a ls-remote to test credentials
    log_info "Testing access to bitbucket.dentsplysirona.com..."
    if git ls-remote https://bitbucket.dentsplysirona.com/lig/lightning-core.git HEAD &>/dev/null; then
        log_success "Credential setup successful! You can access private repositories."
    else
        log_warning "Credential test failed. You may need to set up credentials manually later."
        log_info "When prompted during project setup, use your Bitbucket username and an app password."
    fi
    
    # Clean up
    cd - > /dev/null
    rm -rf "$TEMP_TEST_DIR"
else
    log_info "Skipping credential test. Credentials will be prompted when needed during project setup."
    log_info "Make sure you have your Bitbucket username and app password ready."
fi

# ============================================================================
# 11. INSTALL GO DEPENDENCIES
# ============================================================================
log_info "Installing Go dependencies..."

# Set up Go environment
export GOPATH="$HOME/go"
export PATH="$GOPATH/bin:$PATH"

# Create Go directories
mkdir -p "$GOPATH/bin"
mkdir -p "$GOPATH/src"
mkdir -p "$GOPATH/pkg"

# Install protocol buffer compilers
log_info "Installing Protocol Buffer Go plugins..."
go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest
go install github.com/grpc-ecosystem/grpc-gateway/v2/protoc-gen-grpc-gateway@latest
go install github.com/grpc-ecosystem/grpc-gateway/v2/protoc-gen-openapiv2@latest

# ============================================================================
# 12. SETUP DART/FLUTTER DEPENDENCIES
# ============================================================================
log_info "Setting up Dart/Flutter dependencies..."

# Install protoc plugin for Dart
if command -v dart &> /dev/null; then
    dart pub global activate protoc_plugin 21.1.2 || log_warning "Failed to activate protoc_plugin - may need manual setup"
else
    log_warning "Dart not found - protoc plugin installation skipped"
fi

# Setup dart completion
if [[ ! -f "$HOME/.dart-cli-completion/zsh-config.zsh" ]] && command -v dart &> /dev/null; then
    log_info "Setting up Dart CLI completion..."
    dart --disable-analytics 2>/dev/null || log_warning "Failed to configure dart analytics"
    # The completion setup will be handled by the first run of dart command
fi

# ============================================================================
# 13. FINAL SETUP STEPS
# ============================================================================
log_info "Performing final setup steps..."

# Install GKE auth plugin
if ! command -v gke-gcloud-auth-plugin &> /dev/null; then
    if command -v gcloud &> /dev/null; then
        log_info "Installing GKE auth plugin..."
        gcloud components install gke-gcloud-auth-plugin --quiet || log_warning "GKE auth plugin installation failed - run manually later"
    else
        log_warning "gcloud not found - GKE auth plugin installation skipped"
    fi
fi

# Set up Ruby environment
log_info "Setting up Ruby environment..."
export PATH="/opt/homebrew/opt/ruby/bin:$PATH"
export LDFLAGS="-L/opt/homebrew/opt/ruby/lib"
export CPPFLAGS="-I/opt/homebrew/opt/ruby/include"
export PKG_CONFIG_PATH="/opt/homebrew/opt/ruby/lib/pkgconfig"

# Install CocoaPods
if ! command -v pod &> /dev/null; then
    log_info "Installing CocoaPods..."
    if ! gem install cocoapods 2>/dev/null; then
        log_info "Trying CocoaPods installation with sudo..."
        sudo gem install cocoapods || log_warning "CocoaPods installation failed - install manually if needed"
    fi
fi

# ============================================================================
# 14. NEOVIM PLUGIN SETUP
# ============================================================================
log_info "Setting up Neovim plugins..."

# Install Lazy.nvim and plugins
log_info "Installing Neovim plugins via Lazy.nvim..."
nvim --headless "+Lazy! sync" +qa 2>/dev/null || log_warning "Neovim plugin installation may need manual intervention"

# ============================================================================
# 15. UPDATE SHELL ENVIRONMENT
# ============================================================================
log_info "Updating shell environment..."

# Update PATH in zshrc if needed
if ! grep -q 'Additional PATH exports' ~/.zshrc 2>/dev/null; then
    log_info "Adding additional PATH exports to .zshrc..."
    cat >> ~/.zshrc << 'EOF'

# Additional PATH exports
export PATH="/opt/homebrew/opt/ruby/bin:$PATH"
export PATH="$(go env GOPATH)/bin:$PATH"
export PATH="$HOME/fvm/versions/:$PATH"
export PATH="/opt/homebrew/opt/make/libexec/gnubin:$PATH"
export PATH="$HOME/.pub-cache/bin:$PATH"

# Environment variables
export GOPATH="$HOME/go"
export EDITOR=nvim
export VISUAL=nvim

# Google Cloud SDK
source "$(brew --prefix)/share/google-cloud-sdk/path.zsh.inc"

# zoxide (better cd)
eval "$(zoxide init zsh)"
alias cd="z"

# Dart completion
[[ -f /Users/$USER/.dart-cli-completion/zsh-config.zsh ]] && . /Users/$USER/.dart-cli-completion/zsh-config.zsh || true
EOF
fi

# ============================================================================
# 16. SETUP LIGHTNING-CORE PROJECT (OPTIONAL)
# ============================================================================

setup_lightning_core() {
    log_info "Setting up lightning-core project..."
    
    # Check if Code volume is available
    if [[ ! -d "/Volumes/Code" ]]; then
        log_error "APFS Code volume not found at /Volumes/Code"
        log_info "Please create an APFS volume named 'Code' and mount it at /Volumes/Code"
        log_info "Instructions:"
        log_info "1. Open Disk Utility"
        log_info "2. Select your main disk"
        log_info "3. Click '+' to add APFS volume"
        log_info "4. Name it 'Code' and set mount point to /Volumes/Code"
        return 1
    fi
    
    # Create workspace directory
    WORKSPACE_DIR="/Volumes/Code"
    mkdir -p "$WORKSPACE_DIR"
    cd "$WORKSPACE_DIR"
    
    # Check if lightning-core already exists
    if [[ -d "$WORKSPACE_DIR/lightning-core" ]]; then
        log_success "lightning-core repository already exists"
        cd lightning-core
        git pull || log_warning "Failed to pull latest changes - check your SSH key setup"
    else
        log_info "Cloning lightning-core repository..."
        log_warning "You'll need to set up SSH keys for Bitbucket access first!"
        echo "To set up SSH keys:"
        echo "1. mkdir -p $WORKSPACE_DIR/access && cd $WORKSPACE_DIR/access"
        echo "2. ssh-keygen -t ed25519 -b 4096 -C developer-mac -f developer-bitbucket"
        echo "3. cat developer-bitbucket.pub  # Add this to your Bitbucket account"
        echo "4. eval \$(ssh-agent) && ssh-add developer-bitbucket"
        echo
        read -p "Have you set up SSH keys for Bitbucket? (y/N): " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            git clone ssh://git@bitbucket.dentsplysirona.com/lig/lightning-core.git || {
                log_error "Failed to clone lightning-core repository"
                log_warning "Make sure your SSH keys are properly configured"
                return 1
            }
            cd lightning-core
        else
            log_warning "Skipping lightning-core setup - configure SSH keys manually later"
            return 0
        fi
    fi
    
    # Set up project dependencies
    log_info "Setting up project environment..."
    
    # Configure Go private modules
    go env -w GOPRIVATE="bitbucket.dentsplysirona.com/*"
    
    # Check if credentials are already configured
    log_info "Checking Git credential configuration..."
    if git config --global credential.helper | grep -q "manager"; then
        log_success "Git Credential Manager is configured"
    else
        log_warning "Git Credential Manager not found. Setting it up now..."
        git config --global --replace-all credential.helper manager
        git config --global credential.bitbucketAuthModes Basic
    fi
    
    # Install protocol buffer tools for the project
    log_info "Installing project-specific protocol buffer tools..."
    log_info "This may prompt for Bitbucket credentials if not already cached..."
    echo
    
    # Set Git to allow interactive prompts for this operation
    export GIT_TERMINAL_PROMPT=1
    
    if ! go install bitbucket.dentsplysirona.com/swuxpe/dscore-cli/cli/dscore@cli-0.0.1-alpha2; then
        log_warning "Failed to install dscore CLI - this requires Bitbucket authentication"
        log_info "To resolve this issue:"
        log_info "1. Ensure you have Git Credential Manager configured:"
        log_info "   git config --global credential.helper manager"
        log_info "2. Try the installation manually in an interactive terminal:"
        log_info "   go install bitbucket.dentsplysirona.com/swuxpe/dscore-cli/cli/dscore@cli-0.0.1-alpha2"
        log_info "3. You'll be prompted for your Bitbucket username and app password"
        log_info "4. After successful authentication, re-run this script or continue manually"
        echo
        read -p "Would you like to continue with the rest of the setup? (y/N): " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            log_info "Setup paused. Run the script again after configuring authentication."
            return 1
        fi
    else
        log_success "dscore CLI installed successfully!"
    fi
    
    # Initialize project
    log_info "Initializing project dependencies..."
    if ! make init-project; then
        log_warning "Failed to run make init-project - this may require authentication"
        log_info "Run 'make init-project' manually after setting up authentication"
    fi
    
    # Generate protocol buffers
    log_info "Generating protocol buffers..."
    if ! make generate-all-rpcs; then
        log_warning "Failed to generate RPCs - this may require authentication or dependencies"
        log_info "Run 'make generate-all-rpcs' manually after setting up authentication"
    fi
    
    # Set up Flutter app
    if [[ -d "apps/lightning" ]]; then
        log_info "Setting up Flutter lightning app..."
        cd apps/lightning
        
        # Read Flutter version from pubspec.yaml if available
        FLUTTER_VERSION=""
        if [[ -f "pubspec.yaml" ]]; then
            log_info "Reading Flutter version from pubspec.yaml..."
            # Extract Flutter SDK constraint from pubspec.yaml
            # Look for patterns like 'flutter: ">=3.27.0 <4.0.0"' or 'flutter: ^3.27.0'
            FLUTTER_CONSTRAINT=$(grep -E '^\s*flutter:' pubspec.yaml | grep -o '"[^"]*"' | tr -d '"' || echo "")
            
            if [[ -n "$FLUTTER_CONSTRAINT" ]]; then
                # Extract version number from constraint (handle >=, ^, or exact version)
                # For >= constraints, use the exact minimum version specified
                if [[ "$FLUTTER_CONSTRAINT" =~ \>=([0-9]+\.[0-9]+\.[0-9]+) ]]; then
                    FLUTTER_VERSION="${BASH_REMATCH[1]}"
                    log_info "Found >= constraint, using minimum required version: $FLUTTER_VERSION"
                elif [[ "$FLUTTER_CONSTRAINT" =~ \^([0-9]+\.[0-9]+\.[0-9]+) ]]; then
                    FLUTTER_VERSION="${BASH_REMATCH[1]}"
                    log_info "Found caret constraint, using specified version: $FLUTTER_VERSION"
                elif [[ "$FLUTTER_CONSTRAINT" =~ ^([0-9]+\.[0-9]+\.[0-9]+)$ ]]; then
                    FLUTTER_VERSION="${BASH_REMATCH[1]}"
                    log_info "Found exact version constraint: $FLUTTER_VERSION"
                fi
            fi
            
            # If we couldn't parse from flutter constraint, try SDK constraint in environment section
            if [[ -z "$FLUTTER_VERSION" ]]; then
                SDK_CONSTRAINT=$(grep -A 10 '^environment:' pubspec.yaml | grep -E '^\s*flutter:' | grep -o '"[^"]*"' | tr -d '"' || echo "")
                if [[ -n "$SDK_CONSTRAINT" ]]; then
                    # For >= constraints in environment, use the exact minimum version
                    if [[ "$SDK_CONSTRAINT" =~ \>=([0-9]+\.[0-9]+\.[0-9]+) ]]; then
                        FLUTTER_VERSION="${BASH_REMATCH[1]}"
                        log_info "Found >= SDK constraint, using minimum required version: $FLUTTER_VERSION"
                    elif [[ "$SDK_CONSTRAINT" =~ \^([0-9]+\.[0-9]+\.[0-9]+) ]]; then
                        FLUTTER_VERSION="${BASH_REMATCH[1]}"
                        log_info "Found caret SDK constraint, using specified version: $FLUTTER_VERSION"
                    elif [[ "$SDK_CONSTRAINT" =~ ^([0-9]+\.[0-9]+\.[0-9]+)$ ]]; then
                        FLUTTER_VERSION="${BASH_REMATCH[1]}"
                        log_info "Found exact SDK version: $FLUTTER_VERSION"
                    fi
                fi
            fi
            
            if [[ -n "$FLUTTER_VERSION" ]]; then
                log_success "Parsed Flutter version requirement: $FLUTTER_VERSION"
            else
                log_warning "Could not parse Flutter version from pubspec.yaml, using default 3.27.4"
                FLUTTER_VERSION="3.27.4"
            fi
        else
            log_warning "pubspec.yaml not found, using default Flutter version 3.27.4"
            FLUTTER_VERSION="3.27.4"
        fi
        
        # Ensure the required Flutter version is available via fvm
        log_info "Ensuring Flutter version $FLUTTER_VERSION is available..."
        if ! fvm list 2>/dev/null | grep -q "$FLUTTER_VERSION"; then
            log_info "Flutter $FLUTTER_VERSION not found locally. Installing via fvm..."
            if ! fvm install "$FLUTTER_VERSION"; then
                log_error "Failed to install Flutter $FLUTTER_VERSION via fvm"
                log_warning "Falling back to system Flutter - this may cause compatibility issues"
                # Try to use system flutter
                if ! command -v flutter &> /dev/null; then
                    log_error "System Flutter not found either. Please install Flutter manually."
                    return 1
                fi
            else
                log_success "Successfully installed Flutter $FLUTTER_VERSION via fvm"
            fi
        else
            log_success "Flutter $FLUTTER_VERSION is already available"
        fi
        
        # Set the Flutter version for the project
        if command -v fvm &> /dev/null && fvm list 2>/dev/null | grep -q "$FLUTTER_VERSION"; then
            log_info "Setting Flutter version $FLUTTER_VERSION for the project..."
            if fvm use "$FLUTTER_VERSION"; then
                log_success "Successfully set Flutter version $FLUTTER_VERSION for the project"
                # Verify the version is set correctly
                CURRENT_VERSION=$(fvm flutter --version 2>/dev/null | head -n1 | grep -o '[0-9]\+\.[0-9]\+\.[0-9]\+' | head -n1)
                if [[ "$CURRENT_VERSION" == "$FLUTTER_VERSION" ]]; then
                    log_success "Verified: Flutter $CURRENT_VERSION is active"
                else
                    log_warning "Version mismatch: Expected $FLUTTER_VERSION, got $CURRENT_VERSION"
                fi
            else
                log_warning "Failed to set Flutter version $FLUTTER_VERSION with fvm"
                log_info "Will proceed with available Flutter version"
            fi
        else
            log_warning "Using system Flutter since fvm setup failed"
            if command -v flutter &> /dev/null; then
                SYSTEM_VERSION=$(flutter --version 2>/dev/null | head -n1 | grep -o '[0-9]\+\.[0-9]\+\.[0-9]\+' | head -n1)
                log_info "System Flutter version: $SYSTEM_VERSION"
                if [[ -n "$SYSTEM_VERSION" ]] && [[ "$SYSTEM_VERSION" != "$FLUTTER_VERSION" ]]; then
                    log_warning "System Flutter ($SYSTEM_VERSION) differs from required version ($FLUTTER_VERSION)"
                    log_warning "This may cause compatibility issues"
                fi
            else
                log_error "No Flutter installation found. Please install Flutter manually."
                return 1
            fi
        fi
        
        # Generate Flutter code
        if ! make generate; then
            log_warning "Failed to run make generate for Flutter app"
            log_info "You may need to run this manually after authentication setup"
        fi
        
        # Install Flutter dependencies
        if ! fvm flutter pub get 2>/dev/null && ! flutter pub get; then
            log_warning "Failed to run flutter pub get - dependencies may need manual installation"
        fi
        
        # Build the app (optional)
        read -p "Would you like to build the Flutter app now? (y/N): " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            log_info "Building Flutter app..."
            if ! make build && ! fvm flutter build web 2>/dev/null && ! flutter build web; then
                log_warning "Failed to build Flutter app - build manually later"
            fi
        fi
        
        # Offer to run the app
        read -p "Would you like to run the Flutter app in Chrome? (y/N): " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            log_info "Starting Flutter app in Chrome..."
            log_info "The app will run on http://localhost:8080"
            flutter run -d chrome --web-port 8080 &
            log_success "Flutter app started! Check your browser."
        fi
        
        cd ../..
    fi
    
    log_success "Lightning-core project setup completed!"
    log_info "Project location: $WORKSPACE_DIR/lightning-core"
    echo
    log_info "To work with the project:"
    echo "1. cd $WORKSPACE_DIR/lightning-core"
    echo "2. Configure authentication:"
    echo "   - gcloud auth login"
    echo "   - gcloud auth application-default login"
    echo "   - docker login artifactory.dentsplysirona.com"
    echo "3. Set environment: ./utils/set_environment.sh d2"
    echo "4. Build and run: cd apps/lightning && flutter run -d chrome"
}

# Ask if user wants to set up lightning-core project
echo
read -p "Would you like to set up the lightning-core project? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    setup_lightning_core
else
    log_info "Skipping lightning-core project setup"
fi

# ============================================================================
# COMPLETION MESSAGE
# ============================================================================
log_success "Bootstrap script completed successfully!"

# Quick validation of key components
log_info "Performing post-installation validation..."
validation_issues=0

if ! command -v brew &> /dev/null; then
    log_warning "Homebrew not found in PATH"
    validation_issues=$((validation_issues + 1))
fi

if ! command -v git &> /dev/null; then
    log_warning "Git not found in PATH"
    validation_issues=$((validation_issues + 1))
fi

if ! command -v nvim &> /dev/null; then
    log_warning "Neovim not found in PATH"
    validation_issues=$((validation_issues + 1))
fi

if ! command -v pyenv &> /dev/null; then
    log_warning "pyenv not found in PATH"
    validation_issues=$((validation_issues + 1))
fi

if ! command -v fvm &> /dev/null; then
    log_warning "fvm not found in PATH"
    validation_issues=$((validation_issues + 1))
fi

if [[ $validation_issues -eq 0 ]]; then
    log_success "All core tools are accessible!"
else
    log_warning "$validation_issues validation issue(s) found - you may need to restart your terminal"
fi

echo
log_info "=== NEXT STEPS ==="
echo "1. Restart your terminal or run: source ~/.zshrc"
echo "2. Configure Powerlevel10k theme: p10k configure"
echo "3. Open Neovim and run :checkhealth to verify setup"
echo "4. Git is already configured with your personal details and credential manager"
echo "   If you need to update your Git configuration later:"
echo "   git config --global user.name \"Your Name\""
echo "   git config --global user.email \"your.email@example.com\""
echo "5. Configure Google Cloud SDK: gcloud init"
echo "6. Install Xcode Command Line Tools if not already installed:"
echo "   xcode-select --install"
echo "7. For Flutter development, run: flutter doctor"
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "=== LIGHTNING-CORE PROJECT ==="
    echo "8. Complete authentication setup:"
    echo "   - gcloud auth login && gcloud auth application-default login"
    echo "   - docker login artifactory.dentsplysirona.com"
    echo "9. Navigate to project: cd /Volumes/Code/lightning-core"
    echo "10. Set environment: ./utils/set_environment.sh d2"
    echo "11. Run Flutter app: cd apps/lightning && flutter run -d chrome"
    echo
fi
log_info "=== INSTALLED TOOLS ==="
echo "✓ Homebrew package manager"
echo "✓ WezTerm terminal with custom configuration"
echo "✓ Powerlevel10k theme with zsh enhancements"
echo "✓ Neovim with comprehensive plugin configuration"
echo "✓ pyenv for Python version management"
echo "✓ fvm for Flutter version management"
echo "✓ Essential development tools (Git, Node.js, Go, Ruby, etc.)"
echo "✓ Git Credential Manager for secure HTTPS authentication"
echo "✓ Google Cloud SDK"
echo "✓ Visual Studio Code"
echo "✓ Docker Desktop"
echo "✓ Terraform"
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "✓ Lightning-core project setup"
fi
echo
log_warning "Remember to restart your terminal to load all environment changes!"
