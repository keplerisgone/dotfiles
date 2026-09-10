# Shared Bash entrypoint for Linux and macOS.
source "$HOME/.config/bash/common.sh"

# ble.sh must be loaded before completion and key-binding integrations, then
# attached after the rest of the interactive setup.
if [[ $- == *i* ]]; then
  for _blesh in \
    "$HOME/.local/share/blesh/ble.sh" \
    /usr/share/blesh/ble.sh; do
    if [[ -r "$_blesh" ]]; then
      source "$_blesh" --noattach
      break
    fi
  done
  unset _blesh
fi

# bash completion
[[ -r "$(brew --prefix)/etc/profile.d/bash_completion.sh" ]] && \
    source "$(brew --prefix)/etc/profile.d/bash_completion.sh"

# ble.sh
[[ $- == *i* ]] && source "$(brew --prefix)/share/blesh/ble.sh"

case "$(uname -s)" in
  Linux)  source "$HOME/.config/bash/linux.sh" ;;
  Darwin) source "$HOME/.config/bash/macos.sh" ;;
esac

[[ -r "$HOME/.config/bash/local.sh" ]] && source "$HOME/.config/bash/local.sh"

[[ $- != *i* ]] && return

source "$HOME/.config/bash/aliases.sh"
source "$HOME/.config/bash/functions.sh"

[[ ${BLE_VERSION-} ]] && ble-attach

source -- ~/.local/share/blesh/ble.sh
eval "$(starship init bash)"
