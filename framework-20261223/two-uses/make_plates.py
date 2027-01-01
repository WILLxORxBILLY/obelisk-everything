#!/usr/bin/env python3
"""Plate and page data for step 260 (Maldacena session, Jan 1, 2027). Deterministic: the data come from
checks/TwoUsesScan.py (TWOUSES_DUMP), each point a register program built and checked there."""
import json, os, subprocess, sys, tempfile
here = os.path.dirname(os.path.abspath(__file__)); os.makedirs(os.path.join(here, "plates"), exist_ok=True)
tmp = tempfile.mktemp(suffix=".json")
subprocess.run([sys.executable, "-I", os.path.join(here, "..", "checks", "TwoUsesScan.py")], env=dict(os.environ, TWOUSES_DUMP=tmp), check=True, capture_output=True)
data = json.load(open(tmp)); os.remove(tmp)
agg = {}
for k, t, a in data:
    key = (k, t, a); agg[key] = agg.get(key, 0) + 1
pts = sorted([list(k) + [v] for k, v in agg.items()])
open(os.path.join(here, "data.js"), "w").write("const POINTS = " + json.dumps(pts, separators=(",", ":")) + ";\n")
F = 'font-family="Helvetica,Arial,sans-serif"'
def txt(x, y, s, size=13, fill="#1d2433", anchor="start", weight="normal"):
    s = s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
    return f'<text x="{x}" y="{y}" {F} font-size="{size}" fill="{fill}" text-anchor="{anchor}" font-weight="{weight}">{s}</text>'
W, H = 960, 540; x0, y0, sx, sy = 80, 470, 38, 6
tmax = max(t for _, t, _, _ in pts); amax = 4 * tmax - 1
s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">', f'<rect width="{W}" height="{H}" fill="#fbfbfd"/>',
     txt(30, 36, "Step 260. Two uses of x: products against turns, for every register program the scan built and checked", 18, weight="bold"),
     txt(30, 58, "Each point: the products of a program built and checked (an upper bound, not the least). Green: x once on each side; red: both in one thing.", 13, "#5b6577")]
for t in range(0, tmax + 1, 2):
    s.append(f'<line x1="{x0 + t * sx}" y1="{y0}" x2="{x0 + t * sx}" y2="{y0 - amax * sy - 10}" stroke="#eef0f4"/>'); s.append(txt(x0 + t * sx, y0 + 18, str(t), 11, "#5b6577", "middle"))
for a in range(0, amax + 1, 10):
    s.append(f'<line x1="{x0}" y1="{y0 - a * sy}" x2="{x0 + tmax * sx}" y2="{y0 - a * sy}" stroke="#eef0f4"/>'); s.append(txt(x0 - 8, y0 - a * sy + 4, str(a), 11, "#5b6577", "end"))
def line(f, col, dash, label):
    ts = [t for t in range(0, tmax + 1) if 0 <= f(t) <= amax + 2]
    pts_ = " ".join(f"{x0 + t * sx},{y0 - f(t) * sy}" for t in ts)
    return [f'<polyline points="{pts_}" fill="none" stroke="{col}" stroke-width="1.6" stroke-dasharray="{dash}"/>', txt(x0 + ts[-1] * sx + 6, y0 - f(ts[-1]) * sy, label, 11, col)]
s += line(lambda t: t, "#5b6577", "2,3", "turns"); s += line(lambda t: 2 * t, "#2f6f4f", "6,3", "2 turns"); s += line(lambda t: 4 * t - 1, "#b4461f", "6,3", "4 turns − 1")
for k, t, a, c in pts:
    col = "#2f6f4f" if k == "A" else "#b4461f"; dx = -5 if k == "A" else 5
    s.append(f'<circle cx="{x0 + t * sx + dx}" cy="{y0 - a * sy}" r="{min(2 + c ** 0.5, 7):.1f}" fill="{col}" fill-opacity="0.55"/>')
s.append(txt(x0 + tmax * sx / 2, y0 + 40, "turns", 12, "#5b6577", "middle")); s.append(txt(30, 250, "products", 12, "#5b6577"))
s.append(txt(30, 528, "Barrier (Lean, TwoUses.few_answers): with two uses a reading depends on at most as many answers as turns, so no degree or flat bound shows more than turns − 1.", 12))
s.append("</svg>")
open(os.path.join(here, "plates", "01-bounds.svg"), "w").write("\n".join(s) + "\n")
print("plate and data written:", len(data), "programs,", len(pts), "points")
