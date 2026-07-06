# Packages

These files describe the package state used to bootstrap this dotfiles setup.

- `packages/debian-installed-packages.tsv`: full package inventory captured from the current Debian machine with versions.
- `packages/debian-manual-packages.txt`: packages marked as manually installed on the current Debian machine.
- `packages/debian-apt-packages.txt`: curated Debian packages installed by `scripts/bootstrap-packages.sh`.
- `packages/ubuntu-apt-packages.txt`: curated Ubuntu packages installed by `scripts/bootstrap-packages.sh`.
- `packages/rocky-dnf-packages.txt`: curated Rocky Linux packages installed by `scripts/bootstrap-packages.sh`.
- `packages/macos-brew-formulas.txt`: Homebrew formula equivalents installed by `scripts/bootstrap-packages.sh`.

The bootstrap script intentionally does not install every package from the full Debian inventory. That list contains kernel, bootloader, base-system, and Debian-specific packages that should not be mirrored onto macOS, Ubuntu, Rocky Linux, or every Debian machine.

The zsh package lists install package-managed helpers such as autosuggestions, syntax highlighting, and Powerlevel10k where available. They do not install oh-my-zsh, change the login shell, or write `.zshrc`/theme configuration.

Run:

```sh
scripts/bootstrap-packages.sh
```

Preview without installing:

```sh
scripts/bootstrap-packages.sh --dry-run
```
