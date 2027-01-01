#!/usr/bin/env python3
"""Static plate for step 248 (Maldacena session, Jan 1, 2027). Deterministic. The numbers are those that
checks/RoundBill.lean decides and checks/RoundBillScan.py recomputes."""
import os
here = os.path.dirname(os.path.abspath(__file__)); os.makedirs(os.path.join(here, "plates"), exist_ok=True)
F = 'font-family="Helvetica,Arial,sans-serif"'
def txt(x, y, s, size=13, fill="#1d2433", anchor="start", weight="normal"):
    s = s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
    return f'<text x="{x}" y="{y}" {F} font-size="{size}" fill="{fill}" text-anchor="{anchor}" font-weight="{weight}">{s}</text>'
G, R = "#2f6f4f", "#b4461f"
W, H = 960, 470
s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">', f'<rect width="{W}" height="{H}" fill="#fbfbfd"/>',
     txt(30, 38, "Step 248. Under H-all one source is forced, not one bill", 19, weight="bold"),
     txt(30, 62, "Two pairs and one link; round end d = all things of depth at most d. Step 220's reading: x against x turned by a1, b1, a2, b2.", 13, "#5b6577")]
cols = [("round end", 90), ("round bill (acts)", 200), ("meanings", 320), ("register's count", 440), ("word bill", 560)]
rows = [(0, 0, 5, 0), (1, 8, 9, 1), (2, 80, 14, 2), (3, 3648, 15, 2)]
y0 = 100
for name, x in cols: s.append(txt(x, y0, name, 12, "#5b6577", "middle", "bold"))
for k, (d, acts, mean, c) in enumerate(rows):
    y = y0 + 30 + 28 * k
    for (name, x), v, col in zip(cols, (d, acts, mean, c, 5), ("#1d2433", G, G, G, R)):
        s.append(txt(x, y, str(v), 15, col, "middle", "bold" if name != "round end" else "normal"))
s.append(txt(30, y0 + 160, "Pairs alone: 6 meanings and count 0 at every round end. One pair: 2, 10, 90 acts.", 12, "#5b6577"))
# the two records
def box(x, y, w, h, col, title, lines):
    out = [f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="10" fill="#fff" stroke="{col}" stroke-width="2"/>', txt(x + 14, y + 26, title, 14, col, weight="bold")]
    for i, l in enumerate(lines): out.append(txt(x + 14, y + 50 + 21 * i, l, 12.5))
    return out
s += box(640, 85, 290, 160, G, "Read at a round end", ["its record: meaning, sign, depth", "the round bill (one number for all)", "which source: linked (15 against 6)", "the register's count of each reading", "(on the cases the round end holds)"])
s += box(640, 260, 290, 160, R, "Only in the record of acts", ["the word bill of a reading:", "[[[x, y], x], x]: 3 acts", "[[[x, y], x], [y, [x, y]]]: 5 acts", "(same meaning, sign, depth)", "the holonomy: lift from z or −z"])
s.append(txt(30, 330, "At round end 2 one reading has register count 2 and word bill 5; the round bill is 80.", 13))
s.append(txt(30, 352, "Step 220's parting is the parting of the two records. Step 240 ties a reading's two bills:", 13))
s.append(txt(30, 374, "products below acts, when x is used once.", 13))
s.append(txt(30, 410, "From round end 2 every meaning is held with both signs, so a cycle lifted from held", 13))
s.append(txt(30, 432, "things can have either holonomy (Lean: holonomy_choice).", 13))
s.append("</svg>")
open(os.path.join(here, "plates", "01-bills.svg"), "w").write("\n".join(s) + "\n")
print("plate written")
