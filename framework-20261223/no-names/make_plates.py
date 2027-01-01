#!/usr/bin/env python3
"""Step 272 bundle: runs ../checks/NoNamesScan.py with NONAMES_DUMP and writes data.js and plates/01-no-names.svg.
Agent-written, Jan 1, 2027 (Maldacena session). Deterministic: replay.sh regenerates both byte for byte."""
import json, os, subprocess, sys, tempfile
here = os.path.dirname(os.path.abspath(__file__))
with tempfile.TemporaryDirectory() as t:
    f = os.path.join(t, "d.json")
    subprocess.run([sys.executable, "-I", os.path.join(here, "..", "checks", "NoNamesScan.py")], env={**os.environ, "NONAMES_DUMP": f}, check=True, stdout=subprocess.DEVNULL)
    d = json.load(open(f))
open(os.path.join(here, "data.js"), "w").write("const NONAMES = " + json.dumps(d, sort_keys=True) + ";\n")
def esc(s): return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
def txt(x, y, s, size=12, col="#1d2433", anchor="start", w="normal"):
    return f'<text x="{x}" y="{y}" font-size="{size}" fill="{col}" text-anchor="{anchor}" font-weight="{w}" font-family="system-ui, sans-serif">{esc(s)}</text>'
C = ["#b07a1f", "#2f6f4f", "#b4461f"]   # none kept, one kept (forced), two or more kept
W, H = 1180, 540; s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">', f'<rect width="{W}" height="{H}" fill="#fbfbfd"/>']
s.append(txt(24, 34, "Step 272. The symmetry law against hard problem 2", 20, w="bold"))
s.append(txt(24, 56, "Left: states by how many acts every symmetry keeps. Right: what laws that single out nothing spend before each meaning first exists.", 12, "#5b6577"))
rows = [("runtime, agreeing", d["A"]["agree"]), ("runtime, disagreeing", d["A"]["disagree"])]
lk = d["B"]["two pairs and one link|rev"]; bf = d["B"]["bare frame (x, y)|rev"]
rows += [(f"register, linked start, {k} act{'s' if k != 1 else ''}", lk[k]) for k in range(1, len(lk))]
rows += [(f"register, bare frame, {k} act{'s' if k != 1 else ''}", bf[k]) for k in (1, 3, 5)]
y = 96; x0 = 250; bw = 300
for name, c in rows:
    tot = sum(c); x = x0
    s.append(txt(x0 - 8, y + 13, name, 12, anchor="end"))
    for i, v in enumerate(c):
        if v:
            w = bw * v / tot; s.append(f'<rect x="{x:.1f}" y="{y}" width="{w:.1f}" height="18" fill="{C[i]}"/>'); x += w
    s.append(txt(x0 + bw + 8, y + 13, f"{c[0]} / {c[1]} / {c[2]}", 11, "#5b6577")); y += 34
for i, lab in enumerate(["no act kept (a set, a name or a coin)", "one act kept (forced)", "two or more kept (laws may differ)"]):
    s.append(f'<rect x="{x0 + i * 0}" y="{y + 8 + i * 18}" width="12" height="12" fill="{C[i]}"/>'); s.append(txt(x0 + 18, y + 18 + i * 18, lab, 11, "#5b6577"))
s.append(txt(24, y + 80, "The runtime never has two kept sends; the register does, from the first or second act on.", 12, "#b4461f"))
# right panel: first appearance under three laws
laws = [("all of it", "#1d2433"), ("fewest others first", "#2f6f4f"), ("most others first", "#b4461f")]
px, py, pw, ph = 700, 470, 440, 380
mx = max(v for law, _ in laws for k, v in d["D"][law])
import math
ly = lambda v: py - ph * math.log10(v + 1) / math.log10(mx + 1)
for k in range(1, 16):
    xx = px + (k - 0.5) * pw / 15; s.append(f'<line x1="{xx:.1f}" y1="{py}" x2="{xx:.1f}" y2="{py - ph}" stroke="#eef0f4"/>'); s.append(txt(xx, py + 16, str(k), 10, "#5b6577", "middle"))
for v in (0, 4, 8, 28, 80, 236, 3648):
    if v <= mx: s.append(txt(px - 6, ly(v) + 4, str(v), 10, "#5b6577", "end")); s.append(f'<line x1="{px}" y1="{ly(v):.1f}" x2="{px + pw}" y2="{ly(v):.1f}" stroke="#eef0f4"/>')
for j, (law, col) in enumerate(laws):
    got = dict((k, v) for k, v in d["D"][law])
    for k in range(1, 16):
        xx = px + (k - 0.5) * pw / 15 + (j - 1) * 7
        if k in got: s.append(f'<circle cx="{xx:.1f}" cy="{ly(got[k]):.1f}" r="4.5" fill="{col}" fill-opacity="0.8"/>')
        else: s.append(txt(xx, py - ph - 4, "×", 11, col, "middle"))
    s.append(f'<circle cx="{px + 10 + j * 150}" cy="{py + 42}" r="5" fill="{col}"/>'); s.append(txt(px + 20 + j * 150, py + 46, law, 11))
s.append(txt(px + pw / 2, py + 28, "meaning (1 to 15), two pairs and one link, three steps; × = not made", 11, "#5b6577", "middle"))
s.append(f'<text x="{px - 40}" y="{py - ph / 2}" font-size="11" fill="#5b6577" text-anchor="middle" font-family="system-ui, sans-serif" transform="rotate(-90 {px - 40} {py - ph / 2})">acts spent before it first exists (log scale)</text>')
s.append("</svg>")
open(os.path.join(here, "plates", "01-no-names.svg"), "w").write("\n".join(s) + "\n")
print("plate and data written")
