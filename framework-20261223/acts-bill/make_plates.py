#!/usr/bin/env python3
"""Static plates for step 240 (Maldacena session, Jan 1, 2027). Deterministic: run again to get the same bytes."""
import os, random
here = os.path.dirname(os.path.abspath(__file__)); os.makedirs(os.path.join(here, "plates"), exist_ok=True)
F = 'font-family="Helvetica,Arial,sans-serif"'
def txt(x, y, s, size=13, fill="#1d2433", anchor="start", weight="normal"):
    s = s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
    return f'<text x="{x}" y="{y}" {F} font-size="{size}" fill="{fill}" text-anchor="{anchor}" font-weight="{weight}">{s}</text>'
# plate 1: the two kinds of step
W, H = 900, 430
s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">', f'<rect width="{W}" height="{H}" fill="#fbfbfd"/>',
     txt(30, 38, "Step 240. x used once: follow the way from x to the top", 19, weight="bold"),
     txt(30, 62, "Each step is one act. Only a turn made by the thing that carries x costs a product.", 13, "#5b6577")]
def box(x, y, w, h, col, title, lines):
    out = [f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="10" fill="#fff" stroke="{col}" stroke-width="2"/>', txt(x + 16, y + 28, title, 15, col, weight="bold")]
    for i, l in enumerate(lines): out.append(txt(x + 16, y + 56 + 22 * i, l, 13))
    return out
s += box(30, 85, 405, 250, "#2f6f4f", "Turned by a fixed thing σ: free", [
    "u becomes u + (σ's answer to u)·σ.", "For the rest of the way this only changes", "which answers are asked:",
    "   answer g  →  answer g + answer σ,", "   if σ is other to g; else unchanged.", "A change of answers: no product.", "Lean: one_product_per_paid, case by_"])
s += box(465, 85, 405, 250, "#b4461f", "Turns σ itself: one product", [
    "If x is silent to σ, the rest is fixed: c.", "If x is other to σ, x becomes x + σ.", "So the reading is",
    "   c + (x's answer to σ) · (c + rest at x + σ).", "One product; the rest is a shorter way.", "Both cases use only turn_is and placed.", "Lean: one_product_per_paid, case turns"])
s.append(txt(30, 370, "So a comparing that uses x once needs at most as many products as paid turns, and a sum of such comparings", 13))
s.append(txt(30, 392, "at most acts − comparings (Lean: bill). Any comparing depends on at most as many answers as it has acts (at_most_acts).", 13))
s.append(txt(30, 414, "Open: two or more uses of x in one comparing (no countermodel up to 6 acts, exact).", 13, "#5b6577"))
s.append("</svg>")
open(os.path.join(here, "plates", "01-construction.svg"), "w").write("\n".join(s) + "\n")
# plate 2: the chain, degree against acts (world of four pairs, the same chain as the scan)
n = 4; D = 2 * n; N = 1 << D
def swap(v): return ((v & 0x5555) << 1) | ((v >> 1) & 0x5555)
def B(u, v): return bin(u & swap(v)).count("1") & 1
def turn(s_, t): return t ^ s_ if B(s_, t) else t
def deg(f):
    a = f[:]
    for i in range(D):
        for r in range(N):
            if r >> i & 1: a[r] ^= a[r ^ (1 << i)]
    return max((bin(r).count("1") for r in range(N) if a[r]), default=-1)
rng = random.Random(240); rows = []
for k in range(1, D):
    best = 0
    for trial in range(6):
        gs = [rng.randrange(1, N) for _ in range(k + 1)]
        f = []
        for x in range(N):
            u = x
            for g in gs[:-1]: u = turn(u, g)
            f.append(B(u, gs[-1]))
        best = max(best, deg(f))
    rows.append((k + 1, best))
W, H = 900, 420; x0, y0, cw, ch = 80, 350, 90, 32
s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">', f'<rect width="{W}" height="{H}" fill="#fbfbfd"/>',
     txt(30, 38, "The bound is met: the chain of along (x turns each next fixed thing)", 19, weight="bold"),
     txt(30, 62, "World of four pairs. Bars: degree of the reading (best of 6 draws). Line: the bill, acts − 1 products.", 13, "#5b6577")]
for d in range(0, 9):
    y = y0 - d * ch; s.append(f'<line x1="{x0}" y1="{y}" x2="{x0 + cw * len(rows)}" y2="{y}" stroke="#e3e7ee"/>'); s.append(txt(x0 - 10, y + 4, str(d), 11, "#5b6577", "end"))
pts = []
for i, (acts, dg) in enumerate(rows):
    x = x0 + i * cw + 20
    s.append(f'<rect x="{x}" y="{y0 - dg * ch}" width="{cw - 40}" height="{dg * ch}" fill="#b4461f" opacity="0.85"/>')
    s.append(txt(x + (cw - 40) / 2, y0 - dg * ch - 6, f"deg {dg}", 11, "#1d2433", "middle"))
    s.append(txt(x + (cw - 40) / 2, y0 + 18, f"{acts} acts", 12, "#1d2433", "middle"))
    pts.append(f"{x + (cw - 40) / 2},{y0 - (acts - 1) * ch}")
s.append(f'<polyline points="{" ".join(pts)}" fill="none" stroke="#2f6f4f" stroke-width="2.5"/>')
s.append(txt(x0 + cw * len(rows) + 10, y0 - (rows[-1][0] - 1) * ch + 4, "acts − 1", 12, "#2f6f4f"))
s.append(txt(30, 400, "A register with M products reads nothing of degree above M + 1. Degree = acts, so acts − 1 products are needed: the Lean bill is reached.", 12))
s.append("</svg>")
open(os.path.join(here, "plates", "02-chain.svg"), "w").write("\n".join(s) + "\n")
print("plates written:", [r for r in rows])
