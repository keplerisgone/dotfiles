#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
if ! command -v stow >/dev/null; then
  echo 'Install GNU Stow first: sudo pacman -S --needed stow' >&2
  exit 1
fi

packages=(bash bash-linux git nvim tmux hypr omarchy fcitx5 styx terminal ghostty starship gdrive-job)
theme_path=.config/omarchy/themes/kepp-signal

echo 'This links the Omarchy settings and moves conflicting files to a backup in your home directory.'
read -r -p 'Continue? [y/N] ' answer
[[ $answer == y || $answer == Y ]] || exit 0

tracked_files=$(git ls-files -- "${packages[@]}")
backup=$(mktemp -d "$HOME/.omarchy-config-backup.XXXXXX")
printf 'Backup: %s\n' "$backup"

backup_path() {
  local relative=$1 source=$2
  local live="$HOME/$relative"
  if [[ -L "$live" && "$(realpath -m -- "$live")" == "$source" ]]; then
    return
  fi
  if [[ -e "$live" || -L "$live" ]]; then
    mkdir -p -- "$(dirname -- "$backup/$relative")"
    mv -- "$live" "$backup/$relative"
  fi
}

while IFS= read -r tracked; do
  backup_path "${tracked#*/}" "$PWD/$tracked"
done <<< "$tracked_files"
backup_path "$theme_path" "$PWD/theme/$theme_path"

mkdir -p -- "$HOME/.config/omarchy/themes"
stow --simulate --no-folding --target="$HOME" "${packages[@]}"
stow --simulate --target="$HOME" theme
stow --no-folding --target="$HOME" "${packages[@]}"
stow --target="$HOME" theme
echo 'Settings linked. To apply and check Hyprland: hyprctl reload && hyprctl configerrors'
