#############
# PATH & ENV
#############
export HOMEBREW_NO_AUTO_UPDATE=1
export COLOR_PROFILE="dark"
export LSCOLORS="Gxfxcxdxbxegedabagacad"
export KEYTIMEOUT=1
export GOPATH="$HOME/code/go"
export GOBIN="$GOPATH/bin"
export NVM_DIR="$HOME/.nvm"

typeset -U path PATH fpath FPATH

# Resolve default nvm node bin directly onto PATH (zero subshells, ~0ms)
if [[ -r "$NVM_DIR/alias/default" ]]; then
  read -r _nvm_def < "$NVM_DIR/alias/default"
  _nvm_def="${_nvm_def#v}"
  _nvm_bins=("$NVM_DIR"/versions/node/v${_nvm_def}*/bin(NnOn))
  (( ${#_nvm_bins} )) || _nvm_bins=("$NVM_DIR"/versions/node/v*/bin(NnOn))
  (( ${#_nvm_bins} )) && _nvm_bin="${_nvm_bins[1]}"
  unset _nvm_def _nvm_bins
fi

path=(
  "$HOME/.local/bin"
  ${_nvm_bin:+"$_nvm_bin"}
  "/usr/local/bin"
  "/usr/bin"
  "/bin"
  "/usr/sbin"
  "/sbin"
  "/opt/homebrew/bin"
  "/opt/homebrew/sbin"
  "/opt/homebrew/opt/llvm/bin"
  "$HOME/neovim/bin"
  "$HOME/.cargo/bin"
  "/opt/homebrew/opt/gnu-sed/libexec/gnubin"
  "$GOBIN"
  $path
)
unset _nvm_bin

# Lazy-load nvm (only sourced when `nvm` itself is invoked; node/npm/npx are already on PATH)
nvm() {
  unfunction nvm
  [[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
  [[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"
  nvm "$@"
}

if (( $+commands[nvim] )); then
  alias vim="nvim"
  export EDITOR="nvim"
  export PSQL_EDITOR='nvim -c"set filetype=sql"'
  export GIT_EDITOR="nvim"
else
  export EDITOR='vim'
  export PSQL_EDITOR='vim -c"set filetype=sql"'
  export GIT_EDITOR='vim'
fi

if (( $+commands[fzf] && $+commands[rg] )); then
  export FZF_DEFAULT_COMMAND='rg --files --hidden --follow --glob "!.git/*" --glob "!vendor/*"'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND="$FZF_DEFAULT_COMMAND"
fi

case $OSTYPE in
  linux*)
    [[ -f "$HOME/.zsh.d/env.Linux.sh" ]] && source "$HOME/.zsh.d/env.Linux.sh"
    [[ -f "$HOME/.zsh.d/aliases.Linux.sh" ]] && source "$HOME/.zsh.d/aliases.Linux.sh"
    ;;
  darwin*)
    [[ -f "$HOME/.zsh.d/env.Darwin.sh" ]] && source "$HOME/.zsh.d/env.Darwin.sh"
    [[ -f "$HOME/.zsh.d/aliases.Darwin.sh" ]] && source "$HOME/.zsh.d/aliases.Darwin.sh"
    ;;
esac

###################
# AUTOSUGGESTIONS
###################
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE="20"
ZSH_AUTOSUGGEST_USE_ASYNC=1
if [[ -f "$HOME/.cache/zsh/zsh-autosuggestions.zsh" && ! "/opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh" -nt "$HOME/.cache/zsh/zsh-autosuggestions.zsh" ]]; then
  source "$HOME/.cache/zsh/zsh-autosuggestions.zsh"
elif [[ -f "/opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]]; then
  source "/opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
fi

##########
# PROMPT
##########
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats ' (%b)'
zstyle ':vcs_info:*' enable git

setopt PROMPT_SUBST
PROMPT='%~${vcs_info_msg_0_}
%n@%m %# '

##########
# HISTORY
##########
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000

setopt INC_APPEND_HISTORY EXTENDED_HISTORY HIST_EXPIRE_DUPS_FIRST \
       HIST_IGNORE_DUPS HIST_IGNORE_ALL_DUPS HIST_FIND_NO_DUPS \
       HIST_IGNORE_SPACE HIST_SAVE_NO_DUPS SHARE_HISTORY
unsetopt HIST_VERIFY

#############
# COMPLETION
#############
[[ -d "/opt/homebrew/share/zsh/site-functions" ]] && fpath=("/opt/homebrew/share/zsh/site-functions" $fpath)

unsetopt flowcontrol
setopt auto_menu complete_in_word always_to_end auto_pushd

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# Lazy-load compinit on first <Tab> press (uses byte-compiled ~/.zcompdump.zwc)
_lazy_compinit() {
  bindkey '^I' expand-or-complete
  zle -D _lazy_compinit 2>/dev/null
  autoload -Uz compinit
  local -a zcd=(~/.zcompdump(N.mh+24))
  if (( ${#zcd} )) || [[ ! -f ~/.zcompdump ]]; then
    compinit
    { zcompile ~/.zcompdump } &!
  else
    compinit -C
  fi
  zle expand-or-complete
}
zle -N _lazy_compinit
bindkey '^I' _lazy_compinit

###############
# KEY BINDINGS
###############
bindkey "^Q" push-input

# Up/down arrow to end of line
bindkey "\eOA" up-line-or-history
bindkey "\eOB" down-line-or-history
bindkey "\eOC" forward-char
bindkey "\eOD" backward-char

# History searches
bindkey '^R' history-incremental-search-backward
bindkey '^S' history-incremental-search-forward
bindkey '^Y' accept-search

# Arrow keys search forward/backward
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward

# Bash-style history forward/backward
bindkey '^P' history-search-backward
bindkey '^N' history-search-forward

# Backspace / delete
bindkey '^?' backward-delete-char
bindkey '^[[3~' delete-char
bindkey '^[^?' backward-kill-word

# Emacs keybindings
bindkey '^A' beginning-of-line
bindkey '^E' end-of-line

#########
# ALIASES
#########
(( $+commands[lsd] )) && alias ls=lsd
alias lls='ls -lh --sort=size --reverse'
alias llt='ls -lrt'
alias ll='ls -l'
alias bear='clear && echo "Clear as a bear!"'

alias history='history 1'
alias hs='history | grep '

# TMUX
alias tmx="tmux"
alias tls="tmux ls"
alias ta="tmux attach-session -t $1"
alias td="tmux detach"
alias tk="tmux kill-server"
alias tx="exit"
alias tn="tmux new"
alias tks="tmux kill-session -t $1"
alias tka="pkill -f tmux"

alias rsyncssh='rsync -Pr --rsh=ssh'

alias ez='vim ~/.zshrc'
alias sz='zcompile ~/.zshrc && source ~/.zshrc'

# Git
alias gss='git status'
alias gaa='git add -A'
alias gc='git commit'
alias gcm='git checkout main'
alias gd='git diff'
alias gdc='git diff --cached'
alias gitch='git checkout $1'
alias gitchn='git checkout -b $1'
alias gps='git push origin $1'
alias gpl='git pull origin $1'

fo() {
  git branch --no-color --sort=-committerdate --format='%(refname:short)' | fzf --header 'git checkout' | xargs git checkout
}

alias k='kubectl'

[[ -x "$HOME/code/clones/lua-language-server/3rd/luamake/luamake" ]] && alias luamake="$HOME/code/clones/lua-language-server/3rd/luamake/luamake"

# Optional tools (only loaded if installed)
(( $+commands[direnv] )) && eval "$(direnv hook zsh)"
(( $+commands[mise] ))   && eval "$(mise activate zsh)"
[[ -f /usr/local/etc/profile.d/z.sh ]] && source /usr/local/etc/profile.d/z.sh
[[ -f /opt/homebrew/etc/profile.d/z.sh ]] && source /opt/homebrew/etc/profile.d/z.sh

[[ -f "$HOME/.amux_aliases" ]] && source "$HOME/.amux_aliases"
