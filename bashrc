[[ $- == *i* ]] || return

if command -v nvim > /dev/null; then
  export EDITOR=nvim
else
  export EDITOR=vim
fi
export VISUAL=$EDITOR

HISTSIZE=10000
HISTFILESIZE=20000
# Skip duplicates and commands starting with a space
HISTCONTROL=ignoreboth
# Append instead of overwriting, so parallel sessions (tmux panes) don't lose each other's history.
shopt -s histappend
shopt -s checkwinsize

alias ls='ls --color=auto'
alias l='ls -lah'
alias ll='ls -lh'
alias la='ls -A'
alias grep='grep --color=auto'

alias myip='curl icanhazip.com'
alias myip4='curl -4 icanhazip.com'
alias myip6='curl -6 icanhazip.com'

_git_branch() {
  local branch
  branch=$(git symbolic-ref --quiet --short HEAD 2> /dev/null \
    || git rev-parse --short HEAD 2> /dev/null) || return
  printf '%s ' "$branch"
}

# \[ \] mark the colour codes as zero-width, so bash wraps long command lines correctly.
PS1='\[\e[33m\]\u@\h\[\e[0m\]: \[\e[34m\]\W/ \[\e[32m\]$(_git_branch)\[\e[0m\]➜ '
