#!/usr/bin/env python3
"""Draws files/*/wallpaper.png ("i use arch btw" with the cat) and wallpaper-raw.png (only the cat) in rmpc's gradient.
The shapes are in btw-mask.png (the whole drawing) and cat-mask.png (the cat at twice the size), white on black.
The colours are RMPC in build.py, left to right. Needs numpy and Pillow. Rerun after changing them, then: charm-theme full"""
import json, re
from pathlib import Path
import numpy as np
from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
PAL = json.loads((ROOT / "palette.json").read_text())
RMPC = eval(re.search(r"(?m)^RMPC = (\{.*\})$", (ROOT / "build.py").read_text())[1])      # build.py builds everything when imported
rgb = lambda h: np.array([int(h[i:i+2], 16) for i in (1, 3, 5)], float)

def draw(mask, colours):
    """The gradient runs from the left edge of the drawing to its right edge. Blended like build.py does, so it matches rmpc."""
    a = np.asarray(mask.convert("L"), float) / 255
    xs = np.flatnonzero((a > .1).any(0))
    t = ((np.arange(a.shape[1]) - xs[0]) / (xs[-1] - xs[0])).clip(0, 1)
    line = np.stack([np.interp(t, (0, .5, 1), c) for c in zip(*map(rgb, colours))], 1)
    back = rgb(PAL["Pepper"])
    return Image.fromarray((back + (line[None] - back) * a[..., None]).round().astype("uint8"))

whole, cat = (Image.open(ROOT / "wallpaper" / f) for f in ("btw-mask.png", "cat-mask.png"))
alone = Image.new("L", whole.size)
alone.paste(cat, ((whole.width - cat.width) // 2, (whole.height - cat.height) // 2))
for accent, names in RMPC.items():
    colours = [PAL[n] for n in names.split()]
    for mask, name in ((whole, "wallpaper.png"), (alone, "wallpaper-raw.png")):
        draw(mask, colours).save(ROOT / "files" / accent / name, optimize=True)
    print(accent, "done")
