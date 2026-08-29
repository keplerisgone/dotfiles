# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export TERM=xterm-256color
export PATH="$HOME/.local/bin:$PATH"

# Existing tmux panes do not automatically inherit refreshed GUI variables.
# Import them from the tmux server so GUI clipboard access works in new shells.
if [[ -n "$TMUX" ]]; then
  for tmux_gui_var in DISPLAY WAYLAND_DISPLAY XAUTHORITY XDG_RUNTIME_DIR DBUS_SESSION_BUS_ADDRESS; do
    tmux_gui_value="$(tmux show-environment -g "$tmux_gui_var" 2>/dev/null)"
    if [[ "$tmux_gui_value" == "$tmux_gui_var="* ]]; then
      export "$tmux_gui_value"
    fi
  done
  unset tmux_gui_var tmux_gui_value
fi

export ZSH="${ZSH:-$HOME/.oh-my-zsh}"
zsh_custom_dir="${ZSH_CUSTOM:-$ZSH/custom}"

if [ -d "$zsh_custom_dir/themes/powerlevel10k" ]; then
  ZSH_THEME="powerlevel10k/powerlevel10k"
else
  ZSH_THEME="robbyrussell"
fi

plugins=(git)

if [ -r "$ZSH/oh-my-zsh.sh" ]; then
  source "$ZSH/oh-my-zsh.sh"
fi

if command -v brew >/dev/null 2>&1; then
  brew_prefix="$(brew --prefix)"
  [ -r "$brew_prefix/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ] && source "$brew_prefix/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi

for zsh_plugin_file in \
  /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
  /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh; do
  [ -r "$zsh_plugin_file" ] && source "$zsh_plugin_file"
done

if command -v deja >/dev/null 2>&1; then
  if [[ -r "$HOME/.local/share/deja/init.zsh" ]]; then
    source "$HOME/.local/share/deja/init.zsh"
  else
    eval "$(deja init zsh)"
  fi
fi

[ -r "$HOME/.p10k.zsh" ] && source "$HOME/.p10k.zsh"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

alias lockpick='DXVK_HUD=fps,frametimes WINEPREFIX="$HOME/.wine" __NV_PRIME_RENDER_OFFLOAD=1 __VK_LAYER_NV_optimus=NVIDIA_only wine "$HOME/Games/mygame/I Wanna Lockpick.exe"'

export PATH="$HOME/go/bin:$PATH"
