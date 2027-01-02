#!/usr/bin/env python3
"""Step 292 bundle: data.js and plates/01-net-blind.svg. The pass sets are the ones checks/NetBlindScan.py asserts (A, B, D).
Agent-written, Jan 2, 2027 (Maldacena session). Deterministic: replay.sh regenerates both byte for byte."""
import json, os
from fractions import Fraction as F
here = os.path.dirname(os.path.abspath(__file__))
grid = [F(k, 4) for k in range(-4, 5)]
panels = [("462 as it stands: lists not netted", lambda m, n: (m, n) == (-1, 0)),
          ("462's demand, lists netted first", lambda m, n: True),
          ("462's second demand, lists netted", lambda m, n: n == 0),
          ("netting never changes the count", lambda m, n: (m, n) == (-1, 0))]
data = {"grid": [str(g) for g in grid], "panels": [[t, [[int(f(m, n)) for n in grid] for m in grid]] for t, f in panels]}
open(os.path.join(here, "data.js"), "w").write("const DATA = " + json.dumps(data) + ";\n")
def esc(s): return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
def txt(x, y, s, size=12, col="#1d2433", anchor="start", w="normal"):
    return f'<text x="{x}" y="{y}" font-size="{size}" fill="{col}" text-anchor="{anchor}" font-weight="{w}" font-family="system-ui, sans-serif">{esc(s)}</text>'
W, H = 1180, 430; c = 22; s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">', f'<rect width="{W}" height="{H}" fill="#fbfbfd"/>']
s.append(txt(24, 34, "Step 292. What may an opposite pair count? Step 462's demand, with and without netting", 20, w="bold"))
s.append(txt(24, 56, "Each square is a rule: a fact counts 1, an opposite pair m (across), a name n (down), from -1 to 1 by quarters. Dark: the rule passes.", 12, "#5b6577"))
for k, (title, f) in enumerate(panels):
    x0 = 40 + k * 285; y0 = 110
    s.append(txt(x0, y0 - 18, title, 12, w="bold"))
    for i, m in enumerate(grid):
        for j, n in enumerate(grid):
            ok = f(m, n); s.append(f'<rect x="{x0 + i * c}" y="{y0 + j * c}" width="{c - 2}" height="{c - 2}" fill="{"#b4461f" if ok else "#e6e9ef"}"/>')
    s.append(txt(x0, y0 + 9 * c + 16, "m = -1", 10, "#5b6577")); s.append(txt(x0 + 9 * c - 2, y0 + 9 * c + 16, "m = 1", 10, "#5b6577", "end"))
    s.append(txt(x0 - 4, y0 + 12, "n=-1", 9, "#5b6577", "end")); s.append(txt(x0 - 4, y0 + 9 * c - 6, "n=1", 9, "#5b6577", "end"))
s.append(txt(40, 375, "Not netted, only (m, n) = (-1, 0) makes a sure answer sure. Netted, every rule does, since the minus list is empty; the second demand then fixes only n.", 12, "#5b6577"))
s.append(txt(40, 395, "The one rule that does not care whether a way and its opposite are taken out first is (-1, 0) (NetBlind.blind_iff, Lean).", 12, "#5b6577"))
s.append("</svg>")
open(os.path.join(here, "plates", "01-net-blind.svg"), "w").write("\n".join(s) + "\n"); print("plate and data written")
