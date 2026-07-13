# dotfiles

Personal Neovim, tmux, and zsh settings.

## Layout

- `nvim/`: Neovim config for `~/.config/nvim`
- `tmux/.tmux.conf`: tmux config for `~/.tmux.conf`
- `zsh/.zshrc`: zsh config for `~/.zshrc`
- `install.sh`: creates symlinks into the home directory
- `scripts/bootstrap-packages.sh`: installs Debian, Ubuntu, Rocky Linux, or macOS packages, installs oh-my-zsh and Powerlevel10k, changes the login shell to zsh, then runs `install.sh`
- `packages/`: package inventories and install manifests

## New Machine Bootstrap

```sh
scripts/bootstrap-packages.sh
```

Preview without installing:

```sh
scripts/bootstrap-packages.sh --dry-run
```

Install packages only:

```sh
scripts/bootstrap-packages.sh --no-link --no-zsh
```

Install zsh tooling without changing the login shell:

```sh
scripts/bootstrap-packages.sh --no-chsh
```

## Link Existing Install

```sh
./install.sh
```

The installer backs up existing files or directories with a timestamp suffix before creating symlinks.
