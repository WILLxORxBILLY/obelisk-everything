#!/usr/bin/env python3
"""Step 296 bundle: data.js and plates/01-both-pay-half.svg, from checks/BothPayCircuits.json (step 284) and
checks/BothPayHalfCircuits.json (step 296). Agent-written, Jan 2, 2027 (Maldacena session). Deterministic."""
import json, os
here = os.path.dirname(os.path.abspath(__file__)); ck = os.path.join(here, "..", "checks")
old = json.load(open(os.path.join(ck, "BothPayCircuits.json"))); new = {r["index"]: r for r in json.load(open(os.path.join(ck, "BothPayHalfCircuits.json")))}
rows = []
for i, c in enumerate(old):
    if c["circuit"] is not None: st, circ, out = "284 " + c["how"].split()[0], c["circuit"], c["out"]
    elif new[i]["circuit"] is not None: st, circ, out = "296 " + new[i]["how"], new[i]["circuit"], new[i]["out"]
    else: st, circ, out = "open", None, None
    rows.append({"i": i, "seed": c["seed"], "n": c["n"], "p": c["p"], "q": c["q"], "fP": c["fP"], "degree": c["degree"], "status": st,
                 "tt": format(c["tt"], "032x"), "circuit": circ, "out": out})
open(os.path.join(here, "data.js"), "w").write("const ROWS = " + json.dumps(rows) + ";\n")
def esc(s): return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
def txt(x, y, s, size=12, col="#1d2433", anchor="start", w="normal"):
    return f'<text x="{x}" y="{y}" font-size="{size}" fill="{col}" text-anchor="{anchor}" font-weight="{w}" font-family="system-ui, sans-serif">{esc(s)}</text>'
col = {"284 shaped": "#2f6f4f", "284 unconstrained": "#7aa88f", "296 half-linear": "#b4461f", "296 cut": "#d98a5f", "296 full": "#7a2e12", "open": "#c9ced8"}
shapes = sorted({(r["p"], r["q"], r["fP"]) for r in rows}, key=lambda k: (-k[0] - k[1], -k[0]))
W, H = 1180, 120 + 44 * len(shapes) + 60; s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">', f'<rect width="{W}" height="{H}" fill="#fbfbfd"/>']
s.append(txt(24, 34, "Step 296. The bill's factor 1 where both sides pay: 62 random comparings with 7 answers and 7 turns", 20, w="bold"))
cnt = {k: sum(1 for r in rows if r["status"] == k) for k in col}
s.append(txt(24, 56, f"Each dot is a comparing. Read with at most 7 products: step 284 {cnt['284 shaped'] + cnt['284 unconstrained']}, step 296 {cnt['296 half-linear'] + cnt['296 cut'] + cnt['296 full']}; open {cnt['open']}.", 12, "#5b6577"))
x = 24
for k, c in col.items():
    s.append(f'<rect x="{x}" y="70" width="12" height="12" fill="{c}"/>'); s.append(txt(x + 18, 80, f"{k} ({cnt[k]})", 11, "#5b6577")); x += 190
for j, sh in enumerate(shapes):
    y = 120 + 44 * j; s.append(txt(24, y + 5, f"paid {sh[0]} and {sh[1]}, fixed {sh[2]}", 12))
    for k, r in enumerate([r for r in rows if (r["p"], r["q"], r["fP"]) == sh]):
        s.append(f'<circle cx="{230 + k * 30}" cy="{y}" r="11" fill="{col[r["status"]]}"/>'); s.append(txt(230 + k * 30, y + 4, str(r["degree"]), 10, "#fff", "middle"))
s.append(txt(24, H - 24, "The number in a dot is the reading's degree. A counterexample to factor 1 would be a function of 7 answers needing 8 products, which no one has shown for any function.", 11, "#5b6577"))
s.append("</svg>")
open(os.path.join(here, "plates", "01-both-pay-half.svg"), "w").write("\n".join(s) + "\n"); print("plate and data written")
