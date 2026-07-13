#!/usr/bin/env sh
set -eu

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
backup_suffix=$(date +%Y%m%d%H%M%S)

backup_path() {
  target=$1

  if [ -L "$target" ] || [ -e "$target" ]; then
    mv "$target" "$target.backup-$backup_suffix"
  fi
}

link_path() {
  source=$1
  target=$2

  mkdir -p "$(dirname -- "$target")"
  backup_path "$target"
  ln -s "$source" "$target"
}

link_path "$repo_dir/nvim" "$HOME/.config/nvim"
link_path "$repo_dir/tmux/.tmux.conf" "$HOME/.tmux.conf"
link_path "$repo_dir/zsh/.zshrc" "$HOME/.zshrc"

printf 'dotfiles installed from %s\n' "$repo_dir"
