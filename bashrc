#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# alias ls='ls --color=auto'

alias inst='sudo pacman -S'
alias dele='sudo pacman -R'
alias syu='sudo pacman -Syu'
alias ls='eza --icons'
alias ll='eza -l --icons'
alias la='eza -a --icons'
alias lla='eza -la --icons'
alias v='nvim'
alias sv='sudo nvim'

# alias grep='grep --color=auto'
# PS1='[\u@\h \W]\$ '
source ~/.local/share/bash-completion/completions/walrs
source ~/.local/share/bash-completion/completions/walrs
