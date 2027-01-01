#!/usr/bin/env python3
"""Draws files/*/wallpaper.png ("i use arch btw" with the cat) and wallpaper-raw.png (only the cat) in rmpc's gradient,
and the pieces the Dux plugin animates between them (plugin/text.png, cat.png, drawing.js, ink.frag.qsb).
The shapes are in text-mask.png and cat-mask.png (the cat at twice the size), white on black. The colours are RMPC in build.py, left to right.
Needs numpy, Pillow and qt6-shadertools. Rerun after changing something, then: charm-theme full"""
import json, re, subprocess
from pathlib import Path
import numpy as np
from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
PLUGIN = ROOT / "plugin"
PAL = json.loads((ROOT / "palette.json").read_text())
RMPC = eval(re.search(r"(?m)^RMPC = (\{.*\})$", (ROOT / "build.py").read_text())[1])      # build.py builds everything when imported
rgb = lambda h: np.array([int(h[i:i+2], 16) for i in (1, 3, 5)], float)
load = lambda name: np.asarray(Image.open(ROOT / "wallpaper" / name).convert("L"), float) / 255
def put(mask, x, y):
    page = np.zeros((1080, 1920)); page[y:y + mask.shape[0], x:x + mask.shape[1]] = mask
    return page
def ends(mask): xs = np.flatnonzero((mask > .1).any(0)); return int(xs[0]), int(xs[-1])

def draw(mask, colours):
    """The gradient runs from the left edge of the drawing to its right edge. Blended like build.py does, so it matches rmpc."""
    left, right = ends(mask)
    t = ((np.arange(1920) - left) / (right - left)).clip(0, 1)
    line = np.stack([np.interp(t, (0, .5, 1), c) for c in zip(*map(rgb, colours))], 1)
    back = rgb(PAL["Pepper"])
    return Image.fromarray((back + (line[None] - back) * mask[..., None]).round().astype("uint8"))

# The cat on a page with even sides and room for its tail to swing. Halved, it sits on the line; at full size it is the raw wallpaper.
text, shape = load("text-mask.png"), load("cat-mask.png")
big = np.zeros((276, 218)); big[2:2 + shape.shape[0], 33:33 + shape.shape[1]] = shape
SEAT, MIDDLE = (1368, 457), (851, 403)               # top left corner of that page in the two wallpapers
small = put(big.reshape(138, 2, 109, 2).mean((1, 3)), *SEAT)
masks = {"wallpaper.png": 1 - (1 - text) * (1 - small), "wallpaper-raw.png": put(big, *MIDDLE)}
for accent, names in RMPC.items():
    for name, mask in masks.items():
        draw(mask, [PAL[n] for n in names.split()]).save(ROOT / "files" / accent / name, optimize=True)
    print(accent, "done")

for name, mask in (("text.png", text), ("cat.png", big)):
    Image.fromarray((mask * 255).round().astype("uint8")).save(PLUGIN / name, optimize=True)
(PLUGIN / "drawing.js").write_text(f""".pragma library
// Made by wallpaper/btw.py. Positions are in pixels of the 1920x1080 wallpaper, [x, y] is the top left corner of cat.png.
const back = "{PAL["Pepper"]}";
const colours = {json.dumps({a: [PAL[n] for n in names.split()] for a, names in RMPC.items()})};
const cat = {{ size: [{big.shape[1]}, {big.shape[0]}], seat: {list(SEAT)}, middle: {list(MIDDLE)} }};
// where the gradient starts and ends, with the writing and with only the cat
const spread = {{ polished: {list(ends(masks["wallpaper.png"]))}, raw: {list(ends(masks["wallpaper-raw.png"]))} }};
""")
subprocess.run(["/usr/lib/qt6/bin/qsb", "--glsl", "100 es,120,150", "-o", PLUGIN / "ink.frag.qsb", PLUGIN / "ink.frag"], check=True)
