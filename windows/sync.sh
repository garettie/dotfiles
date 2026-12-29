#!/usr/bin/env bash
# Stow can't reach the Windows side, so this copies files there. Run it from WSL.
#
#   ./sync.sh        repo -> this machine (after a git pull)
#   ./sync.sh pull   this machine's WezTerm files -> repo (before a commit)
#
# It installs the WezTerm config and theme in Windows, and the Crush theme into every Claude
# Code profile in WSL (then pick Crush with /theme). A file that differs is kept as <name>.bak.
# Windows Terminal: merge terminal-crush.json into its settings by hand.
set -euo pipefail

repo=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
if [ -z "${WIN_HOME:-}" ]; then
  profile=$(cd /mnt/c && /mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe -NoProfile -Command \
    '[Environment]::GetFolderPath("UserProfile")' </dev/null | tr -d '\r')
  WIN_HOME=$(wslpath -u "$profile")
fi
[ -d "$WIN_HOME" ] || { echo "Windows home folder not found: $WIN_HOME" >&2; exit 1; }

put() { # put <from> <to>
  if cmp -s "$1" "$2"; then echo "same     $2"; return; fi
  mkdir -p "$(dirname "$2")"
  if [ -e "$2" ] && [ "${3:-}" != nobackup ]; then cp "$2" "$2.bak"; fi
  cp "$1" "$2"
  echo "updated  $2"
}

wez_repo="$repo/wezterm/.config/wezterm"
wez_win="$WIN_HOME/.config/wezterm"

case "${1:-push}" in
  push)
    # Themes first: WezTerm reloads as soon as wezterm.lua changes
    for f in "$wez_repo"/themes/*.lua; do put "$f" "$wez_win/themes/$(basename "$f")"; done
    put "$wez_repo/wezterm.lua" "$wez_win/wezterm.lua"
    for dir in "$HOME"/.claude "$HOME"/.claude-*; do
      [ -d "$dir" ] || continue
      put "$repo/claude/.claude/themes/crush.json" "$dir/themes/crush.json"
    done
    ;;
  pull) # git has the old versions, so no .bak files here
    for f in "$wez_win"/themes/*.lua; do put "$f" "$wez_repo/themes/$(basename "$f")" nobackup; done
    put "$wez_win/wezterm.lua" "$wez_repo/wezterm.lua" nobackup
    ;;
  *) echo "usage: $0 [push|pull]" >&2; exit 1 ;;
esac
