#!/usr/bin/env python3
"""Builds the icon themes Charm-purple, Charm-magenta and Charm-green: Papirus with its folders in the accent colour.
Reads Papirus from icons/ next to this file (or /usr/share/icons) and writes to icons/. Papirus is GPL-3.0, by the Papirus team."""
import json, re, shutil
from pathlib import Path
ROOT = Path(__file__).parent; OUT = ROOT / "icons"
BASE = next(p for p in (OUT / "Papirus", Path("/usr/share/icons/Papirus")) if p.is_dir())
SIZES = [22, 24, 32, 48, 64]

def mix(a, b, t):
    a, b = ([int(c[i:i+2], 16) for i in (1, 3, 5)] for c in (a, b))
    return "#" + "".join(f"{round(x + (y - x) * t):02x}" for x, y in zip(a, b))

for accent in ("purple", "magenta", "green"):
    main = json.loads((ROOT / "files" / accent / "dux-theme.json").read_text())["dark"]["primary"]      # same colour as Dux's sliders
    colours = {"#16a085": main, "#12806a": mix(main, "#201f26", .35), "#08382e": mix(main, "#201f26", .78)}   # front, back, symbol
    recolour = lambda text: re.sub("#[0-9a-fA-F]{6}", lambda m: colours.get(m[0].lower(), m[0]), text)
    theme = OUT / f"Charm-{accent}"
    if theme.exists(): shutil.rmtree(theme)
    count = 0
    for size in SIZES:
        src, dst = BASE / f"{size}x{size}/places", theme / f"{size}x{size}/places"; dst.mkdir(parents=True)
        for icon in src.iterdir():
            # Papirus points every plain name (folder.svg, user-home.svg) at its blue version; use the teal one, recoloured
            # (some go through a second name first, such as folder-videos -> folder-video -> folder-blue-video)
            end = icon
            while end.is_symlink() and "-blue" not in end.name: end = src / end.readlink().name
            if end == icon or "-blue" not in end.name: continue
            teal = src / end.name.replace("-blue", "-teal")
            if teal.exists(): (dst / icon.name).write_text(recolour(teal.read_text())); count += 1
        (theme / f"{size}x{size}@2x").symlink_to(f"{size}x{size}")
    dirs = [f"{s}x{s}{x}/places" for s in SIZES for x in ("", "@2x")]
    text = f"[Icon Theme]\nName=Charm {accent}\nComment=Papirus with folders in the Charm accent\nInherits=Papirus-Dark,breeze-dark,Adwaita,hicolor\nExample=folder\nFollowsColorScheme=true\nDirectories={','.join(dirs)}\n"
    for d in dirs:
        s = int(d.split("x")[0]); text += f"\n[{d}]\nContext=Places\nSize={s}\nType={'Scalable' if s == 64 else 'Fixed'}\n" + ("MinSize=56\nMaxSize=512\n" if s == 64 else "") + ("Scale=2\n" if "@2x" in d else "")
    (theme / "index.theme").write_text(text)
    print(f"Charm-{accent}: {count} folder icons in {main}")
