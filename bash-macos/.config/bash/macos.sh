# Bootstrap Homebrew without assuming Apple Silicon or Intel.
if command -v brew >/dev/null 2>&1; then
  eval "$(brew shellenv)"
elif [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

alias copy='pbcopy'
alias paste='pbpaste'

if [[ $- == *i* ]] && command -v brew >/dev/null 2>&1; then
  _brew_prefix=$(brew --prefix)

  if [[ -r "$_brew_prefix/etc/profile.d/bash_completion.sh" ]]; then
    source "$_brew_prefix/etc/profile.d/bash_completion.sh"
  fi

  if command -v fzf >/dev/null 2>&1; then
    eval "$(fzf --bash)"
  fi

  unset _brew_prefix
fi
