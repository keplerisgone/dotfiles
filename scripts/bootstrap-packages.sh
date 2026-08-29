#!/usr/bin/env sh
set -eu

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
dry_run=0
link_dotfiles=1
setup_zsh=1
change_shell=1

usage() {
  cat <<'EOF'
Usage: scripts/bootstrap-packages.sh [--dry-run] [--no-link] [--no-zsh] [--no-chsh]

Install the packages needed for this dotfiles environment on Debian, Ubuntu, Rocky Linux, or macOS.

Options:
  --dry-run  Print commands without running them.
  --no-link  Do not run ./install.sh after package and zsh setup.
  --no-zsh   Skip oh-my-zsh, Powerlevel10k, and login shell setup.
  --no-chsh  Install zsh tooling, but do not change the login shell.
EOF
}

run() {
  if [ "$dry_run" -eq 1 ]; then
    printf '+'
    for arg in "$@"; do
      printf ' %s' "$arg"
    done
    printf '\n'
  else
    "$@"
  fi
}

read_packages() {
  sed '/^[[:space:]]*$/d; /^[[:space:]]*#/d' "$1"
}

require_command() {
  if ! command -v "$1" >/dev/null 2>&1; then
    printf 'Missing required command: %s\n' "$1" >&2
    exit 1
  fi
}

clone_or_update_repo() {
  repo_url=$1
  target_dir=$2

  require_command git

  if [ -d "$target_dir/.git" ]; then
    run git -C "$target_dir" pull --ff-only
  elif [ -e "$target_dir" ]; then
    printf 'Skipping %s because it already exists and is not a git checkout.\n' "$target_dir" >&2
  else
    run git clone --depth=1 "$repo_url" "$target_dir"
  fi
}

install_oh_my_zsh() {
  clone_or_update_repo https://github.com/ohmyzsh/ohmyzsh.git "${ZSH:-$HOME/.oh-my-zsh}"
}

install_powerlevel10k() {
  zsh_dir=${ZSH:-$HOME/.oh-my-zsh}
  zsh_custom_dir=${ZSH_CUSTOM:-$zsh_dir/custom}
  theme_dir="$zsh_custom_dir/themes/powerlevel10k"

  run mkdir -p "$zsh_custom_dir/themes"
  clone_or_update_repo https://github.com/romkatv/powerlevel10k.git "$theme_dir"
}

install_deja() {
  if command -v deja >/dev/null 2>&1; then
    return
  fi

  require_command curl

  if [ "$dry_run" -eq 1 ]; then
    printf '+ install deja from https://github.com/Giammarco-Ferranti/deja\n'
    return
  fi

  deja_installer_dir=$(mktemp -d)
  deja_installer="$deja_installer_dir/install.sh"
  curl -fsSL https://raw.githubusercontent.com/Giammarco-Ferranti/deja/main/install.sh -o "$deja_installer"
  # Avoid modifying ~/.zshrc; this repository owns the integration block.
  env SHELL=/bin/sh sh "$deja_installer"
  rm -rf "$deja_installer_dir"
}

zsh_path() {
  if command -v zsh >/dev/null 2>&1; then
    command -v zsh
  elif [ -x /bin/zsh ]; then
    printf '%s\n' /bin/zsh
  elif [ -x /usr/bin/zsh ]; then
    printf '%s\n' /usr/bin/zsh
  elif [ -x /opt/homebrew/bin/zsh ]; then
    printf '%s\n' /opt/homebrew/bin/zsh
  elif [ -x /usr/local/bin/zsh ]; then
    printf '%s\n' /usr/local/bin/zsh
  else
    printf 'Could not find zsh after package installation.\n' >&2
    exit 1
  fi
}

ensure_zsh_is_allowed_shell() {
  shell_path=$1

  if [ -r /etc/shells ] && grep -qx "$shell_path" /etc/shells; then
    return
  fi

  require_command sudo
  run sudo sh -c "printf '%s\n' '$shell_path' >> /etc/shells"
}

change_login_shell() {
  shell_path=$(zsh_path)

  if [ "${SHELL:-}" = "$shell_path" ]; then
    printf 'Login shell is already %s\n' "$shell_path"
    return
  fi

  require_command chsh
  ensure_zsh_is_allowed_shell "$shell_path"
  run chsh -s "$shell_path"
}

setup_zsh_environment() {
  install_oh_my_zsh
  install_powerlevel10k
  install_deja

  if [ "$change_shell" -eq 1 ]; then
    change_login_shell
  fi
}

install_apt() {
  package_file=$1

  require_command sudo
  require_command apt-get

  run sudo apt-get update
  packages=$(read_packages "$package_file")
  # shellcheck disable=SC2086
  run sudo apt-get install -y $packages
}

