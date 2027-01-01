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

Pick a Charm wallpaper in Dux and the whole theme follows it. They are in `~/.config/dms/charm/wallpapers`, two for each colour:
the one with the text is the polished look, the one with only the cat is the raw look (flat bar, square corners, small gaps).
Each look remembers its own bar, gaps and motion settings, so change those in Dux while that look is on. They are saved in `looks.json`, which is not in this repo.
A small Dux plugin (`plugin/`, listed as "Charm wallpapers" in Dux's plugin settings) does this. Any other wallpaper leaves the colours alone.

The same plugin animates the change: the new colours run through the drawing, and between the two looks the cat jumps off its line to the middle, or back.
Dux's picker closes first, and the bar and gaps change as the cat lands. Wallpapers you replaced with your own picture aren't animated.
`CharmDrawing.qml` has the movement, `jump.js` the timing and `ink.frag` the colours. After editing them run `charm-theme full`, which restarts Dux.

The same from a terminal:

```sh
charm-theme green | magenta | purple   # change the accent
charm-theme raw | polished             # flat and square, or the usual look
charm-theme full | palette             # everything, or colours only
charm-theme status                     # check every piece
charm-theme restore                    # back to how it was before

charm-theme border on | off            # the launcher's border
charm-theme radius 10                  # corner size of the current look, 0 to 32
charm-theme wallpaper green FILE       # your own picture for that accent, "default" goes back. green-raw is the raw one
```

Change the border and corners with these commands, not in Dux, or the next accent switch undoes it. They are saved in `settings.json`.
Your own pictures are saved in `~/.local/share/charm-theme/wallpapers`, which is not in this repo.

It covers Dux, Hyprland borders, GTK, Qt, icons, kitty, alacritty, btop, cava, rmpc, yazi, Neovim, glow, Claude Code and the wallpaper.
Every Claude Code profile (`~/.claude` and any `~/.claude-NAME`) gets a theme called Crush. Open sessions change colour with the accent.

- Colours are in `build.py`, under `ACCENTS`. After editing, run it, then `charm-theme green`.
- Each accent also has a three-colour gradient, `RMPC` in `build.py`. It is on the focused window's border, the wallpapers, rmpc, cava, btop's graphs,
  the folder path in yazi, Neovim's dashboard, status line and markdown headings, progress bars and sliders in GTK apps, and words like "ultrathink" in Claude Code. Dux can't draw it, so it uses the flat accent.
  After changing it, run `build.py` and `wallpaper/btw.py`, then `charm-theme full`.
- Neovim's theme is `crush` (NvChad). `build.py` writes it, so change it there and not in `nvim/`. Code has the same colours as yazi's preview with every accent,
  the rest follows the accent, also in open windows. `lua/configs/charm.lua` in the nvim config draws the dashboard picture in the gradient and listens for accent changes.
- `icons.py` recolours Papirus folders. `wallpaper/btw.py` draws the default wallpapers, `files/*/wallpaper.png` and `wallpaper-raw.png`.
  and the pieces the plugin animates, including the compiled `ink.frag` (needs `qt6-shadertools`).
  `wallpaper/render.py` draws the older bubble ones. Both need numpy and Pillow.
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
