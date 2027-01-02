#!/usr/bin/env python3
"""Step 276 bundle: runs ../checks/BillFrontierScan.py with BILLFRONTIER_DUMP and writes data.js and plates/01-bill-frontier.svg.
Agent-written, Jan 2, 2027 (Maldacena session). Deterministic: replay.sh regenerates both byte for byte."""
import json, os, subprocess, sys, tempfile
here = os.path.dirname(os.path.abspath(__file__))
with tempfile.TemporaryDirectory() as t:
    f = os.path.join(t, "d.json")
    subprocess.run([sys.executable, "-I", os.path.join(here, "..", "checks", "BillFrontierScan.py")], env={**os.environ, "BILLFRONTIER_DUMP": f}, check=True, stdout=subprocess.DEVNULL)
    d = json.load(open(f))
cert = json.load(open(os.path.join(here, "..", "checks", "BillFrontierCircuits.json")))
page = [{**c, "tt": hex(c["tt"])} for c in cert]   # as a hex string: JavaScript numbers cannot hold 2^256
open(os.path.join(here, "data.js"), "w").write("const ONESIDE = " + json.dumps(d["A"]) + ";\nconst CERT = " + json.dumps(page) + ";\n")
def esc(s): return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
def txt(x, y, s, size=12, col="#1d2433", anchor="start", w="normal"):
    return f'<text x="{x}" y="{y}" font-size="{size}" fill="{col}" text-anchor="{anchor}" font-weight="{w}" font-family="system-ui, sans-serif">{esc(s)}</text>'
W, H = 1180, 520; s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">', f'<rect width="{W}" height="{H}" fill="#fbfbfd"/>']
s.append(txt(24, 34, "Step 276. The bill's open questions: the factor 1 beyond six answers", 20, w="bold"))
s.append(txt(24, 56, "Left: proved, paid turns on one side (products against turns). Right: comparings with 7 and 8 answers, where their least count lies.", 12, "#5b6577"))
# left: one side
x0, y0, pw, ph = 70, 450, 430, 360; A = d["A"]; tmax = max(p + f for p, f, a, dg in A); amax = tmax
sx, sy = pw / tmax, ph / amax
for k in range(0, tmax + 1, 2):
    s.append(f'<line x1="{x0 + k * sx:.1f}" y1="{y0}" x2="{x0 + k * sx:.1f}" y2="{y0 - ph}" stroke="#eef0f4"/>'); s.append(txt(x0 + k * sx, y0 + 16, str(k), 11, "#5b6577", "middle"))
    s.append(f'<line x1="{x0}" y1="{y0 - k * sy:.1f}" x2="{x0 + pw}" y2="{y0 - k * sy:.1f}" stroke="#eef0f4"/>'); s.append(txt(x0 - 6, y0 - k * sy + 4, str(k), 11, "#5b6577", "end"))
s.append(f'<line x1="{x0}" y1="{y0}" x2="{x0 + tmax * sx:.1f}" y2="{y0 - tmax * sy:.1f}" stroke="#b4461f" stroke-dasharray="5 3"/>')
s.append(txt(x0 + tmax * sx - 4, y0 - tmax * sy - 6, "products = turns", 11, "#b4461f", "end"))
cnt = {}
for p, f, a, dg in A: cnt[(p + f, a)] = cnt.get((p + f, a), 0) + 1
for (t, a), c in sorted(cnt.items()):
    s.append(f'<circle cx="{x0 + t * sx:.1f}" cy="{y0 - a * sy:.1f}" r="{2.5 + 1.2 * c ** 0.5:.1f}" fill="#2f6f4f" fill-opacity="0.55"/>')
s.append(txt(x0 + pw / 2, y0 + 34, "turns (paid + fixed)", 12, "#5b6577", "middle"))
s.append(f'<text x="{x0 - 38}" y="{y0 - ph / 2}" font-size="12" fill="#5b6577" text-anchor="middle" font-family="system-ui, sans-serif" transform="rotate(-90 {x0 - 38} {y0 - ph / 2})">products of the Horner chain</text>')
s.append(txt(x0 + 10, y0 - ph + 10, f"{len(A)} comparings, all on or below the line: products <= paid + floor(fixed / 2)", 11, "#2f6f4f"))
# right: each certificate as a range [degree - 1, circuit size <= turns]
B = sorted(d["B"], key=lambda r: (r[0], r[1], r[3]))
x1, y1, pw2, ph2 = 640, 450, 500, 360; n = len(B); ymax = max(r[1] for r in B) + 1
sx2, sy2 = pw2 / n, ph2 / ymax
for k in range(0, ymax + 1): s.append(f'<line x1="{x1}" y1="{y1 - k * sy2:.1f}" x2="{x1 + pw2}" y2="{y1 - k * sy2:.1f}" stroke="#eef0f4"/>'); s.append(txt(x1 - 6, y1 - k * sy2 + 4, str(k), 11, "#5b6577", "end"))
for i, (N, T, u, dg, c) in enumerate(B):
    xx = x1 + (i + 0.5) * sx2
    s.append(f'<line x1="{xx:.1f}" y1="{y1 - (dg - 1) * sy2:.1f}" x2="{xx:.1f}" y2="{y1 - c * sy2:.1f}" stroke="{"#2f6f4f" if N == 7 else "#b07a1f"}" stroke-width="{max(1.5, sx2 * 0.6):.1f}" stroke-opacity="0.7"/>')
    s.append(f'<line x1="{xx - sx2 / 2:.1f}" y1="{y1 - T * sy2:.1f}" x2="{xx + sx2 / 2:.1f}" y2="{y1 - T * sy2:.1f}" stroke="#b4461f"/>')
s.append(txt(x1 + pw2 / 2, y1 + 18, f"{n} comparings (green: 7 answers; amber: 8 answers), sorted", 11, "#5b6577", "middle"))
s.append(txt(x1 + pw2 / 2, y1 + 34, "bar: least count lies between degree - 1 and the circuit found; red tick: turns", 11, "#5b6577", "middle"))
s.append(f'<text x="{x1 - 30}" y="{y1 - ph2 / 2}" font-size="12" fill="#5b6577" text-anchor="middle" font-family="system-ui, sans-serif" transform="rotate(-90 {x1 - 30} {y1 - ph2 / 2})">products</text>')
s.append("</svg>")
open(os.path.join(here, "plates", "01-bill-frontier.svg"), "w").write("\n".join(s) + "\n")
print("plate and data written")
