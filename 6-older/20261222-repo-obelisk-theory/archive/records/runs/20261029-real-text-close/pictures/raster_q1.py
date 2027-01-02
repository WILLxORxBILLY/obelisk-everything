"""tracker #97. Pure-Python PNG of the same picture as draw_q1.py (three panels, left to right:
the tent, the sector, the sweep), for viewers that cannot show SVG. No text; the caption is in the SVG and the memo.
Run: PYTHONPATH=package/src python raster_q1.py q1-three-drawings.png
"""
import sys, zlib, struct, math
from obelisk.geometry import Place
from obelisk.regions import member, DRAWINGS
CELLS = [Place(0.95, 0.0, 0.40), Place(-0.62, 0.0, 0.66)]   # same as draw_q1.py
XMIN, XMAX = -1.5, 1.5

PH = 120; PW = int(3.0 * PH); PAD = 16            # panel pixels, 1:1 (XMAX - XMIN = 3.0)
WIDTH, HEIGHT = 3 * (PW + PAD) + PAD, PH + 2 * PAD
WHITE, GREY, BLUE, DARK, RED = (255,255,255), (242,242,242), (207,224,245), (51,51,51), (192,57,43)
img = [[WHITE] * WIDTH for _ in range(HEIGHT)]

def data(ix, iy, panel):
    x = XMIN + (ix - (panel * (PW + PAD) + PAD)) / PW * (XMAX - XMIN)
    z = 1.0 - (iy - PAD) / PH
    return x, z

for panel, d in enumerate(DRAWINGS):
    x0 = panel * (PW + PAD) + PAD
    cache = {}
    for iy in range(PAD, PAD + PH):
        for ix in range(x0, x0 + PW):
            x, z = data(ix, iy, panel)
            if not 0.0 <= z <= 1.0: continue
            if abs(x) <= 1.0 - z:
                img[iy][ix] = GREY
            else:
                key = (round(x, 3), round(z, 3))
                if key not in cache:
                    q = Place(x, 0.0, z)
                    cache[key] = any(member(q, p, d) for p in CELLS)
                if cache[key]: img[iy][ix] = BLUE
    # cone edges and floor
    for t in range(0, 2 * PH):
        z = t / (2 * PH)
        for sgn in (-1, 1):
            x = sgn * (1.0 - z)
            ix = int(round(x0 + (x - XMIN) / (XMAX - XMIN) * PW)); iy = int(round(PAD + (1.0 - z) * PH))
            for dx in (-1, 0, 1):
                if 0 <= ix + dx < WIDTH and 0 <= iy < HEIGHT: img[iy][ix + dx] = DARK
    for ix in range(x0, x0 + PW): img[PAD + PH][ix] = (150,150,150)
    for p in CELLS:
        cx = x0 + (p.x - XMIN) / (XMAX - XMIN) * PW; cy = PAD + (1.0 - p.height) * PH
        for iy in range(int(cy) - 6, int(cy) + 7):
            for ix in range(int(cx) - 6, int(cx) + 7):
                if (ix - cx) ** 2 + (iy - cy) ** 2 <= 30 and 0 <= ix < WIDTH and 0 <= iy < HEIGHT: img[iy][ix] = RED

raw = b"".join(b"\x00" + bytes(c for px in row for c in px) for row in img)
def chunk(tag, body): return struct.pack(">I", len(body)) + tag + body + struct.pack(">I", zlib.crc32(tag + body) & 0xffffffff)
png = b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", WIDTH, HEIGHT, 8, 2, 0, 0, 0)) + chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b"")
open(sys.argv[1], "wb").write(png)
print(WIDTH, HEIGHT)
