"""tracker #97. Pure-Python PNG of draw_q0.py's picture (no text; caption in the SVG and the memo).
Run: PYTHONPATH=package/src python raster_q0.py q0-motion-under-our-rule.png
"""
import sys, zlib, struct
from obelisk.flow import FlowCell, FlowSetting, run
CELLS = [FlowCell("a", 0.95, 0.0, 0.40), FlowCell("b", -0.62, 0.0, 0.66)]
res = run(CELLS, FlowSetting(drawing="tent", max_step=0.02), max_time=3.0, max_steps=400)
XMIN, XMAX, H, PAD = -1.5, 1.5, 200, 16
W = int((XMAX - XMIN) * H); WIDTH, HEIGHT = W + 2 * PAD, H + 2 * PAD
WHITE, GREY, DARK, RED = (255,255,255), (242,242,242), (51,51,51), (192,57,43)
img = [[WHITE] * WIDTH for _ in range(HEIGHT)]
def px(x): return PAD + (x - XMIN) / (XMAX - XMIN) * W
def pz(z): return PAD + (1.0 - z) * H
def dot(cx, cy, col, r=5, hollow=False):
    for iy in range(int(cy) - r - 1, int(cy) + r + 2):
        for ix in range(int(cx) - r - 1, int(cx) + r + 2):
            d2 = (ix - cx) ** 2 + (iy - cy) ** 2
            if 0 <= ix < WIDTH and 0 <= iy < HEIGHT and d2 <= r * r and (not hollow or d2 >= (r - 2.2) ** 2):
                img[iy][ix] = col
def line(x0, y0, x1, y1, col, w=1):
    n = int(max(abs(x1 - x0), abs(y1 - y0)) * 2) + 1
    for k in range(n + 1):
        t = k / n; x = x0 + (x1 - x0) * t; y = y0 + (y1 - y0) * t
        for dx in range(-w, w + 1):
            for dy in range(-w, w + 1):
                ix, iy = int(round(x)) + dx, int(round(y)) + dy
                if 0 <= ix < WIDTH and 0 <= iy < HEIGHT: img[iy][ix] = col
for iy in range(PAD, PAD + H):
    z = 1.0 - (iy - PAD) / H
    for ix in range(PAD, PAD + W):
        x = XMIN + (ix - PAD) / W * (XMAX - XMIN)
        if abs(x) <= 1.0 - z: img[iy][ix] = GREY
line(px(0), pz(1), px(1), pz(0), DARK); line(px(0), pz(1), px(-1), pz(0), DARK); line(px(XMIN), pz(0), px(XMAX), pz(0), (150,150,150), 0)
for k, pts in res.trajectory.items():
    P = [(px(x), pz(h)) for (_, x, _, h, _) in pts]
    for (a, b) in zip(P, P[1:]): line(a[0], a[1], b[0], b[1], RED, 1)
    dot(*P[0], RED); dot(*P[-1], RED, hollow=True)
raw = b"".join(b"\x00" + bytes(c for p in row for c in p) for row in img)
def chunk(tag, body): return struct.pack(">I", len(body)) + tag + body + struct.pack(">I", zlib.crc32(tag + body) & 0xffffffff)
open(sys.argv[1], "wb").write(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", WIDTH, HEIGHT, 8, 2, 0, 0, 0)) + chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b""))
