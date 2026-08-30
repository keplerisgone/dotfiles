# Shared Bash entrypoint for Linux and macOS.
source "$HOME/.config/bash/common.sh"

case "$(uname -s)" in
  Linux)  source "$HOME/.config/bash/linux.sh" ;;
  Darwin) source "$HOME/.config/bash/macos.sh" ;;
esac

[[ -r "$HOME/.config/bash/local.sh" ]] && source "$HOME/.config/bash/local.sh"

[[ $- != *i* ]] && return

source "$HOME/.config/bash/aliases.sh"
source "$HOME/.config/bash/functions.sh"
