#!/usr/bin/env python3
"""Step 268 bundle: runs ../checks/OpenSweepScan.py with OPENSWEEP_DUMP and writes data.js and plates/01-sweep.svg.
Agent-written, Jan 1, 2027 (Maldacena session). Deterministic: replay.sh regenerates both byte for byte."""
import json, os, subprocess, sys, tempfile
here = os.path.dirname(os.path.abspath(__file__))
with tempfile.TemporaryDirectory() as t:
    f = os.path.join(t, "d.json")
    subprocess.run([sys.executable, "-I", os.path.join(here, "..", "checks", "OpenSweepScan.py")], env={**os.environ, "OPENSWEEP_DUMP": f},
                   check=True, stdout=subprocess.DEVNULL)
    d = json.load(open(f))
LEDGER = [
    ["228", "Is every function of degree two one comparing, for more than six answers?", "settled", "yes: a construction for every size"],
    ["232", "How do contacts on dependent parents compose?", "settled", "also when they make the same thing; then the signs decide"],
    ["244", "Can a carrier for the literal action come from the primitives?", "settled", "no (256); it can only be added (268)"],
    ["248", "Is the least word bill a reading of the round end?", "settled", "no: round end 3 holds least bills 3 to 7"],
    ["252", "Does any native operation give the literal action?", "settled", "no (256)"],
    ["256", "Can an act between silent things be derived?", "settled", "no; adding it is Billy's choice"],
    ["260, 264", "Is the factor 1 (products at most turns)?", "part", "yes up to six answers; open beyond"],
    ["264", "Is there a bound linear in the acts for any number of uses?", "open", "needs a lower-bound method not known"],
]
d["ledger"] = LEDGER
open(os.path.join(here, "data.js"), "w").write("const SWEEP = " + json.dumps(d, sort_keys=True) + ";\n")
COL = {"settled": "#2f6f4f", "part": "#b07a1f", "open": "#b4461f"}
def esc(s): return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
def txt(x, y, s, size=12, col="#1d2433", anchor="start", w="normal"):
    return f'<text x="{x}" y="{y}" font-size="{size}" fill="{col}" text-anchor="{anchor}" font-weight="{w}" font-family="system-ui, sans-serif">{esc(s)}</text>'
W, H = 1180, 520; s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">', f'<rect width="{W}" height="{H}" fill="#fbfbfd"/>']
s.append(txt(24, 34, "Step 268. The open lines of steps 228 to 264", 20, w="bold"))
s.append(txt(24, 56, "Left: each open line and where it stands. Right: least word bill against round end, three pairs and two links (exact).", 12, "#5b6577"))
y = 92
for step, q, st, how in LEDGER:
    s.append(f'<rect x="24" y="{y - 15}" width="70" height="22" rx="4" fill="{COL[st]}"/>'); s.append(txt(59, y, step, 12, "#fff", "middle", "bold"))
    s.append(txt(104, y - 2, q, 12)); s.append(txt(104, y + 13, how, 11, COL[st])); y += 46
s.append(txt(24, y + 4, "green: settled; amber: settled in part; red: open, with its reason", 11, "#5b6577"))
# right panel: bubble chart
x0, y0, pw, ph = 720, 450, 420, 360
pts = d["C"]["three pairs and two links"]; emax, Lmax = max(p[0] for p in pts), max(p[1] for p in pts)
sx, sy = pw / (emax + 0.6), ph / (Lmax + 0.8)
for k in range(emax + 1): s.append(f'<line x1="{x0 + (k + 0.3) * sx:.1f}" y1="{y0}" x2="{x0 + (k + 0.3) * sx:.1f}" y2="{y0 - ph}" stroke="#eef0f4"/>'); s.append(txt(x0 + (k + 0.3) * sx, y0 + 16, str(k), 11, "#5b6577", "middle"))
for k in range(Lmax + 1): s.append(f'<line x1="{x0}" y1="{y0 - (k + 0.3) * sy:.1f}" x2="{x0 + pw}" y2="{y0 - (k + 0.3) * sy:.1f}" stroke="#eef0f4"/>'); s.append(txt(x0 - 6, y0 - (k + 0.3) * sy + 4, str(k), 11, "#5b6577", "end"))
s.append(f'<line x1="{x0 + 0.3 * sx:.1f}" y1="{y0 - 0.3 * sy:.1f}" x2="{x0 + (emax + 0.3) * sx:.1f}" y2="{y0 - (emax + 0.3) * sy:.1f}" stroke="#5b6577" stroke-dasharray="4 3"/>')
s.append(txt(x0 + (emax + 0.3) * sx - 4, y0 - (emax + 0.3) * sy - 8, "least = round end", 10, "#5b6577", "end"))
for e, L, c in pts:
    r = 3 + 1.6 * c ** 0.5
    s.append(f'<circle cx="{x0 + (e + 0.3) * sx:.1f}" cy="{y0 - (L + 0.3) * sy:.1f}" r="{r:.1f}" fill="{"#b4461f" if e == 3 else "#2f6f4f"}" fill-opacity="0.6"/>')
    s.append(txt(x0 + (e + 0.3) * sx + r + 3, y0 - (L + 0.3) * sy + 4, str(c), 10, "#5b6577"))
s.append(txt(x0 + pw / 2, y0 + 34, "round end (first depth where the record comes)", 12, "#5b6577", "middle"))
s.append(f'<text x="{x0 - 34}" y="{y0 - ph / 2}" font-size="12" fill="#5b6577" text-anchor="middle" font-family="system-ui, sans-serif" transform="rotate(-90 {x0 - 34} {y0 - ph / 2})">least acts of a word of the record</text>')
s.append(txt(x0 + 8, y0 - ph - 6, "numbers: records; red: round end 3, least bills 3 to 7", 11, "#b4461f"))
s.append("</svg>")
open(os.path.join(here, "plates", "01-sweep.svg"), "w").write("\n".join(s) + "\n")
print("plate and data written")
