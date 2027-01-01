#!/usr/bin/env python3
"""Static plate for step 252 (Maldacena session, Jan 1, 2027). Deterministic. The numbers are those that
checks/PastCarrier.lean decides and checks/PastCarrierScan.py recomputes."""
import os
here = os.path.dirname(os.path.abspath(__file__)); os.makedirs(os.path.join(here, "plates"), exist_ok=True)
F = 'font-family="Helvetica,Arial,sans-serif"'
def txt(x, y, s, size=13, fill="#1d2433", anchor="start", weight="normal"):
    s = s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
    return f'<text x="{x}" y="{y}" {F} font-size="{size}" fill="{fill}" text-anchor="{anchor}" font-weight="{weight}">{s}</text>'
G, R, K = "#2f6f4f", "#b4461f", "#1d2433"
W, H = 960, 500
s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">', f'<rect width="{W}" height="{H}" fill="#fbfbfd"/>',
     txt(30, 38, "Step 252. A past that holds one twin carries the order, not the literal action", 19, weight="bold"),
     txt(30, 62, "The linked world (two pairs and the link 5). Twins are always opposite, so a past's pick reads 'opposite' whenever it holds an order.", 13, "#5b6577")]
def box(x, y, w, h, col, title, lines):
    out = [f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="10" fill="#fff" stroke="{col}" stroke-width="2"/>', txt(x + 14, y + 26, title, 14, col, weight="bold")]
    for i, l in enumerate(lines): out.append(txt(x + 14, y + 50 + 21 * i, l, 12.5))
    return out
s += box(30, 85, 430, 135, R, "The chart pair: e = {1, 2}, f = {7, 11}", ["literal words: V = −U (the lifts anticommute)", "past [[[1, 2], 1], [[7, 11], 7]] against its swap:", "the pick reads 'opposite'", "past [[1, 2], 1] with [[7, 11], 4]: silent, no order held"])
s += box(500, 85, 430, 135, G, "The pair e = {1, 2}, f' = {4, 8}", ["literal words: V = U (the lifts commute)", "past [[[1, 2], 5], [[4, 8], 4]] against its swap:", "the pick reads 'opposite' too", "(the link 5 lets the past join e and f')"])
y0 = 250
s.append(txt(30, y0, "All 1,800 pairs of disjoint contacts in the linked world", 14, weight="bold"))
hdr = [("literal class", 40), ("pairs", 230), ("all pasts (one act each side)", 330), ("local pasts (own parents only)", 620)]
for name, x in hdr: s.append(txt(x, y0 + 28, name, 12, "#5b6577", weight="bold"))
rows = [("commute (V = U)", 180, "opposite and none", "none"), ("anticommute (V = −U)", 180, "opposite and none", "opposite"), ("no relation", 1440, "opposite and none", "opposite and none")]
for k, (c, n, a, l) in enumerate(rows):
    y = y0 + 54 + 24 * k
    for (name, x), v in zip(hdr, (c, str(n), a, l)): s.append(txt(x, y, v, 13, K))
s.append(txt(30, y0 + 150, "So the pick reads the record (which order was done), not the literal sign. Joined only through the contacts' own parents,", 13))
s.append(txt(30, y0 + 172, "it is the value of step 244 (the cross parents). For contacts that share a parent, e f e and f e f differ by −1 in the", 13))
s.append(txt(30, y0 + 194, "literal words, but their calls are not one multiset and their made things differ in meaning: no pick meets that sign.", 13))
s.append(txt(30, y0 + 228, "The supplied item of step 244 stands: a carrier for the literal action. Open: whether any native operation gives one.", 13, "#5b6577"))
s.append("</svg>")
open(os.path.join(here, "plates", "01-pick.svg"), "w").write("\n".join(s) + "\n")
print("plate written")
