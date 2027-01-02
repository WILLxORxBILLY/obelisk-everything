#!/usr/bin/env python3
"""Step 280 bundle: data.js and plates/01-mass-attack.svg from step 374's own bodies (checks/MassScan.py). Agent-written, Jan 2, 2027
(Maldacena session). Deterministic: replay.sh regenerates both byte for byte."""
import os, sys, json, itertools
os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
import numpy as np
from fractions import Fraction as Fr
here = os.path.dirname(os.path.abspath(__file__)); ck = os.path.join(here, "..", "checks"); sys.dont_write_bytecode = True; sys.path.insert(0, ck)
src = open(os.path.join(ck, "MassScan.py")).read().split("if __name__=='__main__':")[0]
ms = {"__name__": "mass374", "__file__": os.path.join(ck, "MassScan.py")}; exec(src, ms)
B = ms["bodies"](); table = ms["table"]
def sums(b, p): T = table(b); pt = int(p[3]); return Fr(int(T[3, 3]), pt), [Fr(int(T[3, a]), pt) for a in range(3)]
bodies = []
for n, (b, p) in B.items():
    N, P = sums(b, p); bodies.append({"name": n, "N": str(N), "P": [str(x) for x in P], "M2": str(N * N - sum(x * x for x in P))})
pairs = []
for (i, a), (j, b) in itertools.combinations_with_replacement(list(enumerate(B)), 2):
    N1, P1 = sums(*B[a]); N2, P2 = sums(*B[b]); dot = N1 * N2 - sum(x * y for x, y in zip(P1, P2))
    m1, m2 = N1 * N1 - sum(x * x for x in P1), N2 * N2 - sum(x * x for x in P2); f = (2 * dot * dot - m1 * m2) / (N1 * N2)
    pairs.append({"i": i, "j": j, "pull": str(f), "m1m2": str(m1 * m2), "dot": str(dot)})
open(os.path.join(here, "data.js"), "w").write("const BODIES = " + json.dumps(bodies) + ";\nconst PAIRS = " + json.dumps(pairs) + ";\n")
def esc(s): return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
def txt(x, y, s, size=12, col="#1d2433", anchor="start", w="normal"):
    return f'<text x="{x}" y="{y}" font-size="{size}" fill="{col}" text-anchor="{anchor}" font-weight="{w}" font-family="system-ui, sans-serif">{esc(s)}</text>'
W, H = 1180, 520; s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">', f'<rect width="{W}" height="{H}" fill="#fbfbfd"/>']
s.append(txt(24, 34, "Step 280. Step 374 attacked: what the law of gravity sees of a body", 20, w="bold"))
s.append(txt(24, 56, "Left: the 28 pulls of step 374's table against M1² M2²: one value of M² can pull three ways. Right: the pull on a thing at rest is N + P²/N.", 12, "#5b6577"))
x0, y0, pw, ph = 80, 450, 440, 360; xs = [float(Fr(p["m1m2"])) for p in pairs]; ys = [float(Fr(p["pull"])) for p in pairs]
xm, ym = max(xs), max(ys); sx, sy = pw / (xm + 1), ph / (ym + 1)
import math
for k in range(0, int(ym) + 2, 2): s.append(f'<line x1="{x0}" y1="{y0 - k * sy:.1f}" x2="{x0 + pw}" y2="{y0 - k * sy:.1f}" stroke="#eef0f4"/>'); s.append(txt(x0 - 6, y0 - k * sy + 4, str(k), 11, "#5b6577", "end"))
for k in range(0, int(xm) + 2, 32): s.append(txt(x0 + k * sx, y0 + 16, str(k), 11, "#5b6577", "middle"))
for p, x, y in zip(pairs, xs, ys):
    col = "#b4461f" if x == 0 else "#2f6f4f"; s.append(f'<circle cx="{x0 + x * sx:.1f}" cy="{y0 - y * sy:.1f}" r="5" fill="{col}" fill-opacity="0.6"/>')
s.append(txt(x0 + 12, y0 - 8 * sy - 8, "M1² M2² = 0 (a thing at full speed in the pair): pulls 0, 1, 2, 4, 8 and 9", 11, "#b4461f"))
s.append(txt(x0 + pw / 2, y0 + 34, "M1² M2² of the two bodies", 12, "#5b6577", "middle"))
s.append(f'<text x="{x0 - 38}" y="{y0 - ph / 2}" font-size="12" fill="#5b6577" text-anchor="middle" font-family="system-ui, sans-serif" transform="rotate(-90 {x0 - 38} {y0 - ph / 2})">pull (step 374\'s table)</text>')
# right: pull on a thing at rest
x1, y1, pw2 = 640, 110, 500
s.append(txt(x1, y1 - 20, "Each of step 374's bodies pulling a thing at rest", 13, w="bold"))
for k, b in enumerate(bodies):
    N = Fr(b["N"]); P2 = sum(Fr(x) ** 2 for x in b["P"]); pull = N + P2 / N; y = y1 + k * 44
    s.append(txt(x1, y + 4, b["name"], 12)); s.append(f'<rect x="{x1 + 250}" y="{y - 10}" width="{float(N) * 50:.1f}" height="9" fill="#2f6f4f"/>')
    s.append(f'<rect x="{x1 + 250}" y="{y + 1}" width="{float(pull) * 50:.1f}" height="9" fill="#b07a1f"/>')
    s.append(txt(x1 + 256 + float(max(N, pull)) * 50, y + 4, f"N = {N}, pull = {pull}", 11, "#5b6577"))
s.append(txt(x1, y1 + len(bodies) * 44 + 10, "green: N, one count; amber: the pull, N + P²/N. They agree only at rest.", 11, "#5b6577"))
s.append("</svg>")
open(os.path.join(here, "plates", "01-mass-attack.svg"), "w").write("\n".join(s) + "\n"); print("plate and data written")
