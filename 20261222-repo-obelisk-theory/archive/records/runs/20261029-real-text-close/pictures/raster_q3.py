"""tracker #9 (core question 3: what is an agent now that cells are the units?). Pure-Python PNG, three panels,
the same four cells each time; the cone in grey; no drawing of the extra room (the question does not depend on it).
Left: one cell ringed (an agent is one cell). Middle: three nearby cells ringed together (an agent is a cluster of cells).
Right: hollow marks at a target pattern with arrows from the cells toward them (an agent is what moves cells toward a
target pattern and back to it when disturbed, and is not itself a cell).
Run: python raster_q3.py q3-what-is-an-agent.png
"""
import sys, zlib, struct, math
CELLS = [(0.95, 0.40), (0.80, 0.52), (1.10, 0.30), (-0.62, 0.66)]      # (x, height)
TARGET = [(0.70, 0.55), (0.62, 0.62), (0.80, 0.48), (-0.45, 0.72)]     # the reference pattern, right panel only
XMIN, XMAX = -1.5, 1.5
PH = 120; PW = int(3.0 * PH); PAD = 16
WIDTH, HEIGHT = 3 * (PW + PAD) + PAD, PH + 2 * PAD
WHITE, GREY, DARK, RED, MID = (255,255,255), (242,242,242), (51,51,51), (192,57,43), (120,120,120)
img = [[WHITE] * WIDTH for _ in range(HEIGHT)]

def put(ix, iy, c):
    if 0 <= ix < WIDTH and 0 <= iy < HEIGHT: img[iy][ix] = c
def px(panel, x, z):
    return panel * (PW + PAD) + PAD + (x - XMIN) / (XMAX - XMIN) * PW, PAD + (1.0 - z) * PH
def disk(cx, cy, r, c):
    for iy in range(int(cy - r) - 1, int(cy + r) + 2):
        for ix in range(int(cx - r) - 1, int(cx + r) + 2):
            if (ix - cx) ** 2 + (iy - cy) ** 2 <= r * r: put(ix, iy, c)
def ring(cx, cy, r, w, c):
    for iy in range(int(cy - r) - 1, int(cy + r) + 2):
        for ix in range(int(cx - r) - 1, int(cx + r) + 2):
            d2 = (ix - cx) ** 2 + (iy - cy) ** 2
            if (r - w) ** 2 <= d2 <= r * r: put(ix, iy, c)
def line(x1, y1, x2, y2, c, w=1):
    n = int(max(abs(x2 - x1), abs(y2 - y1))) + 1
    for i in range(n + 1):
        t = i / n; x = x1 + (x2 - x1) * t; y = y1 + (y2 - y1) * t
        for dx in range(-w, w + 1):
            for dy in range(-w, w + 1): put(int(round(x)) + dx, int(round(y)) + dy, c)
def arrow(x1, y1, x2, y2, c):
    line(x1, y1, x2, y2, c)
    a = math.atan2(y2 - y1, x2 - x1)
    for s in (-1, 1):
        line(x2, y2, x2 - 7 * math.cos(a + s * 0.5), y2 - 7 * math.sin(a + s * 0.5), c)

for panel in range(3):
    x0 = panel * (PW + PAD) + PAD
    for iy in range(PAD, PAD + PH):
        for ix in range(x0, x0 + PW):
            x = XMIN + (ix - x0) / PW * (XMAX - XMIN); z = 1.0 - (iy - PAD) / PH
            if 0.0 <= z <= 1.0 and abs(x) <= 1.0 - z: img[iy][ix] = GREY
    for t in range(0, 2 * PH):
        z = t / (2 * PH)
        for sgn in (-1, 1):
            cx, cy = px(panel, sgn * (1.0 - z), z)
            for dx in (-1, 0, 1): put(int(round(cx)) + dx, int(round(cy)), DARK)
    for ix in range(x0, x0 + PW): put(ix, PAD + PH, (150,150,150))
    if panel == 2:
        for (tx, tz), (x, z) in zip(TARGET, CELLS):
            hx, hy = px(panel, tx, tz); cx, cy = px(panel, x, z)
            ring(hx, hy, 6, 2, MID)
            a = math.atan2(hy - cy, hx - cx)
            arrow(cx + 8 * math.cos(a), cy + 8 * math.sin(a), hx - 8 * math.cos(a), hy - 8 * math.sin(a), MID)
    for x, z in CELLS:
        cx, cy = px(panel, x, z); disk(cx, cy, 5.5, RED)
    if panel == 0:
        cx, cy = px(panel, *CELLS[0]); ring(cx, cy, 12, 2, DARK)
    if panel == 1:
        xs = [px(panel, x, z) for x, z in CELLS[:3]]
        cx = sum(p[0] for p in xs) / 3; cy = sum(p[1] for p in xs) / 3
        r = max(math.hypot(p[0] - cx, p[1] - cy) for p in xs) + 11
        ring(cx, cy, r, 2, DARK)

raw = b"".join(b"\x00" + bytes(c for px_ in row for c in px_) for row in img)
def chunk(tag, body): return struct.pack(">I", len(body)) + tag + body + struct.pack(">I", zlib.crc32(tag + body) & 0xffffffff)
png = b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", WIDTH, HEIGHT, 8, 2, 0, 0, 0)) + chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b"")
open(sys.argv[1], "wb").write(png)
print(WIDTH, HEIGHT)
