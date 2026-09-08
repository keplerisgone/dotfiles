# Omarchy environment is also needed when Bash is non-interactive.
if [[ -r /usr/share/omarchy/default/bash/env-bootstrap ]]; then
  source /usr/share/omarchy/default/bash/env-bootstrap
fi

if [[ $- == *i* ]] && [[ -n "${OMARCHY_PATH:-}" ]] && [[ -r "$OMARCHY_PATH/default/bash/rc" ]]; then
  source "$OMARCHY_PATH/default/bash/rc"
fi

if [[ $- == *i* ]]; then
  if [[ -r /usr/share/bash-completion/bash_completion ]]; then
    source /usr/share/bash-completion/bash_completion
  fi

  if command -v fzf >/dev/null 2>&1; then
    eval "$(fzf --bash)"
  fi
fi

alias sc='systemctl'
alias scu='systemctl --user'

journal-errors() {
  journalctl -p err -b "$@"
}