install_debian() {
  install_apt "$repo_dir/packages/debian-apt-packages.txt"
}

install_ubuntu() {
  install_apt "$repo_dir/packages/ubuntu-apt-packages.txt"
}

install_dnf() {
  package_file=$1

  packages=$(read_packages "$package_file")
  # shellcheck disable=SC2086
  run sudo dnf install -y $packages
}

install_available_dnf() {
  package_file=$1
  available_packages=
  missing_packages=

  if [ "$dry_run" -eq 1 ]; then
    packages=$(read_packages "$package_file")
    # shellcheck disable=SC2086
    run sudo dnf install -y $packages
    return
  fi

  for package in $(read_packages "$package_file"); do
    if rpm -q "$package" >/dev/null 2>&1 || dnf -q list --available "$package" >/dev/null 2>&1; then
      available_packages="${available_packages}${available_packages:+ }$package"
    else
      missing_packages="${missing_packages}${missing_packages:+ }$package"
    fi
  done

  if [ -n "$available_packages" ]; then
    # shellcheck disable=SC2086
    run sudo dnf install -y $available_packages
  fi

  if [ -n "$missing_packages" ]; then
    printf 'Skipping unavailable Rocky Linux packages: %s\n' "$missing_packages" >&2
  fi
}

enable_rocky_extra_repos() {
  if [ "$dry_run" -eq 1 ]; then
    printf '+ sudo dnf install -y dnf-plugins-core\n'
    printf '+ sudo crb enable || sudo dnf config-manager --set-enabled crb || sudo dnf config-manager --set-enabled powertools || true\n'
    printf '+ sudo dnf install -y epel-release\n'
    return
  fi

  sudo dnf install -y dnf-plugins-core
  if command -v crb >/dev/null 2>&1; then
    sudo crb enable || sudo dnf config-manager --set-enabled crb || sudo dnf config-manager --set-enabled powertools || true
  else
    sudo dnf config-manager --set-enabled crb || sudo dnf config-manager --set-enabled powertools || true
  fi
  sudo dnf install -y epel-release
}

install_rocky() {
  package_file="$repo_dir/packages/rocky-dnf-packages.txt"
  optional_package_file="$repo_dir/packages/rocky-optional-dnf-packages.txt"

  require_command sudo
  require_command dnf
  require_command rpm

  enable_rocky_extra_repos
  run sudo dnf makecache
  install_dnf "$package_file"
  install_available_dnf "$optional_package_file"
}

ensure_homebrew() {
  if command -v brew >/dev/null 2>&1; then
    return
  fi

  if [ "$dry_run" -eq 1 ]; then
    printf '+ install Homebrew from https://brew.sh\n'
    return
  fi

  require_command curl
  require_command sh
  NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

  if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [ -x /usr/local/bin/brew ]; then
    eval "$(/usr/local/bin/brew shellenv)"
  fi
}

install_macos() {
  package_file="$repo_dir/packages/macos-brew-formulas.txt"

  if ! xcode-select -p >/dev/null 2>&1; then
    run xcode-select --install
  fi

  ensure_homebrew
  require_command brew

  run brew update
  packages=$(read_packages "$package_file")
  # shellcheck disable=SC2086
  run brew install $packages
}

linux_id() {
  if [ -r /etc/os-release ]; then
    # shellcheck disable=SC1091
    . /etc/os-release
    printf '%s\n' "${ID:-}"
  fi
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --dry-run)
      dry_run=1
      ;;
    --no-link)
      link_dotfiles=0
      ;;
    --no-zsh)
      setup_zsh=0
      change_shell=0
      ;;
    --no-chsh)
      change_shell=0
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      usage >&2
      exit 1
      ;;
  esac
  shift
done

case "$(uname -s)" in
  Linux)
    case "$(linux_id)" in
      debian)
        install_debian
        ;;
      ubuntu)
        install_ubuntu
        ;;
      rocky)
        install_rocky
        ;;
      *)
        if [ -r /etc/debian_version ]; then
          install_debian
        else
          printf 'Unsupported Linux distribution. This script currently supports Debian, Ubuntu, and Rocky Linux.\n' >&2
          exit 1
        fi
        ;;
    esac
    ;;
  Darwin)
    install_macos
    ;;
  *)
    printf 'Unsupported operating system: %s\n' "$(uname -s)" >&2
    exit 1
    ;;
esac

if [ "$setup_zsh" -eq 1 ]; then
  setup_zsh_environment
fi

if [ "$link_dotfiles" -eq 1 ]; then
  run "$repo_dir/install.sh"
fi
