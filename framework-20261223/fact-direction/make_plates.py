#!/usr/bin/env python3
"""Step 308 bundle: data.js (which acts with counts come back, and when) and plates/01-fact-direction.svg.
Agent-written, Jan 2, 2027 (Maldacena session). Deterministic: replay.sh regenerates both byte for byte."""
import json, os
here = os.path.dirname(os.path.abspath(__file__))
def cm(a, b): return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])
def order(u, v, upto=48):
    z = (u, v); nz = u * u + v * v; z2 = cm(z, z); p = (1, 0); q = 1
    for n in range(1, upto + 1):
        p = cm(p, z2); q *= nz
        if p == (q, 0): return n
    return 0
N = 6; grid = [[order(u, v) if (u, v) != (0, 0) else -1 for v in range(-N, N + 1)] for u in range(-N, N + 1)]
worlds = {"1": 4, "2": 32, "4": 256, "8": 2048}
open(os.path.join(here, "data.js"), "w").write("const DATA = " + json.dumps({"N": N, "grid": grid, "worlds": worlds}) + ";\n")
def esc(s): return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
def txt(x, y, s, size=12, col="#1d2433", anchor="start", w="normal"):
    return f'<text x="{x}" y="{y}" font-size="{size}" fill="{col}" text-anchor="{anchor}" font-weight="{w}" font-family="system-ui, sans-serif">{esc(s)}</text>'
W, H = 1180, 500; s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">', f'<rect width="{W}" height="{H}" fill="#fbfbfd"/>']
s.append(txt(24, 34, "Step 308. A fact counts in whole numbers only if its tie is a turn that never comes back", 20, w="bold"))
s.append(txt(24, 56, "Acts with counts u + v w (u across, v down, -6 to 6). Light: comes back (the number is its order). Dark: never comes back.", 12, "#5b6577"))
c = 26; x0, y0 = 60, 90
for i, u in enumerate(range(-N, N + 1)):
    for j, v in enumerate(range(-N, N + 1)):
        o = grid[i][j]
        if o == -1: col, lab = "#ffffff", ""
        elif o: col, lab = "#e6e9ef", str(o)
        else: col, lab = "#b4461f", ""
        s.append(f'<rect x="{x0 + i * c}" y="{y0 + j * c}" width="{c - 2}" height="{c - 2}" fill="{col}"/>')
        if lab: s.append(txt(x0 + i * c + (c - 2) / 2, y0 + j * c + 16, lab, 10, "#1d2433", "middle"))
s.append(txt(x0, y0 + 13 * c + 18, "u = -6", 10, "#5b6577")); s.append(txt(x0 + 13 * c - 2, y0 + 13 * c + 18, "u = 6", 10, "#5b6577", "end"))
x1 = 470
s.append(txt(x1, 110, "Run 109's least pattern, each fact its own turn of order k:", 13, w="bold"))
for r, (k, n) in enumerate(worlds.items()):
    s.append(txt(x1, 140 + r * 26, f"order {k}: {n} records, a closed world", 12))
s.append(txt(x1, 140 + 4 * 26, "never comes back: run 109's net, without end, three directions", 12, "#b4461f"))
s.append(txt(x1, 270, "The register's own acts are the light ones on the axes and the two slants:", 12, "#5b6577"))
s.append(txt(x1, 290, "left alone (order 1), done twice (order 2), the act as it always was (order 4).", 12, "#5b6577"))
s.append(txt(x1, 310, "A round of m things, counts (1, m) (step 450), m >= 2, never comes back.", 12, "#5b6577"))
s.append(txt(x1, 340, "So whole-number directions need rounds of two or more, if ways add (step 450's premise).", 12))
s.append("</svg>")
open(os.path.join(here, "plates", "01-fact-direction.svg"), "w").write("\n".join(s) + "\n"); print("plate and data written")
