# File listing (eza)
alias ls='eza --icons --group-directories-first'
alias ll='eza -la --icons --group-directories-first'
alias lt='eza -T --icons --level=2'
alias la='eza -a --icons --group-directories-first'

# Tools
alias cat='bat --paging=never'
alias lg='lazygit'
alias y='yazi'
alias v='nvim'
alias vi='nvim'
alias vim='nvim'

# Navigation
alias projects='cd ~/projects && lsprojects'
alias dots='cd ~/dotfiles'
alias ..='cd ..'
alias ...='cd ../..'

# System
alias update='sudo pacman -Syu'

# Grep
alias grep='grep --color=auto'

# Rice
alias rice='cd ~/dotfiles'
alias theme='themeswitch'
