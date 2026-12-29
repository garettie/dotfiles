#!/usr/bin/env bash
# Stow can't reach the Windows side, so this copies files there. Run it from WSL.
#
#   ./sync.sh        repo -> this machine (after a git pull)
#   ./sync.sh pull   this machine's Windows configs -> repo (before a commit)
#
# Copies the WezTerm, GlazeWM and tacky-borders configs, builds the Crush bar for Zebar, and
# puts the Crush theme into every Claude Code profile in WSL (then pick Crush with /theme).
# A file that differs is kept as <name>.before-sync.
# Windows Terminal: merge terminal-crush.json into its settings by hand.
# GlazeWM starts tacky-borders from %USERPROFILE%\Apps\tacky-borders\tacky-borders.exe
# (Windows 10 only; Windows 11 uses GlazeWM's own borders).
set -euo pipefail

repo=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
if [ -z "${WIN_HOME:-}" ]; then
  profile=$(cd /mnt/c && /mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe -NoProfile -Command \
    '[Environment]::GetFolderPath("UserProfile")' </dev/null | tr -d '\r')
  WIN_HOME=$(wslpath -u "$profile")
fi
[ -d "$WIN_HOME" ] || { echo "Windows home folder not found: $WIN_HOME" >&2; exit 1; }

# <package in this repo>:<path under the Windows home folder>
# Themes come before wezterm.lua, because WezTerm reloads as soon as that changes
files=()
while read -r theme; do files+=("wezterm:.config/wezterm/themes/$theme"); done < <(
  cd "$([ "${1:-push}" = pull ] && echo "$WIN_HOME" || echo "$repo/wezterm")/.config/wezterm/themes" && ls -- *.lua)
files+=(
  wezterm:.config/wezterm/wezterm.lua
  glazewm:.glzr/glazewm/config.yaml
  tacky-borders:.config/tacky-borders/config.yaml
)

put() { # put <from> <to> [nobackup]
  if [ ! -e "$1" ]; then echo "missing  $1"; return; fi
  if cmp -s "$1" "$2"; then echo "same     $2"; return; fi
  mkdir -p "$(dirname "$2")"
  if [ -e "$2" ] && [ "${3:-}" != nobackup ]; then cp "$2" "$2.before-sync"; fi
  cp "$1" "$2"
  echo "updated  $2"
}

case "${1:-push}" in
  push)
    for f in "${files[@]}"; do put "$repo/${f%%:*}/${f#*:}" "$WIN_HOME/${f#*:}"; done
    python3 "$repo/windows/zebar-crush.py" "$WIN_HOME"
    for dir in "$HOME"/.claude "$HOME"/.claude-*; do
      [ -d "$dir" ] || continue
      put "$repo/claude/.claude/themes/crush.json" "$dir/themes/crush.json"
    done
    ;;
  pull) # git has the old versions, so no .bak files here
    for f in "${files[@]}"; do put "$WIN_HOME/${f#*:}" "$repo/${f%%:*}/${f#*:}" nobackup; done
    ;;
  *) echo "usage: $0 [push|pull]" >&2; exit 1 ;;
esac
