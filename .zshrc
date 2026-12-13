# History
HISTSIZE=100000
SAVEHIST=100000
HISTFILE="${XDG_DATA_HOME:-$HOME/.local/share}/history/zsh"

# Options
setopt prompt_subst always_to_end auto_menu complete_in_word
setopt extended_history hist_expire_dups_first hist_ignore_dups hist_ignore_space
setopt hist_verify inc_append_history share_history
unsetopt menu_complete flowcontrol

# fpath
fpath=("${HOME}/.local/share/nix-zsh-completions/share/zsh/site-functions" $fpath)

# Environment
export FZF_DEFAULT_OPTS="--color=bg+:#363a4f,bg:#24273a,spinner:#f4dbd6,hl:#ed8796 --color=fg:#cad3f5,header:#ed8796,info:#c6a0f6,pointer:#f4dbd6 --color=marker:#f4dbd6,fg+:#cad3f5,prompt:#c6a0f6,hl+:#ed8796"
export PATH="$HOME/.config/emacs/bin:$PATH"
. "$HOME/.cargo/env"
export PATH=$PATH:$(go env GOPATH)/bin
export PATH="$HOME/.local/bin:$PATH"
export FYNE_THEME=dark
export _JAVA_AWT_WM_NONREPARENTING=1

# Git branch function
git_branch() {
  git symbolic-ref --short HEAD 2>/dev/null
}

# Prompt with git branch
PROMPT='%F{green}%n@%m%f:%F{blue}%~%f %F{magenta}$(git_branch)%f %F{yellow}$%f '
RPROMPT='%F{red}%(?..[%?])%f'

# Deferred loading
source "${HOME}/.local/share/zsh-defer/zsh-defer.plugin.zsh"

# COMPINIT
zsh-defer -c 'autoload -Uz compinit && compinit -C'

zsh-defer -c 'source "${HOME}/.local/share/fzf-tab/fzf-tab.plugin.zsh"'
zsh-defer -c '
  source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#585b70"
  ZSH_AUTOSUGGEST_STRATEGY=(history completion)
'
zsh-defer -c '
  source "${HOME}/.local/share/zsh-history-substring-search/zsh-history-substring-search.zsh"
  bindkey "^[[A" history-substring-search-up
  bindkey "^[[B" history-substring-search-down
  bindkey "^[OA" history-substring-search-up
  bindkey "^[OB" history-substring-search-down
'

zsh-defer -c 'eval "$(direnv hook zsh)" 2>/dev/null'
zsh-defer -c 'eval "$(zoxide init zsh)" 2>/dev/null'

# Sudo widget
sudo-command-line() {
  [[ -z $BUFFER ]] && zle up-history
  LBUFFER="${LBUFFER#sudo }"
  [[ $BUFFER != sudo\ * ]] && LBUFFER="sudo $LBUFFER"
}
zle -N sudo-command-line
bindkey '\e\e' sudo-command-line

# Basic bindings
bindkey '^[[1;5C' forward-word    # Ctrl+Right
bindkey '^[[1;5D' backward-word   # Ctrl+Left
bindkey '\e[H'  beginning-of-line
bindkey '\eOH'  beginning-of-line
bindkey '\e[F'  end-of-line
bindkey '\eOF'  end-of-line
bindkey '\e[3~' delete-char
bindkey '^A' beginning-of-line
bindkey '^E' end-of-line

# Aliases
alias dots="cd ~/.dotfiles/"
alias proj="cd ~/Projects"
alias home="cd ~"
alias cls="clear"
alias tls="tmux list-sessions"
alias ls="ls -la --color=auto"
alias em="emacs"
alias ff="fastfetch"
alias cp="cp -iv"
alias mv="mv -iv"
alias rm="rm -vI"
alias mkd="mkdir -pv"
alias grep="grep --color=always"
alias mt1804="LC_ALL=ru_RU.UTF-8 wine ~/MT1804R2ProNew2.exe"
alias skebob="clear"
alias simenov="ls"
alias bob="cd ~/.dotfiles; ./bob.sh"
alias gmake='make -C "$(git rev-parse --show-toplevel)"'

# Global aliases
alias -g G="| grep"
[ -f /opt/miniconda3/etc/profile.d/conda.sh ] && source /opt/miniconda3/etc/profile.d/conda.sh
