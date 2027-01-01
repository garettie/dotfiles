#!/usr/bin/env python3
"""Draws files/*/wallpaper-raw.png for the raw look: only the cat from the normal wallpaper, in the accent colour.
Needs numpy and Pillow. Rerun after changing the colours, then: charm-theme raw"""
import json
from pathlib import Path
import numpy as np
from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
PAL = json.loads((ROOT / "palette.json").read_text())
ACCENTS = {"purple": "Hazy", "magenta": "Blush", "green": "Guac"}
rgb = lambda h: np.array([int(h[i:i+2], 16) for i in (1, 3, 5)], float)

# The green wallpaper has the cat in its own colour, so it can be told apart from the line it sits on.
BOX, BACK, CAT, LINE = (1376, 450, 1470, 602), rgb(PAL["Pepper"]), np.array([232, 254, 150.]), np.array([0, 255, 178.])
part = np.asarray(Image.open(ROOT / "files/green/wallpaper.png").convert("RGB").crop(BOX), float) - BACK
share = np.linalg.lstsq(np.stack([CAT - BACK, LINE - BACK], 1), part.reshape(-1, 3).T, rcond=None)[0]
mask = Image.fromarray((share[0].reshape(part.shape[:2]).clip(0, 1) * 255).astype("uint8"))

# Twice the size. Going through a much larger hard-edged copy keeps the lines sharp.
w, h = mask.size
big = mask.resize((w * 16, h * 16), Image.Resampling.BICUBIC).point(lambda v: 255 if v > 127 else 0)
mask = big.resize((w * 2, h * 2), Image.Resampling.LANCZOS)
left, top, right, bottom = mask.point(lambda v: 255 if v > 60 else 0).getbbox()
mask = mask.crop((left, top, right, bottom))
for accent, colour in ACCENTS.items():
    im = Image.new("RGB", (1920, 1080), PAL["Pepper"])
    im.paste(Image.new("RGB", mask.size, PAL[colour]), ((1920 - mask.width) // 2, (1080 - mask.height) // 2), mask)
    im.save(ROOT / "files" / accent / "wallpaper-raw.png", optimize=True)
print("cat is", mask.size)
