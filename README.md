# dotfiles

Personal Neovim and tmux settings.

## Layout

- `nvim/`: Neovim config for `~/.config/nvim`
- `tmux/.tmux.conf`: tmux config for `~/.tmux.conf`
- `install.sh`: creates symlinks into the home directory

## Install

```sh
./install.sh
```

The installer backs up existing files or directories with a timestamp suffix before creating symlinks.
