# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

source "$(brew --prefix)/share/google-cloud-sdk/path.zsh.inc"

# Load pyenv automatically by appending
# the following to
# ~/.zprofile (for login shells)
# and ~/.zshrc (for interactive shells) :

export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"

##### ~/.zprofile #####
eval "$(pyenv init --path)"
##### ~/.zshrc #####
if command -v pyenv 1>/dev/null 2>&1; then
  eval "$(pyenv init -)"
fi


eval "$(pyenv virtualenv-init -)"


# history setup
HISTFILE=$HOME/.zhistory
SAVEHIST=1000
HISTSIZE=999
setopt share_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify

# completion using arrow keys (based on history)
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward

# ---- Zoxide (better cd) ----
eval "$(zoxide init zsh)"
alias cd="z"
export EDITOR=nvim
export VISUAL=nvim

#export PATH=$PATH:$HOME/.pub-cache/bin
export PATH="/opt/homebrew/opt/ruby/bin:$PATH"
export PATH="$(go env GOPATH)/bin:$PATH"
export PATH="$HOME/fvm/versions/:$PATH"
export PATH="/opt/homebrew/opt/make/libexec/gnubin:$PATH"
#export PATH="$HOME/go/bin/:$PATH"
export GOPATH=$HOME/go


## [Completion]
## Completion scripts setup. Remove the following line to uninstall
[[ -f $HOME/.dart-cli-completion/zsh-config.zsh ]] && . $HOME/.dart-cli-completion/zsh-config.zsh || true
## [/Completion]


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
