#!/usr/bin/env python3
"""Step 300 bundle: data.js and plates/01-join-mod-two.svg: records at each distance when joined records are unrolled with crossings
counted in whole numbers (run 109) or mod 2 (the register). Agent-written, Jan 2, 2027 (Maldacena session). Deterministic."""
import json, os
from collections import deque
here = os.path.dirname(os.path.abspath(__file__))
PATTERNS = {"two kinds": (2, [(0, 1), (0, 1), (0, 1)]), "four kinds": (4, [(0, 1), (0, 2), (0, 3), (1, 2), (2, 3), (3, 1)]),
            "six kinds (K33)": (6, [(0, 3), (0, 4), (0, 5), (1, 3), (1, 4), (1, 5), (2, 3), (2, 4), (2, 5)]),
            "six kinds (prism)": (6, [(0, 1), (1, 2), (2, 0), (3, 4), (4, 5), (5, 3), (0, 3), (1, 4), (2, 5)])}
def shells(nv, E, mod2, R):
    adj = {v: [] for v in range(nv)}
    for i, (u, v) in enumerate(E): adj[u].append((v, i)); adj[v].append((u, i))
    seen = {0}; tree = set(); q = deque([0])
    while q:
        u = q.popleft()
        for v, i in adj[u]:
            if v not in seen: seen.add(v); tree.add(i); q.append(v)
    gi = {e: k for k, e in enumerate([i for i in range(len(E)) if i not in tree])}; b = len(gi)
    start = (0, (0,) * b); dist = {start: 0}; q = deque([start])
    while q:
        node = q.popleft()
        if dist[node] >= R: continue
        v, h = node
        for w, e in adj[v]:
            hh = list(h)
            if e in gi: k = gi[e]; s = 1 if v == E[e][0] else -1; hh[k] = (hh[k] + s) % 2 if mod2 else hh[k] + s
            nx = (w, tuple(hh))
            if nx not in dist: dist[nx] = dist[node] + 1; q.append(nx)
    return [sum(1 for d in dist.values() if d == r) for r in range(R + 1)]
R = 12
data = {name: {"whole": shells(nv, E, False, R), "mod2": shells(nv, E, True, R)} for name, (nv, E) in PATTERNS.items()}
open(os.path.join(here, "data.js"), "w").write("const SHELLS = " + json.dumps(data) + ";\n")
def esc(s): return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
def txt(x, y, s, size=12, col="#1d2433", anchor="start", w="normal"):
    return f'<text x="{x}" y="{y}" font-size="{size}" fill="{col}" text-anchor="{anchor}" font-weight="{w}" font-family="system-ui, sans-serif">{esc(s)}</text>'
W, H = 1180, 470; s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">', f'<rect width="{W}" height="{H}" fill="#fbfbfd"/>']
s.append(txt(24, 34, "Step 300. Joined records unrolled: crossings counted in whole numbers (run 109) or mod 2 (the register)", 20, w="bold"))
s.append(txt(24, 56, "Records within r facts of one record, r = 0 to 12. Whole numbers grow without end; mod 2 every pattern closes into a finite world.", 12, "#5b6577"))
cols = {"two kinds": "#2f6f4f", "four kinds": "#b4461f", "six kinds (K33)": "#4a5fa8", "six kinds (prism)": "#8a6bb0"}
for p, (key, title, top) in enumerate((("whole", "whole numbers (run 109)", 2000), ("mod2", "mod 2 (the register)", 100))):
    x0, y0, w, h = 60 + p * 570, 90, 480, 300
    s.append(f'<rect x="{x0}" y="{y0}" width="{w}" height="{h}" fill="none" stroke="#d6dbe4"/>'); s.append(txt(x0, y0 - 8, title, 13, w="bold"))
    s.append(txt(x0 - 6, y0 + 10, str(top), 10, "#5b6577", "end")); s.append(txt(x0 - 6, y0 + h, "0", 10, "#5b6577", "end"))
    for name, c in cols.items():
        cum = 0; pts = []
        for r, n in enumerate(data[name][key]):
            cum += n; pts.append(f"{x0 + r * w / R:.1f},{y0 + h - min(cum, top) * h / top:.1f}")
        s.append(f'<polyline points="{" ".join(pts)}" fill="none" stroke="{c}" stroke-width="2.5"/>')
    for r in range(0, R + 1, 4): s.append(txt(x0 + r * w / R, y0 + h + 16, str(r), 10, "#5b6577", "middle"))
x = 60
for name, c in cols.items():
    s.append(f'<rect x="{x}" y="420" width="12" height="12" fill="{c}"/>'); s.append(txt(x + 18, 430, name, 11, "#5b6577")); x += 190
s.append(txt(60, 455, "Mod 2, four kinds close into 32 records: the Dyck graph (12 octagons on a surface of genus 3). Two kinds close into the cube, 8 records.", 11, "#5b6577"))
s.append("</svg>")
open(os.path.join(here, "plates", "01-join-mod-two.svg"), "w").write("\n".join(s) + "\n"); print("plate and data written")
