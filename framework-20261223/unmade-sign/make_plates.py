#!/usr/bin/env python3
"""Static plate for step 256 (Maldacena session, Jan 1, 2027). Deterministic. The table is computed here, the same way as the scan."""
import itertools, os
here = os.path.dirname(os.path.abspath(__file__)); os.makedirs(os.path.join(here, "plates"), exist_ok=True)
F = 'font-family="Helvetica,Arial,sans-serif"'
def txt(x, y, s, size=13, fill="#1d2433", anchor="start", weight="normal"):
    s = s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
    return f'<text x="{x}" y="{y}" {F} font-size="{size}" fill="{fill}" text-anchor="{anchor}" font-weight="{weight}">{s}</text>'
G, R = "#2f6f4f", "#b4461f"
def sgn(s, t):
    k = sum(1 for i in range(4) for j in range(i + 1, 4) if t >> i & 1 and s >> j & 1)
    return -1 if k % 2 else 1
def other(u, v): return sum(1 for i in range(4) for j in range(4) if u >> i & 1 and v >> j & 1 and i != j) % 2 == 1
nm = {1: "x1", 2: "x2", 4: "x3", 8: "x4"}
rows = []
for ch in itertools.product([4, 8], [1, 2], [4, 8], [1, 2]):
    m, c, acc, ok = 0, 1, None, True
    for p in ch:
        c *= sgn(m, p); m ^= p
        if acc is None: acc = p
        elif ok and other(acc, p): acc ^= p
        else: ok = False
    rows.append((" ".join(nm[p] for p in ch), ok, m, c))
W, H = 960, 560
s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">', f'<rect width="{W}" height="{H}" fill="#fbfbfd"/>',
     txt(30, 38, "Step 256. The literal sign lives in products no act makes", 19, weight="bold"),
     txt(30, 62, "The chart pair (the chart 1, 2, 7, 11): U = e f, V = f e = −U. Their loop f e f e, term by term (one parent from each call).", 13, "#5b6577")]
for k, (name, ok, m, c) in enumerate(rows):
    x = 30 + (k % 4) * 150; y = 85 + (k // 4) * 62
    col = G if ok else (R if m == 0 else "#c9ced8")
    s.append(f'<rect x="{x}" y="{y}" width="140" height="54" rx="8" fill="#fff" stroke="{col}" stroke-width="{2.5 if ok or m == 0 else 1.2}"/>')
    s.append(txt(x + 70, y + 20, name, 12.5, "#1d2433", "middle", "bold"))
    s.append(txt(x + 70, y + 40, ("made" if ok else "unmade") + ", " + ("nothing" if m == 0 else "".join(nm[b] for b in (1, 2, 4, 8) if m & b)) + f", {'+' if c > 0 else '−'}1", 11, col if (ok or m == 0) else "#5b6577", "middle"))
x0 = 640
def box(x, y, w, h, col, title, lines):
    out = [f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="10" fill="#fff" stroke="{col}" stroke-width="2"/>', txt(x + 14, y + 26, title, 14, col, weight="bold")]
    for i, l in enumerate(lines): out.append(txt(x + 14, y + 50 + 21 * i, l, 12.5))
    return out
s += box(x0, 85, 290, 118, G, "Made (green): 4 terms", ["each step joins two that are other", "they mean x1 x2; two +, two −:", "they cancel"])
s += box(x0, 218, 290, 118, R, "Meaning nothing (red): 4 terms", ["all unmade, all −1:", "the scalar −4 = −1 times 4,", "the relative sign of V and U"])
s.append(txt(30, 350, "An act joins two that are other, so it never makes nothing (any world: made_never_nothing). The sign is a scalar, so it is carried", 13))
s.append(txt(30, 372, "only by unmade terms: a thing with itself, or two silent things. A contact done twice: its acts make exactly the twins [x1, x2] and", 13))
s.append(txt(30, 394, "[x2, x1], which cancel; its value is the unmade squares (+2, or −2 with squares −1). Braid loop −8, step 236's triangle −16 and +16.", 13))
s.append(txt(30, 430, "What the two-sector control adds: it enacts every term, the unmade ones included: an act between silent things.", 13, weight="bold"))
s.append(txt(30, 452, "The value stays native: comparisons read silent pairs (they commute) and squares ([[x, y], y] against x).", 13))
s.append(txt(30, 474, "Open: whether an act between silent things can come from the primitives; as they stand, the act is only between others.", 13, "#5b6577"))
s.append("</svg>")
open(os.path.join(here, "plates", "01-unmade.svg"), "w").write("\n".join(s) + "\n")
print("plate written")
