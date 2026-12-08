# Omarchy dotfiles

Personal settings for Omarchy 4 with Hyprland Lua. GNU Stow links files from
this repository into the home directory. The repository must stay in place
after linking.

| Package | Settings |
| --- | --- |
| `hypr` | Hyprland bindings, appearance, displays, input, and startup |
| `omarchy` | Shell, menu, branding, Zed hooks, and Ghostty overrides |
| `theme` | Kepp Signal theme linked as one directory |
| `terminal`, `ghostty`, `starship` | Terminal emulators and prompt |
| `bash`, `bash-linux`, `git`, `nvim`, `tmux` | Shell and developer tools |
| `fcitx5` | Input method and Hangul settings |
| `styx` | Machine-local configuration template |

## Restore on Omarchy

Install Stow and any missing applications. Use `packages/arch.txt` as a
reference for packages that are already provided by Omarchy or installed on
the original system.

```bash
sudo pacman -S --needed stow
git clone https://github.com/keplerisgone/dotfiles.git "$HOME/dotfiles"
cd "$HOME/dotfiles"

packages=(bash bash-linux git nvim tmux hypr omarchy fcitx5 styx terminal ghostty starship gdrive-job)
stow --simulate --verbose=2 --no-folding --target="$HOME" "${packages[@]}"
```

On a fresh Omarchy installation, Stow may report conflicts with the default
files. Review the listed paths and move the conflicting files to a dated
backup. For example, if `hypr/bindings.lua` is listed:

```bash
backup="$HOME/.omarchy-config-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$backup/.config/hypr"
mv -- "$HOME/.config/hypr/bindings.lua" "$backup/.config/hypr/bindings.lua"
```

Repeat for the remaining conflicts, keeping their paths under the backup
directory. If a local Kepp Signal theme already exists, back up its entire
directory before linking the `theme` package. Once the preview succeeds, apply the links in the same shell:

```bash
stow --no-folding --target="$HOME" "${packages[@]}"
mkdir -p "$HOME/.config/omarchy/themes"
stow --simulate --target="$HOME" theme
stow --target="$HOME" theme
hyprctl reload
hyprctl configerrors
```

Review `~/.config/hypr/input.lua` before reloading if you use another keyboard
layout. The current configuration uses Colemak, Right Alt for Hangul, and Caps
Lock as Super. The display scale is detected automatically.

## Theme, fonts, and optional tools

- Kepp Signal is included. Select it with `omarchy theme set "Kepp Signal"`.
- City 783 is installed separately with
  `omarchy theme install https://github.com/OldJobobo/omarchy-city-783-theme`.
- Install GohuFont 14 Nerd Font Mono and, if needed, Galmuri11 in
  `~/.local/share/fonts/`. Run `fc-cache -f` after copying the font files.
- To restore the optional active-window plugin, use
  `omarchy plugin add https://github.com/crmne/omarchy-active-window.git`.
- The Zed theme and font hooks use `omazed` when installed.
- If you use Styx, copy `~/.config/styx/config.toml.example` to
  `~/.config/styx/config.toml` and set the host, monitor, and input device.

## Google Drive job sync

The `gdrive-job` Stow package installs a user service and timer for
`~/GoogleDrive/job` and `gdrive:job`. The timer waits ten minutes after a run
ends before starting another. Set up each machine with the same Google account.

On a machine with the old whole-Drive timer, disable it first.

```bash
systemctl --user disable --now gdrive-sync.timer
systemctl --user stop gdrive-sync.service
```

Install `rclone` if needed. Configure the `gdrive` remote on the device and
verify that it points at the account containing the existing `job` folder.

```bash
stow --no-folding --target="$HOME" gdrive-job
rclone config
rclone lsf gdrive:job --max-depth 1
mkdir -p "$HOME/GoogleDrive/job"
systemctl --user daemon-reload
```

If this device has no previous successful `job` bisync, initialize it once
before enabling the timer. The initial merge prefers the newer version of
files that differ and copies files found on either side. On a new device,
start with an empty local `job` directory to pull the existing Drive files.

```bash
rclone bisync "$HOME/GoogleDrive/job" gdrive:job \
  --config "$HOME/.config/rclone/rclone.conf" \
  --workdir "$HOME/.cache/rclone/bisync" \
  --disable ListR --checkers 16 --drive-pacer-min-sleep 20ms \
  --create-empty-src-dirs --drive-use-trash=true \
  --resilient --recover --log-level INFO --stats 1m --resync-mode newer
```

Once initialized, enable the scheduled sync.

```bash
systemctl --user enable --now gdrive-job-sync.timer
journalctl --user -u gdrive-job-sync.service -n 30
```

Keep the OAuth configuration and bisync history on each device. They are
stored under `~/.config/rclone` and `~/.cache/rclone/bisync` respectively.
Allow a sync to finish before editing the same file on a different device.

## Edit and update

Edit the linked files under `~/.config` or their originals in this repository.
Check `git status` and `git diff` before committing. Keep tokens, credentials,
host-specific settings, and runtime data out of the repository.

Some Omarchy commands and applications may replace a linked file with a regular
file. If that happens, compare the live file with its repository copy. Copy in
the changes you want to keep, move the live file to your backup directory, and
run Stow again for its package. Avoid `stow --adopt` during restore because it
would copy the target machine's defaults into the repository.
