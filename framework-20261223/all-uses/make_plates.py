#!/usr/bin/env python3
"""Plate and page data for step 264 (Maldacena session, Jan 1, 2027). Deterministic: the data come from
checks/AllUsesScan.py (ALLUSES_DUMP); each point is a register program built and checked there."""
import json, os, subprocess, sys, tempfile
here = os.path.dirname(os.path.abspath(__file__)); os.makedirs(os.path.join(here, "plates"), exist_ok=True)
tmp = tempfile.mktemp(suffix=".json")
subprocess.run([sys.executable, "-I", os.path.join(here, "..", "checks", "AllUsesScan.py")], env=dict(os.environ, ALLUSES_DUMP=tmp), check=True, capture_output=True)
data = json.load(open(tmp)); os.remove(tmp)
pts = [d for d in data if d[0] in ("A", "B")]
open(os.path.join(here, "data.js"), "w").write("const POINTS = " + json.dumps(data, separators=(",", ":")) + ";\n")
F = 'font-family="Helvetica,Arial,sans-serif"'
def txt(x, y, s, size=13, fill="#1d2433", anchor="start", weight="normal"):
    s = s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
    return f'<text x="{x}" y="{y}" {F} font-size="{size}" fill="{fill}" text-anchor="{anchor}" font-weight="{weight}">{s}</text>'
W, H = 960, 560; x0, y0 = 80, 480
X = [d[1] * max(d[2], 1) for d in pts]; Y = [d[3] for d in pts]
xmax = max(X); ymax = max(max(Y), 1.5 * xmax / 1.0) if False else max(Y)
ymax = max(ymax, int(1.5 * 0)) ; ymax = max(Y) * 1.1
sx = (W - x0 - 80) / xmax; sy = (y0 - 90) / ymax
s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">', f'<rect width="{W}" height="{H}" fill="#fbfbfd"/>',
     txt(30, 36, "Step 264. Any number of uses of x: products against uses × turns", 18, weight="bold"),
     txt(30, 58, "Each point: a register program built gate by gate and checked. Green: random comparings (1 to 10 uses); red: caterpillar and balanced meetings.", 12.5, "#5b6577"),
     txt(30, 76, "Proved for every program: products ≤ 8uP + 5u² + 3u + ⌊u²F/4⌋ ≤ (13u + u²/4)(turns + 1); the programs use at most 0.17 of it.", 12.5, "#5b6577")]
for k in range(0, 6):
    xv = xmax * k / 5; s.append(f'<line x1="{x0 + xv * sx}" y1="{y0}" x2="{x0 + xv * sx}" y2="{y0 - ymax * sy}" stroke="#eef0f4"/>'); s.append(txt(x0 + xv * sx, y0 + 18, str(int(xv)), 11, "#5b6577", "middle"))
    yv = ymax * k / 5; s.append(f'<line x1="{x0}" y1="{y0 - yv * sy}" x2="{x0 + xmax * sx}" y2="{y0 - yv * sy}" stroke="#eef0f4"/>'); s.append(txt(x0 - 8, y0 - yv * sy + 4, str(int(yv)), 11, "#5b6577", "end"))
for c, lab, col in ((1.0, "products = u × turns", "#5b6577"), (1.5, "1.5 u × turns", "#b4461f")):
    xe = min(xmax, ymax / c); s.append(f'<line x1="{x0}" y1="{y0}" x2="{x0 + xe * sx}" y2="{y0 - c * xe * sy}" stroke="{col}" stroke-dasharray="6,3" stroke-width="1.5"/>')
    xl = xe * (0.72 if c > 1 else 0.98); s.append(txt(x0 + xl * sx - 6, y0 - c * xl * sy - 6, lab, 11, col, "end"))
for d in pts:
    xv, yv = d[1] * max(d[2], 1), d[3]; col = "#2f6f4f" if d[0] == "A" else "#b4461f"
    s.append(f'<circle cx="{x0 + xv * sx:.1f}" cy="{y0 - yv * sy:.1f}" r="2.6" fill="{col}" fill-opacity="0.5"/>')
s.append(txt(x0 + xmax * sx / 2, y0 + 40, "uses × turns", 12, "#5b6577", "middle")); s.append(txt(30, 280, "products", 12, "#5b6577"))
s.append(txt(30, 540, "Any program (reuse, several comparings): at most turns × things products (the pair table). Open: a bound linear in the acts uniformly in the uses; the factor 1.", 12))
s.append("</svg>")
open(os.path.join(here, "plates", "01-uses.svg"), "w").write("\n".join(s) + "\n")
print("plate and data written:", len(data), "programs")
