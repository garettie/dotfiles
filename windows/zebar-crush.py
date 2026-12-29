#!/usr/bin/env python3
"""Builds the "overline-crush" Zebar bar: overline-zebar 1.1.1 with Crush colours, Iosevka
and square corners, set as the startup bar.

The original has no licence, so this repo holds only the changes. Install "overline-zebar"
from Zebar's marketplace first. sync.sh runs this; an existing overline-crush is left alone.

    zebar-crush.py <windows home folder>
"""
import json, os, re, shutil, sys

win = sys.argv[1]
src = os.path.join(win, "AppData/Roaming/zebar/downloads/mushfikurr.overline-zebar@1.1.1")
zebar = os.path.join(win, ".glzr/zebar")
dst = os.path.join(zebar, "overline-crush")

THEME = {"id": "crush", "name": "Crush", "colors": {
    "--border": "#3A3943", "--background": "#201F26", "--background-deeper": "#17161C",
    "--button": "#3A3943", "--button-border": "#4D4C57", "--primary": "#6B50FF",
    "--primary-border": "#8B75FF", "--primary-text": "#FFFAF1", "--text": "#ECEBF0",
    "--text-muted": "#BFBCC8", "--icon": "#8B75FF", "--success": "#00FFB2",
    "--danger": "#FF577D", "--warning": "#F5EF34"}}

if os.path.exists(dst):
    print("same     " + dst + " (delete it to rebuild)")
    sys.exit()
if not os.path.isdir(src):
    print("skipped  Zebar bar: install overline-zebar 1.1.1 from Zebar's marketplace, then run this again")
    sys.exit()

tmp = dst + ".tmp"
shutil.rmtree(tmp, ignore_errors=True)
shutil.copytree(src, tmp, copy_function=shutil.copyfile)

theme = json.dumps(THEME, separators=(",", ":"))
EDITS = [
    (r'themes:\[([^\]]{1,60})\],currentThemeId:"default",radius:"0\.5rem"',
     lambda m: 'themes:[%s,%s],currentThemeId:"crush",radius:"0rem"' % (theme, m.group(1))),
    (r'fontFamily:"Geist Mono",systemThemeSync:!1,lightThemeId:"latte",darkThemeId:"default"',
     lambda m: 'fontFamily:"Iosevka Nerd Font",systemThemeSync:!1,lightThemeId:"crush",darkThemeId:"crush"'),
]
patched = 0
for root, _, files in os.walk(os.path.join(tmp, "widgets")):
    for name in files:
        if not (name.startswith("index-") and name.endswith(".js")):
            continue
        path = os.path.join(root, name)
        with open(path, encoding="utf-8", newline="") as f:
            text = f.read()
        for pattern, new in EDITS:
            text, n = re.subn(pattern, new, text)
            if n != 1:
                sys.exit("overline-zebar has changed, could not theme " + path)
        with open(path, "w", encoding="utf-8", newline="") as f:
            f.write(text)
        patched += 1
if patched != 4:
    sys.exit("expected 4 widgets, found %d" % patched)


def edit_json(path, default, change):
    data = default
    if os.path.exists(path):
        with open(path, encoding="utf-8-sig") as f:
            data = json.load(f)
    change(data)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(json.dumps(data, indent=2, ensure_ascii=False) + "\n")


edit_json(os.path.join(tmp, "zpack.json"), {}, lambda d: d.update(
    name="overline-crush", description="Local copy of mushfikurr.overline-zebar 1.1.1 with a Crush theme."))
os.rename(tmp, dst)

settings = os.path.join(zebar, "settings.json")
if os.path.exists(settings):
    shutil.copyfile(settings, settings + ".before-sync")
edit_json(settings, {"$schema": "https://github.com/glzr-io/zebar/raw/v3.3.1/resources/settings-schema.json"},
          lambda d: d.update(startupConfigs=[{"pack": "overline-crush", "widget": "main", "preset": "default"}]))
print("built    " + dst + " (restart Zebar to see it)")
