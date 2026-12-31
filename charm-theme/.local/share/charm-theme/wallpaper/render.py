#!/usr/bin/env python3
"""Original blob wallpapers in the spirit of charm.land, drawn with CharmTone colours.
usage: render.py purple=OUT.png [magenta=OUT.png] [green=OUT.png] [--size 1920x1080] [--ss 2]
Several accents in one run share the slow part (the shapes)."""
import sys
import numpy as np
from concurrent.futures import ThreadPoolExecutor
from PIL import Image

opt = lambda name, default: sys.argv[sys.argv.index(name) + 1] if name in sys.argv else default
SS = int(opt("--ss", 2)); W, H = map(int, opt("--size", "1920x1080").split("x"))
OUTS = dict(a.split("=", 1) for a in sys.argv[1:] if "=" in a)
if not OUTS: sys.exit(__doc__)
F = np.float32
lin = lambda h: (np.array([int(h[i:i+2], 16) for i in (1, 3, 5)], F) / 255) ** 2.2
# Light, light rim, left body, middle rim, middle body, backdrop glow, backdrop tint, right body, right rim
TONES = {
    "purple":  "#FF60FF #FF84FF #EB5DFF #C259FF #9953FF #6B50FF #4A30D9 #4776FF #00A4FF",  # Dolly Blush Mochi Violet Plum Charple Jelly Thunder Malibu
    "magenta": "#FF6DAA #FF79D0 #FF4FBF #FF84FF #C337E0 #C337E0 #9C35E1 #9953FF #D46EFF",  # Tuna Cheeky Pony Blush Urchin Urchin Prince Plum Mauve
    "green":   "#00FFB2 #68FFD6 #12C78F #0ADCD9 #00A475 #10B1AE #18463D #007AB8 #5CDFEA",  # Julep Bok Guac Turtle Pickle Zinc Gator Damson Lichen
}
def use(accent):
    global PINK, BLUSH, MOCHI, VIOLET, PLUM, CHARPLE, JELLY, THUNDER, MALIBU
    PINK, BLUSH, MOCHI, VIOLET, PLUM, CHARPLE, JELLY, THUNDER, MALIBU = map(lin, TONES[accent].split())
BUTTER = lin("#FFFAF1"); INK = lin("#201F26")
mix = lambda a, b, t: a + (b - a) * t[..., None]
smooth = lambda a, b, x: (lambda t: t * t * (3 - 2 * t))(np.clip((x - a) / (b - a), 0, 1))

# Each layer: blur in px at 1080p, smooth-union amount, blobs (x, y, z, rx, ry). y is down, screen is 0..16 by 0..9.
LAYERS = [
    (30, .5, [(12.9, 1.0, 0, 2.6, 2.7), (15.3, 3.1, .2, 1.8, 2.2), (2.6, .5, 0, 2.3, 2.0), (9.6, .4, 0, 2.6, 2.2)]),
    (15, .3, [(1.0, -.2, 0, 1.7, 1.9), (12.6, 3.0, 0, 1.75, 2.15), (5.9, 2.7, .3, 1.25, 1.35)]),
    (7, .22, [(4.4, .5, 0, 1.75, 2.15), (14.3, .5, .4, 1.8, 1.75), (10.6, 2.3, 0, 1.6, 2.35)]),
    (1.4, .2, [(7.55, .75, 0, 1.95, 2.95), (5.7, -.9, .2, 1.7, 1.7), (16.0, -.6, 0, 1.6, 1.7)]),
]

def march(blobs, k, xs, ys):
    """Orthographic march. Returns hit mask, normal and depth."""
    X, Y = np.meshgrid(xs, ys)
    B = np.array(blobs, F)
    def sdf(x, y, z):
        acc = np.zeros_like(x)
        for bx, by, bz, rx, ry in B:
            q = np.sqrt(((x - bx) / rx) ** 2 + ((y - by) / ry) ** 2 + ((z - bz) / rx) ** 2)
            acc += np.exp(-np.clip((q - 1) * min(rx, ry), -8, 30) / k)
        return -k * np.log(np.maximum(acc, 1e-30))
    Z = np.full_like(X, 3.6)
    for _ in range(70):
        Z -= np.clip(sdf(X, Y, Z), -.3, 1) * .8
        Z = np.maximum(Z, -4)
    hit = Z > -3.2
    e = F(.012)
    n = np.stack([sdf(X + e, Y, Z) - sdf(X - e, Y, Z), sdf(X, Y + e, Z) - sdf(X, Y - e, Z), sdf(X, Y, Z + e) - sdf(X, Y, Z - e)], -1)
    n /= np.linalg.norm(n, axis=-1, keepdims=True) + 1e-9
    return hit, n, Z, X, Y

