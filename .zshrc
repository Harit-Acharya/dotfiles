# Add Homebrew's bin directory to PATH
export PATH="/opt/homebrew/bin:$PATH"

# Enable Powerlevel10k instant prompt
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Initialize Homebrew
if [[ -f "/opt/homebrew/bin/brew" ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Set the directory for zinit and plugins
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

# Download Zinit if it's not installed
if [[ ! -d "$ZINIT_HOME" ]]; then
  mkdir -p "$(dirname $ZINIT_HOME)"
  git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# Source Zinit
source "${ZINIT_HOME}/zinit.zsh"

# Load Powerlevel10k theme
zinit ice depth=1; zinit light romkatv/powerlevel10k

# Load zsh plugins
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light Aloxaf/fzf-tab

# Load Oh My Zsh snippets
zinit snippet OMZL::git.zsh
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::aws
zinit snippet OMZP::kubectl
zinit snippet OMZP::kubectx
zinit snippet OMZP::command-not-found

# Initialize completions
autoload -Uz compinit && compinit

# Replay Zinit completions
zinit cdreplay -q

# Load Powerlevel10k configuration
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Keybindings
bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward
bindkey '^[w' kill-region

# History configuration
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

# Aliases
alias ls='ls --color'
alias c='clear'
alias cd='z'
alias g++=g++-15
alias gcc=gcc-15

# Initialize pyenv (if installed)
if command -v pyenv &>/dev/null; then
  eval "$(pyenv init -)"
fi

# Shell integrations
eval "$(fzf --zsh)"
eval "$(zoxide init zsh)"
eval "$(zoxide init --cmd cd zsh)"
# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=($HOME/.docker/completions $fpath)

# Load Angular CLI autocompletion. (Commented out to fix parse error)
# source <(ng completion script)

# Added by Windsurf
export PATH="$HOME/.codeium/windsurf/bin:$PATH"

# Perforce Helix Core Configuration
export P4PORT=ssl:stbu-p4-bgl.cisco.com:1666
export P4USER=haachary
export P4CLIENT=haachary_IMS_10_5_MAIN


. /opt/homebrew/opt/asdf/libexec/asdf.sh

# Environment variables for Java/Maven build environment
export M2_REPO="$HOME/M2_REPO/.m2/repository/"
export JAVA_HOME=$(asdf where java)
export MAVEN_OPTS="-Djdk.home=$JAVA_HOME -Djdk18u66.64bit.home=$JAVA_HOME -Dmaven.repo.local=$HOME/M2_REPO/.m2/repository -Xmx1024m -Xms1024m -Djava.versions=/Library/Java/JavaVirtualMachines/ -Dcisco.site=blr -Dcisco.site=bms"
export LANG='en_US.UTF-8'
export JAVA_TOOL_OPTIONS='-Dfile.encoding=Cp1252'
export BUILD_FASTER=true
export SF_PREFIX=$HOME/SF_PREFIX_1
export WORKSPACE=$HOME/Perforce/haachary_IMS_10_5_MAIN/firepower/ims/IMS_10_5_MAIN/
export PATH=$PATH:~/tools/apache-maven-3.6.2/bin/:~/tools/apache-ant-1.9.13/bin/
export M2_HOME=~/tools/apache-maven-3.6.2
export M2=$M2_HOME/bin
export PATH=/usr/local/bin:$PATH


  export NVM_DIR="$HOME/.nvm"
  [ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
  [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"  # This loads nvm bash_completion


hassh() {
    if [ -z "$1" ]; then
        echo "Usage: hassh <port>"
        return 1
    fi
    ssh admin@u32c01p06-vrouter.cisco.com -p "$1"
}

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
export PATH="/opt/homebrew/opt/openjdk@11/bin:$PATH"
export PYENV_ROOT="$HOME/.pyenv"
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"
export PATH="/opt/homebrew/opt/llvm/bin:$PATH"

# >>> fmc-db-proxy PATH >>>
export PATH="$HOME/.local/bin:$PATH"
# <<< fmc-db-proxy PATH <<<

# Load machine-specific overrides and secrets.
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
