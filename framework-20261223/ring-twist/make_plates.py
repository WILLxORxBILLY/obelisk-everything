#!/usr/bin/env python3
"""Step 304 bundle: data.js (det(1 + A) round rings of 3 to 10, by step 236's bit) and plates/01-ring-twist.svg.
Agent-written, Jan 2, 2027 (Maldacena session). Deterministic: replay.sh regenerates both byte for byte."""
import itertools, json, os
from fractions import Fraction
here = os.path.dirname(os.path.abspath(__file__))
def det(M):
    n = len(M); M = [[Fraction(x) for x in r] for r in M]; d = Fraction(1)
    for c in range(n):
        p = next((r for r in range(c, n) if M[r][c] != 0), None)
        if p is None: return Fraction(0)
        if p != c: M[c], M[p] = M[p], M[c]; d = -d
        d *= M[c][c]
        for r in range(c + 1, n):
            f = M[r][c] / M[c][c]
            for k in range(c, n): M[r][k] -= f * M[c][k]
    return d
rows = {}
for L in range(3, 11):
    byh = {}
    for s in itertools.product((1, -1), repeat=L):
        A = [[0] * L for _ in range(L)]
        for k in range(L): i, j = k, (k + 1) % L; A[i][j] = s[k]; A[j][i] = -s[k]
        prod = 1
        for x in s: prod *= x
        byh[(-1) ** L * prod] = int(det([[int(i == j) + A[i][j] for j in range(L)] for i in range(L)]))
    rows[L] = {"twisted": byh[-1], "not": byh[1]}
open(os.path.join(here, "data.js"), "w").write("const RINGS = " + json.dumps(rows) + ";\n")
def esc(s): return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
def txt(x, y, s, size=12, col="#1d2433", anchor="start", w="normal"):
    return f'<text x="{x}" y="{y}" font-size="{size}" fill="{col}" text-anchor="{anchor}" font-weight="{w}" font-family="system-ui, sans-serif">{esc(s)}</text>'
W, H = 1180, 440; s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">', f'<rect width="{W}" height="{H}" fill="#fbfbfd"/>']
s.append(txt(24, 34, "Step 304. The ring sign with the most ways is step 236's twisted bit, on every even ring", 20, w="bold"))
s.append(txt(24, 56, "The number of the round, det(1 + A), round a ring of L links, for step 236's bit -1 (twisted) and +1. Bars on a root scale.", 12, "#5b6577"))
x0, y0, bw, hmax = 80, 360, 110, 260; top = max(max(v.values()) for v in rows.values()) ** 0.5
for k, L in enumerate(range(3, 11)):
    xg = x0 + k * (bw + 24)
    for j, (key, col) in enumerate((("twisted", "#b4461f"), ("not", "#7d8799"))):
        v = rows[L][key]; h = hmax * v ** 0.5 / top; xb = xg + j * bw / 2
        s.append(f'<rect x="{xb:.1f}" y="{y0 - h:.1f}" width="{bw / 2 - 6:.1f}" height="{h:.1f}" fill="{col}"/>'); s.append(txt(xb + (bw / 2 - 6) / 2, y0 - h - 4, str(v), 11, "#1d2433", "middle"))
    s.append(txt(xg + bw / 2, y0 + 18, f"ring of {L}" + (" (odd)" if L % 2 else ""), 12, anchor="middle"))
s.append(f'<rect x="80" y="395" width="12" height="12" fill="#b4461f"/>'); s.append(txt(98, 405, "step 236's bit -1 (twisted)", 11, "#5b6577"))
s.append(f'<rect x="320" y="395" width="12" height="12" fill="#7d8799"/>'); s.append(txt(338, 405, "step 236's bit +1", 11, "#5b6577"))
s.append(txt(80, 428, "Even rings: twisted wins, always by 4. Odd rings: the number does not hang on the sign, so step 236's bit stays free there.", 11, "#5b6577"))
s.append("</svg>")
open(os.path.join(here, "plates", "01-ring-twist.svg"), "w").write("\n".join(s) + "\n"); print("plate and data written")
