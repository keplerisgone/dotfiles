# Packages

These files describe the package state used to bootstrap this dotfiles setup.

- `packages/debian-installed-packages.tsv`: full package inventory captured from the current Debian machine with versions.
- `packages/debian-manual-packages.txt`: packages marked as manually installed on the current Debian machine.
- `packages/debian-apt-packages.txt`: curated Debian packages installed by `scripts/bootstrap-packages.sh`.
- `packages/ubuntu-apt-packages.txt`: curated Ubuntu packages installed by `scripts/bootstrap-packages.sh`.
- `packages/rocky-dnf-packages.txt`: curated Rocky Linux packages installed by `scripts/bootstrap-packages.sh`.
- `packages/rocky-optional-dnf-packages.txt`: Rocky Linux packages installed only when they exist in the enabled repositories.
- `packages/macos-brew-formulas.txt`: Homebrew formula equivalents installed by `scripts/bootstrap-packages.sh`.

The bootstrap script intentionally does not install every package from the full Debian inventory. That list contains kernel, bootloader, base-system, and Debian-specific packages that should not be mirrored onto macOS, Ubuntu, Rocky Linux, or every Debian machine.

The zsh package lists install zsh and package-managed helpers such as autosuggestions and syntax highlighting where available. On macOS, Powerlevel10k is also installed through Homebrew. The bootstrap script also clones oh-my-zsh and Powerlevel10k into the user's home directory, changes the login shell to zsh, and links `zsh/.zshrc` into `~/.zshrc`. Use `--no-zsh` to skip the framework and shell setup, or `--no-chsh` to keep the current login shell.

Run:

```sh
scripts/bootstrap-packages.sh
```

Preview without installing:

```sh
scripts/bootstrap-packages.sh --dry-run
```
