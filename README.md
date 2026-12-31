# dotfiles

App settings, shortcuts and theme for my laptop: CachyOS, Hyprland and Noctalia.

Everything has one look: slightly see-through windows, a frosted blur, and colours taken from the wallpaper.

Packages, login, sleep and other system settings are in a second repo,
[arch-smithy](https://github.com/PansuriyaRaj/arch-smithy).

## Install

Set up the system with arch-smithy first, because this repo installs no packages. Then:

```bash
git clone https://github.com/PansuriyaRaj/dotfiles.git ~/dotfiles
bash ~/dotfiles/install.sh
```

Log out and in again. Put your wallpapers in `~/Pictures/Wallpapers`; they are not part of this repo.

`install.sh` needs no sudo, deletes nothing, and is safe to run again. If you already have settings for an app,
it moves them to `~/.dotfiles-backup` first.

Some things are made for my laptop, such as the screen in `config/hypr/monitors.lua`. Check them before you use this
on another machine.

## What is inside

| Folder | What it sets |
|---|---|
| `config/hypr` | Hyprland: screens, shortcuts, look, window rules |
| `config/noctalia` | Noctalia: bar, launcher, panels, notifications, lock screen, theme |
| `config/kitty` | Terminal |
| `config/fish` | Shell used inside Kitty |
| `config/fastfetch` | Memory, disk, swap and a random saying when a terminal opens |
| `config/micro` | Text editor |
| `config/qt6ct` | Look of Qt apps |
| `config/pcmanfm`, `config/libfm` | File manager |
| `config/mimeapps.list` | Which app opens which file |
| `home` | Bash files |

## How it works

- `install.sh` links each folder in `config` into `~/.config`, so a change in either place is the same change.
  Files in `home` are linked into the home folder, with a dot in front.
- `mimeapps.list`, `pcmanfm` and `libfm` are copied instead, and only if they do not exist yet, because apps
  rewrite them all the time. Later changes to them must be copied back here by hand.
- Changes made in Noctalia's settings window are saved in `~/.local/state/noctalia/settings.toml`. That file is not
  in this repo, and it wins over the files here. To keep such a change, move it into `config/noctalia`.

## Shortcuts

All of them are in `config/hypr/keybinds.lua`.

### Open

| Keys | Action |
|---|---|
| Tap Super | Launcher |
| Super + Enter | Terminal |
| Super + Shift + Enter | File manager |
| Super + V | Clipboard history |
| Super + W | Find new wallpapers online |
| Super + Shift + W | Choose from your own wallpapers |
| Super + Esc | Log out, restart, shut down |

### Windows

| Keys | Action |
|---|---|
| Super + Q | Close |
| Super + F | Float, or put back |
| Super + Tab | Split windows, or one full-size window |
| Super + arrows | Move the focus |
| Super + Shift + arrows | Swap with the window next to it |
| Super + Alt + arrows | Resize |
| Alt + Tab | Switch between the windows of this workspace |
| Super + left mouse button | Move |
| Super + right mouse button | Resize |

### Workspaces

| Keys | Action |
|---|---|
| Super + 1 to 0 | Go to workspace 1 to 10 |
| Super + Shift + 1 to 0 | Send the window there |
| Super + Ctrl + Left / Right | Previous or next workspace |
| Super + Ctrl + Shift + Left / Right | The same, and take the window along |
| Super + S | Send the window to the other screen |
| Super + scroll | Go through the open workspaces |
| Super + ` | Show or hide the scratchpad, a hidden workspace |
| Super + Shift + ` | Send the window to the scratchpad |

### Screenshots

| Keys | Action |
|---|---|
| Print | An area |
| Super + Print | The whole screen |
| Shift + Print | The current window |

The volume, brightness and media keys work too.
