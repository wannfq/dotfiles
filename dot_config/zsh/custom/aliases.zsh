#
# Aliases
#

# alias finder
alias af=alias-finder

# eza into ls
if [ -x "$(command -v eza)" ]; then
    alias ls="eza --icons --group-directories-first"
    alias la="eza -a --icons --group-directories-first"
    alias ll="eza --icons --long --git --group-directories-first" # long in grid
    alias lla="eza -a --icons --long --git --group-directories-first" # long all in grid
    alias lt="eza --tree --icons --level=2" # list tree
    alias lta="eza -a --tree --icons --level=2" # list tree all
    alias lx="eza -a --icons --long --group-directories-first --git --extended"
fi

# neovim into vim
alias vim=nvim

# bat to cat
alias cat=bat

# yazi into y
alias y=yazi

# kubectl to k
alias k=kubectl
alias kctx=kubectl ctx
compdef _kubectx kctx
alias kns=kubectl ns
compdef _kubens kns

# minikube alias
alias mk=minikube
alias mkk=minikube kubectl --

# Opentofu to tf
if [ -x "$(command -v tofu)" ]; then
    alias tf=tofu
fi

# Lazygit alias
alias lg=lazygit

# Lazydocker alias
alias ld=lazydocker

# OpenCode alias
alias oc="opencode"

# cht.sh alias
alias cht=cht.sh

# Startup profiler
alias prof="time ZSH_DEBUGRC=1 zsh -i -c exit"

if command -v pacman >/dev/null 2>&1; then
    # pacman search
    alias pacmans="pacman -Slq | fzf --multi --preview 'pacman -Si {1}' | xargs -ro sudo pacman -S"
    # pacman remove
    alias pacmanr="pacman -Qq | fzf --multi --preview 'pacman -Qi {1}' | xargs -ro sudo pacman -Rns"
fi

if command -v yay >/dev/null 2>&1; then
    # yay search
    alias yays="yay -Slq | fzf --multi --preview 'yay -Si {1}' | xargs -ro yay -S"
    # yay remove
    alias yayr="yay -Qq | fzf --multi --preview 'yay -Qi {1}' | xargs -ro yay -Rns"
fi

if command -v dnf >/dev/null 2>&1; then
    # Fedora package search and install
    alias dnfs="dnf list --available | awk '\$1 ~ /\.[[:alnum:]_]+$/ {print \$1}' | sort -u | fzf --multi --preview 'dnf info {1}' | xargs -ro sudo dnf install"
    # Fedora package remove
    alias dnfr="dnf list --installed | awk '\$1 ~ /\.[[:alnum:]_]+$/ {print \$1}' | sort -u | fzf --multi --preview 'dnf info {1}' | xargs -ro sudo dnf remove"
fi

# peon-ping quick controls
alias peon="bash $HOME/.claude/hooks/peon-ping/peon.sh"