def shade(hit, n, Z, X, Y):
    across = smooth(3.5, 14.5, X + .55 * (Y - 1.5))               # pink on the left, blue on the right
    core = mix(mix(MOCHI * .60 + PLUM * .22, PLUM * .72 + CHARPLE * .18, smooth(0, .5, across)), THUNDER * .55 + CHARPLE * .38, smooth(.45, 1, across))
    rim = mix(mix(BLUSH, BLUSH * .55 + VIOLET * .45, smooth(0, .5, across)), MALIBU * .62 + BLUSH * .22 + BUTTER * .08, smooth(.5, 1, across))
    facing = np.clip(n[..., 2], 0, 1)
    fres = (1 - facing) ** 1.7
    below = np.clip(n[..., 1] * .5 + .5, 0, 1)                    # light comes up from underneath
    side = np.clip(-n[..., 0] * .5 + .5, 0, 1)
    c = core * (.46 + .44 * below + .18 * side)[..., None]
    c = mix(c, rim, np.clip(fres * (.12 + 1.15 * below ** 1.8), 0, 1))
    c += BUTTER * (fres ** 2.6 * below ** 3 * .40)[..., None]
    key = np.clip(n @ np.array([-.50, .30, .81], F), 0, 1)
    c += mix(PINK, MALIBU * .7 + VIOLET * .3, across) * (key ** 6 * .17)[..., None]
    return c * hit[..., None], hit.astype(F)

w, h = W * SS, H * SS
xs = (np.arange(w, dtype=F) + .5) / w * 16
ys = (np.arange(h, dtype=F) + .5) / h * 9
gx, gy = np.meshgrid(np.linspace(0, 1, W, dtype=F), np.linspace(0, 1, H, dtype=F))

DIM = .17                                                         # brightness of the blobs, 1 = like charm.land

def backdrop():
    """Charm's near-black with a faint coloured lift behind the blobs, so the desktop stays dark."""
    img = mix(INK * .95 + JELLY * .10, INK * .62, smooth(.05, .75, gy))
    return img + CHARPLE * (np.exp(-(((gx - .42) / .50) ** 2 + ((gy - .05) / .50) ** 2)) * .10)[..., None]

def blur(a, r):
    """Separable gaussian on float data (Pillow only blurs 8-bit), edges extended."""
    if r <= .2: return a
    m = int(3 * r) + 1
    for ax in (0, 1):
        a = np.moveaxis(a, ax, -1)
        p = np.pad(a, [(0, 0)] * (a.ndim - 1) + [(m, m)], mode="edge")
        f = np.fft.rfftfreq(p.shape[-1])
        p = np.fft.irfft(np.fft.rfft(p) * np.exp(-2 * (np.pi * f * r) ** 2), n=p.shape[-1])
        a = np.moveaxis(p[..., m:-m].astype(F), -1, ax)
    return a

imgs = {}
for name in OUTS:
    use(name); imgs[name] = backdrop()
top = ys[ys < 5.9]                                                # no blob reaches further down
pad = h - len(top)
fade = DIM * (1 - .55 * smooth(.30, .70, gy))
down = lambda x: np.pad(x, ((0, pad),) + ((0, 0),) * (x.ndim - 1)).reshape(H, SS, W, SS, *x.shape[2:]).mean((1, 3))
for soft, k, blobs in LAYERS:
    with ThreadPoolExecutor(10) as ex:
        shapes = list(ex.map(lambda r: march(blobs, F(k), xs, r), np.array_split(top, 24)))
        r = soft * H / 1080
        a = down(np.concatenate([p[0] for p in shapes]).astype(F))
        glow, a = blur(a, 60 * H / 1080), blur(a, r)
        for name in OUTS:
            use(name)
            c = blur(down(np.concatenate(list(ex.map(lambda p: shade(*p)[0], shapes)))), r)
            img = imgs[name] * (1 - .16 * glow * (1 - a))[..., None]   # soft contact shade behind each layer
            imgs[name] = img * (1 - a[..., None]) + c * fade[..., None]

# Four-point sparkle, like a glint on the front blob.
def sparkle(cx, cy, size, power):
    dx, dy = np.abs(gx * W - cx * W) / (size * H), np.abs(gy * H - cy * H) / (size * H)
    d = (np.maximum(dx, 1e-5) ** .52 + np.maximum(dy, 1e-5) ** .52)
    star = 1 - smooth(.93, 1.0, d)
    halo = np.exp(-(dx ** 2 + dy ** 2) * 2.2)
    return star * power, halo * power
for name, out in OUTS.items():
    use(name); img = imgs[name]
    for s in ((.300, .30, .060, 1.0), (.735, .55, .022, .8), (.560, .62, .012, .6)):
        star, halo = sparkle(*s)
        img += mix(PINK, BUTTER, np.full_like(halo, .55)) * (halo * .08)[..., None]
        img = mix(img, np.broadcast_to(BUTTER, img.shape), np.clip(star, 0, 1) * .6)
    img = np.clip(img, 0, 1) ** (1 / 2.2)
    img += (np.random.default_rng(7).normal(0, 1, (H, W, 1)) * .008).astype(F)   # fine grain, also hides banding
    Image.fromarray((np.clip(img, 0, 1) * 255 + .5).astype(np.uint8)).save(out)
