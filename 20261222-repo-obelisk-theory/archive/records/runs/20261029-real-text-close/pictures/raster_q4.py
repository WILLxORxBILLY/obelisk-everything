"""tracker #9 (core question 4: may L2, how strongly the system takes A as its reference, be computed from cells?).
Pure-Python PNG, two panels, the same four cells. Left: one tall bar beside the cone is the system's activation,
given from outside (an arrow enters it from the panel's edge); the cells carry nothing. Right: each cell carries a
small bar of its own (its activation), and lines from the small bars combine into the tall bar: computed from cells.
Run: python raster_q4.py q4-l2-from-cells.png
"""
import sys, zlib, struct, math
CELLS = [(0.95, 0.40), (0.80, 0.52), (1.10, 0.30), (-0.62, 0.66)]
CELL_ACT = [0.6, 0.9, 0.3, 0.5]        # made-up activations for the right panel
XMIN, XMAX = -1.5, 1.5
PH = 120; PW = int(3.0 * PH); PAD = 16; BARW = 70
WIDTH, HEIGHT = 2 * (PW + BARW + PAD) + PAD, PH + 2 * PAD
WHITE, GREY, DARK, RED, MID, BLUE = (255,255,255), (242,242,242), (51,51,51), (192,57,43), (120,120,120), (90,130,190)
img = [[WHITE] * WIDTH for _ in range(HEIGHT)]
def put(ix, iy, c):
    if 0 <= ix < WIDTH and 0 <= iy < HEIGHT: img[iy][ix] = c
def px(panel, x, z):
    return panel * (PW + BARW + PAD) + PAD + (x - XMIN) / (XMAX - XMIN) * PW, PAD + (1.0 - z) * PH
def disk(cx, cy, r, c):
    for iy in range(int(cy - r) - 1, int(cy + r) + 2):
        for ix in range(int(cx - r) - 1, int(cx + r) + 2):
            if (ix - cx) ** 2 + (iy - cy) ** 2 <= r * r: put(ix, iy, c)
def rect(x1, y1, x2, y2, c):
    for iy in range(int(y1), int(y2) + 1):
        for ix in range(int(x1), int(x2) + 1): put(ix, iy, c)
def line(x1, y1, x2, y2, c, w=0):
    n = int(max(abs(x2 - x1), abs(y2 - y1))) + 1
    for i in range(n + 1):
        t = i / n; x = x1 + (x2 - x1) * t; y = y1 + (y2 - y1) * t
        for dx in range(-w, w + 1):
            for dy in range(-w, w + 1): put(int(round(x)) + dx, int(round(y)) + dy, c)
def arrow(x1, y1, x2, y2, c):
    line(x1, y1, x2, y2, c)
    a = math.atan2(y2 - y1, x2 - x1)
    for s in (-1, 1): line(x2, y2, x2 - 7 * math.cos(a + s * 0.5), y2 - 7 * math.sin(a + s * 0.5), c)

for panel in range(2):
    x0 = panel * (PW + BARW + PAD) + PAD
    for iy in range(PAD, PAD + PH):
        for ix in range(x0, x0 + PW):
            x = XMIN + (ix - x0) / PW * (XMAX - XMIN); z = 1.0 - (iy - PAD) / PH
            if 0.0 <= z <= 1.0 and abs(x) <= 1.0 - z: img[iy][ix] = GREY
    for t in range(0, 2 * PH):
        z = t / (2 * PH)
        for sgn in (-1, 1):
            cx, cy = px(panel, sgn * (1.0 - z), z)
            for dx in (-1, 0, 1): put(int(round(cx)) + dx, int(round(cy)), DARK)
    for ix in range(x0, x0 + PW + BARW): put(ix, PAD + PH, (150,150,150))
    # the system's bar (outline), height 0.6 of full
    bx1, bx2 = x0 + PW + 30, x0 + PW + 50; btop, bbot = PAD + 10, PAD + PH
    level = bbot - 0.6 * (bbot - btop)
    rect(bx1, level, bx2, bbot, BLUE)
    for ix in range(int(bx1), int(bx2) + 1): put(ix, btop, DARK); put(ix, bbot, DARK)
    for iy in range(int(btop), int(bbot) + 1): put(int(bx1), iy, DARK); put(int(bx2), iy, DARK)
    if panel == 0:
        arrow(WIDTH / 2 - PAD / 2 - 2 if False else x0 + PW + BARW + PAD - 4, level - 2, bx2 + 3, level - 2, DARK)  # from the panel's right edge into the bar
    else:
        for (x, z), a in zip(CELLS, CELL_ACT):
            cx, cy = px(panel, x, z)
            rect(cx - 3, cy - 10 - 20 * a, cx + 3, cy - 10, BLUE)
            line(cx + 3, cy - 10 - 20 * a, bx1, level, MID)
    for x, z in CELLS:
        cx, cy = px(panel, x, z); disk(cx, cy, 5.5, RED)

raw = b"".join(b"\x00" + bytes(c for px_ in row for c in px_) for row in img)
def chunk(tag, body): return struct.pack(">I", len(body)) + tag + body + struct.pack(">I", zlib.crc32(tag + body) & 0xffffffff)
png = b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", WIDTH, HEIGHT, 8, 2, 0, 0, 0)) + chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b"")
open(sys.argv[1], "wb").write(png)
print(WIDTH, HEIGHT)
