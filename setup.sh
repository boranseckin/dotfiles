#!/bin/bash

# Resolve the repo from the script's own location, so it works from any directory.
DOTFILES=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

XDG_CONFIG_HOME=${XDG_CONFIG_HOME:-$HOME/.config}
ZSH=${ZSH:-$HOME/.oh-my-zsh}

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

# Shared
link custom.zsh-theme "$ZSH"/custom/themes/custom.zsh-theme
link zshrc "$HOME"/.zshrc
link kitty "$XDG_CONFIG_HOME"/kitty
link git "$XDG_CONFIG_HOME"/git
link tmux "$XDG_CONFIG_HOME"/tmux
link nvim "$XDG_CONFIG_HOME"/nvim
# Only the file: jj keeps machine-local per-repo state next to it, in jj/repos/.
link jj/config.toml "$XDG_CONFIG_HOME"/jj/config.toml

# Arch (Hyprland desktop)
if [[ $OSTYPE == linux* ]]; then
  link fontconfig "$XDG_CONFIG_HOME"/fontconfig
  link hypr "$XDG_CONFIG_HOME"/hypr
  link quickshell "$XDG_CONFIG_HOME"/quickshell
  link rofi "$XDG_CONFIG_HOME"/rofi
  link logiops "$XDG_CONFIG_HOME"/logiops
  link dunst "$XDG_CONFIG_HOME"/dunst
  link obsidian/user-flags.conf "$XDG_CONFIG_HOME"/obsidian/user-flags.conf
  link pipewire "$XDG_CONFIG_HOME"/pipewire
  link wayvnc "$XDG_CONFIG_HOME"/wayvnc
fi

# Not linked:
# - greetd: system config under /etc/greetd, needs root.
# - eza-l.patch: a patch against oh-my-zsh's lib/directories.zsh, applied by hand inside $ZSH.
