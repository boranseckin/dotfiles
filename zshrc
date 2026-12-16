export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="custom"
ZSH_COMPDUMP="$ZSH/cache/.zcompdump"

plugins=(
  sudo
  extract
  ssh-agent
  eza
  fzf
  jj
  zoxide
)
[[ $OSTYPE == darwin* ]] && plugins+=(macos)

export HISTORY_IGNORE="l*|ll*|la*|ls*|eza*|cd|z|z *|vim*|pwd|ps*|man*|tldr*|tldx*|which*|printenv*|kill*|exit|date|* --help|jj"
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_FIND_NO_DUPS
setopt HIST_REDUCE_BLANKS
setopt INC_APPEND_HISTORY
setopt NO_BEEP

zstyle :omz:plugins:eza dirs-first yes
zstyle :omz:plugins:ssh-agent lazy yes
zstyle :omz:plugins:ssh-agent quiet yes

source $ZSH/oh-my-zsh.sh

export EDITOR="nvim"
export PATH="$HOME/.local/bin:$PATH"

export HOMEBREW_NO_ENV_HINTS=true

alias ssh="kitten ssh"

alias myip="curl icanhazip.com"
alias myip4="curl -4 icanhazip.com"
alias myip6="curl -6 icanhazip.com"

# Rust
[[ -f "$HOME/.cargo/env" ]] && . "$HOME/.cargo/env"

# zsh-syntax-highlighting
# Installed by the system package manager so it stays updated; must be sourced last.
for f in /usr/share/zsh/plugins ${HOMEBREW_PREFIX:-/opt/homebrew}/share; do
  f=$f/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
  [[ -r $f ]] && { source $f; break }
done
unset f
