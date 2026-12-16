#!/bin/bash

# Resolve the repo from the script's own location, so it works from any directory.
DOTFILES=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

# Not guaranteed to be exported; fall back to the default of the XDG spec.
XDG_CONFIG_HOME=${XDG_CONFIG_HOME:-$HOME/.config}

# link <repo path> <target>
link() {
  local source="$DOTFILES/$1" target=$2

  # `ln -sfn` replaces a symlink, but given a real directory it creates the link inside it
  if [[ -e $target && ! -L $target ]]; then
    echo "skip $1: $target exists and is not a symlink" >&2
    return
  fi

  mkdir -p "$(dirname "$target")"
  ln -sfn "$source" "$target"
  echo "$1 -> $target"
}

link git "$XDG_CONFIG_HOME"/git
link nvim "$XDG_CONFIG_HOME"/nvim
link vimrc "$HOME"/.vimrc
link tmux/tmux.conf "$HOME"/.tmux.conf

source_line="[ -f '$DOTFILES/bashrc' ] && . '$DOTFILES/bashrc'"
if ! grep -qxF "$source_line" "$HOME"/.bashrc 2> /dev/null; then
  printf '\n%s\n' "$source_line" >> "$HOME"/.bashrc
  echo "bashrc sourced from ~/.bashrc"
fi
