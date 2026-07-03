# Packages

These files describe the package state used to bootstrap this dotfiles setup.

- `packages/debian-installed-packages.tsv`: full package inventory captured from the current Debian machine with versions.
- `packages/debian-manual-packages.txt`: packages marked as manually installed on the current Debian machine.
- `packages/debian-apt-packages.txt`: curated Debian packages installed by `scripts/bootstrap-packages.sh`.
- `packages/macos-brew-formulas.txt`: Homebrew formula equivalents installed by `scripts/bootstrap-packages.sh`.

The bootstrap script intentionally does not install every package from the full Debian inventory. That list contains kernel, bootloader, base-system, and Debian-specific packages that should not be mirrored onto macOS or every Debian machine.

Run:

```sh
scripts/bootstrap-packages.sh
```

Preview without installing:

```sh
scripts/bootstrap-packages.sh --dry-run
```
