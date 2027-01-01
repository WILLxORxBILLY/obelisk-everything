#!/usr/bin/env python3
"""Static plate for step 244 (Maldacena session, Jan 1, 2027). Deterministic."""
import os, itertools
here = os.path.dirname(os.path.abspath(__file__)); os.makedirs(os.path.join(here, "plates"), exist_ok=True)
F = 'font-family="Helvetica,Arial,sans-serif"'
def txt(x, y, s, size=13, fill="#1d2433", anchor="start", weight="normal"):
    s = s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
    return f'<text x="{x}" y="{y}" {F} font-size="{size}" fill="{fill}" text-anchor="{anchor}" font-weight="{weight}">{s}</text>'
def algebra(C):
    def sgn(s, t):
        k = 0
        for i in range(4):
            if t >> i & 1:
                for j in range(i + 1, 4):
                    if s >> j & 1 and C[i][j]: k ^= 1
        return -1 if k else 1
    def mul(a, b):
        o = [0] * 16
        for s in range(16):
            if a[s]:
                for t in range(16):
                    if b[t]: o[s ^ t] += a[s] * b[t] * sgn(s, t)
        return o
    return mul
def lift(i, j): v = [0] * 16; v[1 << i] = 1; v[1 << j] = 1; return v
def mono(m): v = [0] * 16; v[m] = 1; return v
cells = []
for pat in itertools.product((0, 1), repeat=4):
    C = [[0] * 4 for _ in range(4)]; C[0][1] = C[1][0] = C[2][3] = C[3][2] = 1
    for (i, j), v in zip([(0, 2), (0, 3), (1, 2), (1, 3)], pat): C[i][j] = C[j][i] = v
    mul = algebra(C); e, f = lift(0, 1), lift(2, 3); ef, fe = mul(e, f), mul(f, e)
    rel = "commute" if ef == fe else ("anticommute" if ef == [-x for x in fe] else "none")
    made = "same" if mul(mono(3), mono(12)) == mul(mono(12), mono(3)) else "opposite"
    cells.append((pat, rel, made))
W, H = 960, 520
s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">', f'<rect width="{W}" height="{H}" fill="#fbfbfd"/>',
     txt(30, 38, "Step 244. The sign of two enacted words is not an outcome of what they do", 19, weight="bold"),
     txt(30, 62, "Two disjoint contacts e = {x1, x2}, f = {x3, x4}. The 16 cross blocks (x1x3 x1x4 x2x3 x2x4; 1 = other). Lean: SignOutcome.exclusive.", 13, "#5b6577")]
col = {"commute": "#2f6f4f", "anticommute": "#b4461f", "none": "#c9ced8"}
for k, (pat, rel, made) in enumerate(cells):
    x = 30 + (k % 4) * 118; y = 85 + (k // 4) * 84
    s.append(f'<rect x="{x}" y="{y}" width="113" height="74" rx="8" fill="#fff" stroke="{col[rel]}" stroke-width="{3 if rel != "none" else 1.5}"/>')
    s.append(txt(x + 56, y + 20, "".join(map(str, pat)), 14, "#1d2433", "middle", "bold"))
    s.append(txt(x + 56, y + 41, "lifts: " + ("no relation" if rel == "none" else rel), 10.5, col[rel] if rel != "none" else "#5b6577", "middle"))
    s.append(txt(x + 56, y + 60, "made: " + made, 11, "#1d2433", "middle"))
x0 = 520
s.append(f'<rect x="{x0}" y="85" width="410" height="160" rx="10" fill="#fff" stroke="#1d2433"/>')
s += [txt(x0 + 16, 110, "What a native run sees (block 1111, the chart 1, 2, 7, 11)", 14, weight="bold"),
      txt(x0 + 16, 134, "U = e f and V = f e: V = −U.", 13),
      txt(x0 + 16, 156, "They turn all 32 held things alike (collision).", 13),
      txt(x0 + 16, 178, "Acts, turns and any comparison read alike (blind).", 13),
      txt(x0 + 16, 200, "282's same-or-opposite of the turn results: same.", 13),
      txt(x0 + 16, 222, "The made things' two orders: same (they are silent).", 13)]
s.append(f'<rect x="{x0}" y="260" width="410" height="160" rx="10" fill="#fff" stroke="#b4461f"/>')
s += [txt(x0 + 16, 285, "Where the value is, and what observing it needs", 14, "#b4461f", weight="bold"),
      txt(x0 + 16, 309, "[x1, x3] against [x3, x1]: opposite. With the record", 13),
      txt(x0 + 16, 331, "(which pairs were swapped) that gives the sign: a held", 13),
      txt(x0 + 16, 353, "fact, one more act and one comparison (parents_carry).", 13),
      txt(x0 + 16, 375, "The two-sector control = same-or-opposite of U x, V x:", 13),
      txt(x0 + 16, 397, "the literal action, four words, never held (not_held).", 13)]
s.append(txt(30, 445, "Whenever the lifts have a sign (the two framed corners, 0000 and 1111), the made things are silent and read 'same':", 13))
s.append(txt(30, 467, "the native minus of made things is never this sign. Mixed blocks: no sign at all (14 of 16).", 13))
s.append(txt(30, 497, "Supplied, if the sign is to be observed in what the words do: a carrier for the literal action. Open: whether the primitives give one.", 13, "#5b6577"))
s.append("</svg>")
open(os.path.join(here, "plates", "01-sign.svg"), "w").write("\n".join(s) + "\n")
print("plate written")
