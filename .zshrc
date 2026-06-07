# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load
ZSH_THEME="robbyrussell"

# Standard plugins
plugins=(git)

source $ZSH/oh-my-zsh.sh

# Load local environment variables if the file exists (not versioned)
if [ -f "$HOME/.env.local" ]; then
    source "$HOME/.env.local"
fi
