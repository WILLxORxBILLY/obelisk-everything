#!/usr/bin/env python3
"""Step 288 bundle: data.js and plates/01-rule-of-sums.svg (pure arithmetic, no inputs). Agent-written, Jan 2, 2027 (Maldacena session).
Deterministic: replay.sh regenerates both byte for byte."""
import json, os, itertools
here = os.path.dirname(os.path.abspath(__file__))
rows = []
for n in range(1, 7):
    for npl in range(n + 1):
        nmi = n - npl
        rows.append([npl, nmi, (npl - nmi) ** 2, n * n, npl * npl + nmi * nmi])
open(os.path.join(here, "data.js"), "w").write("const ROWS = " + json.dumps(rows) + ";\n")
def esc(s): return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
def txt(x, y, s, size=12, col="#1d2433", anchor="start", w="normal"):
    return f'<text x="{x}" y="{y}" font-size="{size}" fill="{col}" text-anchor="{anchor}" font-weight="{w}" font-family="system-ui, sans-serif">{esc(s)}</text>'
W, H = 1180, 500; s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">', f'<rect width="{W}" height="{H}" fill="#fbfbfd"/>']
s.append(txt(24, 34, "Step 288. The rule of sums, read from the register", 20, w="bold"))
s.append(txt(24, 56, "Four ways of one meaning, by how many are plus. What a reading that adds over pairs gives, for three ways of counting an opposite pair.", 12, "#5b6577"))
x0, y0, bw = 120, 420, 150; n = 4; mx = 16
cols = [("opposite counts -1: (n+ - n-)^2, the square of the signed sum", "#b4461f", 2), ("every pair counts 1: n^2, no sign shows", "#5b6577", 3), ("agreements only: n+^2 + n-^2", "#2f6f4f", 4)]
for k, npl in enumerate(range(n + 1)):
    r = next(r for r in rows if r[0] == npl and r[1] == n - npl); xg = x0 + k * (bw + 40)
    s.append(txt(xg + bw / 2, y0 + 20, f"{npl} plus, {n - npl} minus", 12, anchor="middle"))
    for j, (lab, col, idx) in enumerate(cols):
        h = 300 * r[idx] / mx; xb = xg + j * (bw / 3)
        s.append(f'<rect x="{xb:.1f}" y="{y0 - h:.1f}" width="{bw / 3 - 6:.1f}" height="{h:.1f}" fill="{col}" fill-opacity="0.8"/>')
        s.append(txt(xb + (bw / 3 - 6) / 2, y0 - h - 4, str(r[idx]), 11, "#1d2433", "middle"))
for j, (lab, col, idx) in enumerate(cols):
    s.append(f'<rect x="{x0}" y="{78 + j * 18}" width="12" height="12" fill="{col}"/>'); s.append(txt(x0 + 18, 88 + j * 18, lab, 11, "#5b6577"))
s.append(txt(x0 + 560, 88, "Each answer compares two ways of one meaning: a pair that no act makes (pair_is_unmade).", 11, "#5b6577"))
s.append(txt(x0 + 560, 106, "Only the first is a square of a sum with signs (square_needs_minus): that is the rule of sums.", 11, "#5b6577"))
s.append("</svg>")
open(os.path.join(here, "plates", "01-rule-of-sums.svg"), "w").write("\n".join(s) + "\n"); print("plate and data written")
