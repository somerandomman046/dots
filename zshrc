# ================================
# 🐚 Zsh Configuration
# ================================

# Environment
export ZDOTDIR="${HOME}"
export XDG_CONFIG_HOME="${HOME}/.config"
export XDG_CACHE_HOME="${HOME}/.cache"
export XDG_DATA_HOME="${HOME}/.local/share"

# Local bins
export PATH="$HOME/.local/bin:$PATH"

# ================================
# 📜 History
# ================================
HISTFILE="$XDG_CACHE_HOME/zsh_history"
HISTSIZE=100000
SAVEHIST=100000

# Load existing history if present
[[ -f "$HISTFILE" ]] && fc -R "$HISTFILE"

# History options
setopt append_history
setopt inc_append_history
setopt share_history
setopt hist_ignore_dups
setopt hist_ignore_space
setopt extended_history
setopt no_hist_expire_dups_first

# Save history on shell exit
autoload -Uz add-zsh-hook
add-zsh-hook zshexit save-zsh-history
save-zsh-history() {
  fc -A
  sync
}

# ================================
# ⚙️ Shell Options
# ================================
setopt autocd
setopt globdots
setopt extended_glob
setopt no_case_glob
setopt no_case_match
setopt interactive_comments
setopt auto_menu

# ================================
# 🎨 Prompt (box-style, Nord colors)
# ================================
autoload -U colors && colors
NEWLINE=$'\n'
PROMPT="${NEWLINE}%K{blue} %n %K{magenta} %1~ %k ❯ "
unset RPROMPT
unset RPS1

# ================================
# 🔍 Completion
# ================================
autoload -U compinit && compinit
zmodload zsh/complist
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' special-dirs true

# ================================
# 📁 Custom Dotfiles
# ================================
[ -f "$XDG_CONFIG_HOME/shell/alias" ] && source "$XDG_CONFIG_HOME/shell/alias"
[ -f "$XDG_CONFIG_HOME/shell/vars" ] && source "$XDG_CONFIG_HOME/shell/vars"

# ================================
# 🔁 Aliases
# ================================
alias inst='sudo pacman -S'
alias dele='sudo pacman -R'
alias syu='sudo pacman -Syu'
alias ls='eza --icons always'
alias ll='eza -l --icons always'
alias la='eza -a --icons always'
alias lla='eza -la --icons always'
alias v='nvim'
alias sv='sudo nvim'

# ================================
# 🔎 FZF integration (if installed)
# ================================
if command -v fzf >/dev/null 2>&1; then
  source <(fzf --zsh)
fi

# ================================
# 🌈 Syntax Highlighting (if available)
# ================================
if [ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]; then
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# ================================
# 🎹 Keybindings
# ================================
stty stop undef
bindkey -e                             # Emacs-style editing
bindkey '^[[1;5C' forward-word         # Ctrl+Right
bindkey '^[[1;5D' backward-word        # Ctrl+Left
bindkey '^[[C' forward-char            # Right
bindkey '^[[D' backward-char           # Left
bindkey '^[[H' beginning-of-line       # Home
bindkey '^[[4~' end-of-line            # End
bindkey '^[[P' delete-char             # Delete
bindkey '^?' backward-delete-char      # Backspace
bindkey '^[[Z' reverse-menu-complete   # Shift+Tab

autoload -U select-word-style
select-word-style bash                 # Treat - and _ as part of words
