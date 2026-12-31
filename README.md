# Desktop setup

CachyOS, Hyprland (Lua config) and Dux Shell. Each folder is a [stow](https://www.gnu.org/software/stow/) package that links into `~`.
This page covers the parts that run the current desktop. The other folders are plain app configs.

| Folder | What it does |
| --- | --- |
| `hyprland-lua` | Hyprland. `config/` is the CachyOS base, `overrides/` is mine, `dux.lua` smooths the login. |
| `dux` | `dux-start` starts Dux at login. `dux-login-wallpaper` shows the wallpaper until Dux has drawn. |
| `uwsm` | Session variables, including the cursor theme. |
| `charm-theme` | One command that themes the whole desktop, and can undo it. |

## Upkeep

Normal system updates are enough. After a big one, run `charm-theme status`.

- Something looks unthemed: `charm-theme green` (or `magenta`, `purple`) applies it again.
- The theme is causing trouble: `charm-theme restore` takes it off.
- Hyprland shows a config error: it names the file and line. The files are in `hyprland-lua`.
- Wrong cursor: check the two theme names in `uwsm/.config/uwsm/env`, then log out and in.

`dux/copied/` holds copies, not links, because Dux rewrites those files itself and the login screen has to read its settings.
Refresh them after changing Dux settings:

```sh
cp ~/.config/dms/settings.json ~/dotfiles/dux/copied/
cp ~/.config/hypr/dms/*.lua ~/dotfiles/dux/copied/hypr-dms/
```

## charm-theme

Pick a Charm wallpaper in Dux and the whole theme follows its colour. The three wallpapers are in `~/.config/dms/charm/wallpapers`.
A small Dux plugin (`plugin/`, listed as "Charm wallpapers" in Dux's plugin settings) does this. Any other wallpaper leaves the colours alone.

The same from a terminal:

```sh
charm-theme green | magenta | purple   # change the accent
charm-theme full | palette             # everything, or colours only
charm-theme status                     # check every piece
charm-theme restore                    # back to how it was before
```

It covers Dux, Hyprland borders, GTK, Qt, icons, kitty, alacritty, btop, cava, rmpc, yazi, glow and the wallpaper.

- Colours are in `build.py`, under `ACCENTS`. After editing, run it, then `charm-theme green`.
- `icons.py` recolours Papirus folders. `wallpaper/render.py` draws the wallpapers (needs numpy and Pillow).
- Papirus is not in this repo. To have it updated by the system, install `papirus-icon-theme`, delete `Papirus` and `Papirus-Dark` from
  both `~/.local/share/charm-theme/icons` and `~/.local/share/icons`, then run `icons.py` and `charm-theme green`.
- `original/` is what `restore` puts back.

## New machine

```sh
sudo pacman -S stow hyprland uwsm swaybg dux-shell dux-greeter adw-gtk-theme qt6ct papirus-icon-theme otf-commit-mono-nerd bibata-cursor-theme
cd ~/dotfiles
mkdir -p ~/.config/dms ~/.config/hypr/dms
cp dux/copied/settings.json ~/.config/dms/
cp dux/copied/hypr-dms/*.lua ~/.config/hypr/dms/
stow --no-folding hyprland-lua dux uwsm charm-theme kitty cava rmpc yazi
~/.local/share/charm-theme/icons.py
charm-theme full green        # from inside Hyprland, with Dux running
```

`hyprland.lua` loads `charm.lua`, which the last command creates, so Hyprland reports that file missing until then.
