# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="rkj-repos"

plugins=(
    git
    archlinux
    zsh-autosuggestions
    zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

# Check archlinux plugin commands here
# https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/archlinux

# Display Pokemon-colorscripts
# Project page: https://gitlab.com/phoneybadger/pokemon-colorscripts#on-other-distros-and-macos
#pokemon-colorscripts --no-title -s -r #without fastfetch
#pokemon-colorscripts --no-title -s -r | fastfetch -c $HOME/.config/fastfetch/config-pokemon.jsonc --logo-type file-raw --logo-height 10 --logo-width 5 --logo -

# Pywal colors
[[ -f "$HOME/.cache/wal/colors.sh" ]] && source "$HOME/.cache/wal/colors.sh"


# fastfetch. Will be disabled if above colorscript was chosen to install
fastfetch -c $HOME/.config/fastfetch/config

# Set-up icons for files/directories in terminal using lsd
alias ls='lsd'
alias l='ls -l'
alias la='ls -a'
alias lla='ls -la'
alias lt='ls --tree'

#yay aliases
alias i='yay -S'
alias is='yay -Ss'    # search packages
alias iu='yay -Syu'   # update system
alias ir='yay -Rns'   # remove packages

# Pacman aliases
alias pi='sudo pacman -S'       # Install a package
alias ps='pacman -Ss'           # Search for a package
alias pu='sudo pacman -Syu'     # Update system
alias pr='sudo pacman -Rns'     # Remove package with dependencies
alias pcl='pacman -Ql'          # List files installed by a package
alias pqi='pacman -Qi'          # Get detailed info about a package
alias pclean='sudo pacman -Sc'  # Clean old package cache



# Set-up FZF key bindings (CTRL R for fuzzy history finder)
source <(fzf --zsh)

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory

## [Completion]
## Completion scripts setup. Remove the following line to uninstall
[[ -f /home/heystaze/.dart-cli-completion/zsh-config.zsh ]] && . /home/heystaze/.dart-cli-completion/zsh-config.zsh || true
## [/Completion]

eval "$(zoxide init zsh)"
