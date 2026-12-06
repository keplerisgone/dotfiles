# Bash entrypoint for Omarchy.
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

source "$HOME/.config/bash/linux.sh"

[[ -r "$HOME/.config/bash/local.sh" ]] && source "$HOME/.config/bash/local.sh"

[[ $- != *i* ]] && return

source "$HOME/.config/bash/aliases.sh"
source "$HOME/.config/bash/functions.sh"

[[ ${BLE_VERSION-} ]] && ble-attach

if command -v starship >/dev/null 2>&1; then
  eval "$(starship init bash)"
fi
