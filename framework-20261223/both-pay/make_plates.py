#!/usr/bin/env python3
"""Step 284 bundle: runs ../checks/BothPayScan.py with BOTHPAY_DUMP and writes data.js and plates/01-both-pay.svg.
Agent-written, Jan 2, 2027 (Maldacena session). Deterministic: replay.sh regenerates both byte for byte."""
import json, os, subprocess, sys, tempfile, collections
here = os.path.dirname(os.path.abspath(__file__))
with tempfile.TemporaryDirectory() as t:
    f = os.path.join(t, "d.json")
    subprocess.run([sys.executable, "-I", os.path.join(here, "..", "checks", "BothPayScan.py")], env={**os.environ, "BOTHPAY_DUMP": f}, check=True, stdout=subprocess.DEVNULL)
    d = json.load(open(f))
cert = json.load(open(os.path.join(here, "..", "checks", "BothPayCircuits.json")))
page = [{k: (hex(v) if k == "tt" else v) for k, v in c.items() if k in ("seed", "n", "p", "q", "fP", "fQ", "turns", "N", "degree", "P", "Q", "tt", "circuit", "out", "how")} for c in cert]
open(os.path.join(here, "data.js"), "w").write("const CHAINS = " + json.dumps(d["B"]) + ";\nconst CERT = " + json.dumps(page) + ";\n")
def esc(s): return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
def txt(x, y, s, size=12, col="#1d2433", anchor="start", w="normal"):
    return f'<text x="{x}" y="{y}" font-size="{size}" fill="{col}" text-anchor="{anchor}" font-weight="{w}" font-family="system-ui, sans-serif">{esc(s)}</text>'
W, H = 1180, 500; s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">', f'<rect width="{W}" height="{H}" fill="#fbfbfd"/>']
s.append(txt(24, 34, "Step 284. The factor 1 where both sides pay", 20, w="bold"))
s.append(txt(24, 56, "Left: comparings with no pure chain of one product per paid step (exact, 20 each). Right: 7 answers, both sides paying, by degree.", 12, "#5b6577"))
x0, y0 = 60, 110
for k, (p, q, no, tot) in enumerate(d["B"]):
    y = y0 + k * 44; s.append(txt(x0, y + 12, f"p = {p}, q = {q}" + ("  (one side pays once)" if min(p, q) == 1 else ""), 12))
    s.append(f'<rect x="{x0 + 190}" y="{y}" width="{tot * 14}" height="16" fill="#e6f2ec"/>'); s.append(f'<rect x="{x0 + 190}" y="{y}" width="{no * 14}" height="16" fill="#b4461f"/>')
    s.append(txt(x0 + 196 + tot * 14, y + 12, f"{no} of {tot} with no chain", 11, "#5b6577"))
s.append(txt(x0, y0 + len(d["B"]) * 44 + 14, "red: no pure chain exists (proved by elimination); the tables still give at most turns products there.", 11, "#5b6577"))
# right: outcomes by degree
cnt = collections.Counter((c[2], c[3]) for c in d["C"]); degs = sorted({c[2] for c in d["C"]}) or [0]
x1, y1, bw = 700, 110, 380
s.append(txt(x1, y1 - 14, f"{len(d['C'])} comparings, 7 answers, both sides paying", 13, w="bold"))
cols = {"shaped": "#2f6f4f", "unconstrained": "#7fb08f", "open": "#b4461f"}
mx = max([sum(cnt[(dg, h)] for h in cols) for dg in degs] + [1])
for k, dg in enumerate(degs):
    y = y1 + k * 44; x = x1 + 80; s.append(txt(x1, y + 12, f"degree {dg}", 12))
    for h, col in cols.items():
        n = cnt[(dg, h)]
        if n: w = bw * n / mx; s.append(f'<rect x="{x:.1f}" y="{y}" width="{w:.1f}" height="16" fill="{col}"/>'); s.append(txt(x + w / 2, y + 12, str(n), 10, "#fff", "middle")); x += w
ly = y1 + len(degs) * 44 + 10
for i, (h, col) in enumerate(cols.items()):
    s.append(f'<rect x="{x1 + i * 150}" y="{ly}" width="12" height="12" fill="{col}"/>'); s.append(txt(x1 + 18 + i * 150, ly + 10, {"shaped": "shaped search", "unconstrained": "unconstrained", "open": "not settled"}[h], 11, "#5b6577"))
s.append("</svg>")
open(os.path.join(here, "plates", "01-both-pay.svg"), "w").write("\n".join(s) + "\n"); print("plate and data written")
