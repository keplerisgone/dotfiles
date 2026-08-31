# dotfiles

Personal configuration centered on Omarchy (Arch Linux + Hyprland), with a
shared Bash, Neovim, Git, Ghostty, and tmux experience on macOS.

GNU Stow manages links from each package into `$HOME`. Use `--no-folding` so
runtime-generated files can live beside stowed files without being written
back into this repository.

## Repository structure

| Package | Role |
| --- | --- |
| `bash` | Shared `.bash_profile`, `.bashrc`, environment, aliases, and functions |
| `bash-linux` | Omarchy/Linux Bash initialization and Linux helpers |
| `bash-macos` | Homebrew initialization and macOS helpers |
| `nvim` | Shared LazyVim configuration based on the current Omarchy setup |
| `git` | Shared Git configuration |
| `ghostty` | Shared Ghostty settings and optional OS override includes |
| `tmux` | Shared tmux configuration |
| `hypr` | Linux-only Hyprland user configuration |
| `omarchy` | Linux-only Omarchy shell settings and Ghostty override |
| `fcitx5` | Linux-only input-method configuration, excluding generated caches |
| `styx` | Linux-only machine-local configuration template |
| `macos` | macOS Git credential helper and Ghostty override |
| `packages` | Arch package list and macOS Brewfile; not a Stow package |

The packages intentionally own different paths. In particular, `bash` owns
the common files while `bash-linux` and `bash-macos` own only `linux.sh` and
`macos.sh`, respectively.

## Restore on Omarchy

Omarchy already provides many required applications. Install only what is
missing; the reference list is in `packages/arch.txt`.

```bash
git clone <repo> "$HOME/dotfiles"
cd "$HOME/dotfiles"

stow --no-folding --target="$HOME" bash bash-linux nvim git ghostty tmux
stow --no-folding --target="$HOME" hypr omarchy fcitx5 styx
```

The City 783 theme is an external dependency rather than vendored data:

```bash
omarchy theme install https://github.com/OldJobobo/omarchy-city-783-theme
```

`/usr/share/omarchy` remains package-managed and is never modified by this
repository. The Bash and Hyprland files load Omarchy defaults from there and
layer personal settings on top.

Styx contains only a template because its host, monitor, and input device are
machine-specific:

```bash
cp "$HOME/.config/styx/config.toml.example" "$HOME/.config/styx/config.toml"
$EDITOR "$HOME/.config/styx/config.toml"
```

Hyprland machine-specific overrides can be placed in
`~/.config/hypr/local.lua`; it is loaded when present and ignored by Git.

## Restore on macOS

Install Homebrew, clone the repository, and install the shared tools:

```bash
git clone <repo> "$HOME/dotfiles"
brew bundle --file="$HOME/dotfiles/packages/Brewfile"
cd "$HOME/dotfiles"

stow --no-folding --target="$HOME" bash bash-macos nvim git ghostty tmux macos
```

Font installation is intentionally separate because the selected Ghostty
fonts may come from taps or manual installs. Install `GohuFont 14 Nerd Font`
and `Galmuri11`, or change the shared Ghostty font list.

## Homebrew Bash as the macOS login shell

The system `/bin/bash` is old. Prefer the Homebrew Bash path reported by
Homebrew instead of hard-coding an architecture-specific path:

```bash
brew install bash
BREW_BASH="$(brew --prefix)/bin/bash"
grep -qxF "$BREW_BASH" /etc/shells || echo "$BREW_BASH" | sudo tee -a /etc/shells
chsh -s "$BREW_BASH"
```

Start a new terminal and verify:

```bash
echo "$SHELL"
bash --version
```

## Git and credentials

The shared `.gitconfig` contains aliases and normal user identity. The macOS
package supplies `~/.config/git/macos.inc`, which enables `osxkeychain`.
Linux does not install that file.

## Required packages

- Common: Bash, Git, GNU Stow, Neovim, Ghostty, tmux, ripgrep, fd, fzf, bat
- Omarchy: Hyprland, Omarchy shell, fcitx5, fcitx5-hangul, and Styx when used
- macOS: Homebrew and the tools declared in `packages/Brewfile`
- Fonts: `GohuFont 14 Nerd Font` and `Galmuri11`, or replacements configured
  in Ghostty

The reference manifests are `packages/arch.txt` and `packages/Brewfile`.

Never commit credential stores, access tokens, signing/private keys, `.env`
files, machine-specific host addresses, shell history, logs, caches, state, or
generated files. Keep secrets in the OS keychain, a password manager, or an
untracked local include:

- Bash: `~/.config/bash/local.sh`
- Git: `~/.config/git/local.inc`
- Ghostty: `~/.config/ghostty/local.conf`
- Hyprland: `~/.config/hypr/local.lua`

Review staged content before every push:

```bash
git diff --cached
git status --short
```

## Safely import an existing configuration

Do not run Stow over an existing real file or directory. Copy it into the
matching package first, compare it, and then move the original to a dated
backup:

```bash
cp -a "$HOME/.config/example/." example/.config/example/
diff -qr "$HOME/.config/example" example/.config/example
mv "$HOME/.config/example" "$HOME/.config/example.backup-$(date +%Y%m%d%H%M%S)"
stow --no-folding --target="$HOME" example
```

For a single file, use the same sequence with `cp`, `diff`, and `mv`. Do not
use `stow --adopt` unless the resulting repository diff has been reviewed;
adopt moves the existing files into the package.

## Dry-run, apply, and verify

Preview the exact link operations with verbose output:

```bash
stow --simulate --verbose=2 --no-folding --target="$HOME" \
  bash bash-linux nvim git ghostty tmux hypr omarchy fcitx5 styx
```

Apply by removing `--simulate`, then verify links and application syntax:

```bash
stow --verbose=2 --no-folding --target="$HOME" \
  bash bash-linux nvim git ghostty tmux hypr omarchy fcitx5 styx

bash -n "$HOME/.bashrc" "$HOME/.config/bash/"*.sh
git config --global --list --show-origin
nvim --headless -i NONE '+qa'
tmux -L dotfiles-check -f "$HOME/.config/tmux/tmux.conf" new-session -d
tmux -L dotfiles-check kill-server
hyprctl reload
hyprctl configerrors
```

On macOS, replace Linux-only packages with `bash-macos macos` in the Stow
commands and omit the Hyprland checks.

## Resolve a Stow conflict

If Stow reports an existing target, leave the repository untouched and move
the target aside:

```bash
mv "$HOME/.config/example" "$HOME/.config/example.backup-$(date +%Y%m%d%H%M%S)"
stow --no-folding --target="$HOME" example
```

To remove only links managed by a package:

```bash
stow --delete --no-folding --target="$HOME" example
```

Restore a backup by deleting the package's Stow links first and moving the
backup back to its original path. Stow does not delete the backup.
