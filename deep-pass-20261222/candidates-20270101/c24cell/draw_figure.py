"""Draws fig_24cell_thresholds.svg (static SVG, no external libraries).

Left: the 24 states projected onto the B4 Coxeter plane (frame A circles,
frame B triangles, frame C diamonds) with the 8 points of the dual 16-cell
Lambda_8 (hollow squares); thin grey segments join each state to the two
Lambda_8 points whose midpoint it is (the lam = 1 measurement-NC model).
Right: threshold ladder for the four fragments; every threshold is recomputed
here from exact support-function bounds (same formulas as c2/c5), not typed in.
Colours: first three slots of the dataviz reference palette (validated
all-pairs on a light surface); identity is also carried by marker shape.
Run: python3 draw_figure.py
"""
import math, os, sys, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c24_common import *

HERE = os.path.dirname(os.path.abspath(__file__))
W = polar_vertices(V24)
L8 = [w for w in W if (w[0] != 0 and w[1] != 0) or (w[2] != 0 and w[3] != 0)]

# ---- thresholds from exact bounds ------------------------------------------
# full 24-cell: prep NC needs 12 <= (1/lam) * max_{w in P°} sum_j |n_j.w|
full_prep = F(12) / max(sum(abs(dot(n, w)) for n in AX12) for w in W)
full_prep = 1 / full_prep
# frame-A states vs B,C questions: prep needs 8 <= (1/lam) * max_cube sum_{j in B,C} |n_j.y|;
# universal needs 4 = tr I <= (1/lam) * max z.b over cube x polar(conv(B u C))
cube = [tuple(map(F, y)) for y in itertools.product((1, -1), repeat=4)]
a_prep = max(sum(abs(dot(n, y)) for n in AX12[4:]) for y in cube) / F(8)
PBC = polar_vertices(frame_vertices("B") + frame_vertices("C"))
a_univ = max(dot(y, b) for y in cube for b in PBC) / F(4)
# hexagon of Hance Eq. (1): in-plane polar vertices z = al*e0 + be*(0,1,1,1); needs 3 <= (1/lam) * max sum |n.z|
hexs = [vec(1, 0, 0, 0), (h, h, h, h), (-h, h, h, h)]
hax = [AX12[0], AX12[4], AX12[11]]
u = vec(0, 1, 1, 1)
cons = [(dot(AX12[0], v), dot(u, v)) for v in hexs]
cons = cons + [(-a, -b) for a, b in cons]
hv = []
for (a1, b1), (a2, b2) in itertools.combinations(cons, 2):
    sol = solve_square([[a1, b1], [a2, b2]], [1, 1])
    if sol is not None and all(a * sol[0] + b * sol[1] <= 1 for a, b in cons):
        hv.append(add(scale(sol[0], AX12[0]), scale(sol[1], u)))
hexagon = F(3) / max(sum(abs(dot(n, z)) for n in hax) for z in hv)
hexagon = 1 / hexagon
assert full_prep == F(1, 2) and a_prep == F(3, 4) and a_univ == F(1, 2) and hexagon == F(2, 3)
rows = [
    ("Any two frames: 16 states, 8 questions", F(1), F(1), "classical at every visibility, even with 0/1 responses"),
    ("Frame-A states, frame-B and -C questions", a_univ, a_prep, "measurement NC lowers 3/4 to 1/2"),
    ("One great hexagon (Hance, Eq. 2)", hexagon, hexagon, "isolated-slice bound from the source paper"),
    ("Full 24-cell: 24 states, 12 questions", full_prep, full_prep, "POM beats 5/8 and magic R = 2\u03bb > 1 exactly past 1/2"),
]

# ---- svg helpers -------------------------------------------------------------
TXT = "#191919"; TXT2 = "#666666"; GRID = "#d9d9d9"; SURF = "#ffffff"
COL = {"A": "#257de0", "B": "#f47230", "C": "#00b894"}
out = []
def add_(s):
    out.append(s)
def text(x, y, s, size=12, anchor="start", color=TXT, weight="normal", italic=False):
    st = ' font-style="italic"' if italic else ""
    add_(f'<text x="{x:.1f}" y="{y:.1f}" font-size="{size}" text-anchor="{anchor}" fill="{color}" font-weight="{weight}"{st}>{s}</text>')
def marker(shape, x, y, color, r=6.5, title=""):
    t = f"<title>{title}</title>" if title else ""
    ring = f'stroke="{SURF}" stroke-width="2"'
    if shape == "A":
        add_(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="{r}" fill="{color}" {ring}>{t}</circle>')
    elif shape == "B":
        pts = [(x, y - r * 1.2), (x - r * 1.1, y + r * 0.8), (x + r * 1.1, y + r * 0.8)]
        add_(f'<polygon points="{" ".join(f"{a:.1f},{b:.1f}" for a, b in pts)}" fill="{color}" {ring}>{t}</polygon>')
    elif shape == "C":
        pts = [(x, y - r * 1.2), (x + r * 1.1, y), (x, y + r * 1.2), (x - r * 1.1, y)]
        add_(f'<polygon points="{" ".join(f"{a:.1f},{b:.1f}" for a, b in pts)}" fill="{color}" {ring}>{t}</polygon>')
    elif shape == "L":
        add_(f'<rect x="{x-6:.1f}" y="{y-6:.1f}" width="12" height="12" fill="{SURF}" stroke="{TXT}" stroke-width="2">{t}</rect>')

WIDTH, HEIGHT = 1180, 600
add_(f'<svg xmlns="http://www.w3.org/2000/svg" width="{WIDTH}" height="{HEIGHT}" viewBox="0 0 {WIDTH} {HEIGHT}" font-family="Helvetica, Arial, sans-serif">')
add_(f'<rect width="{WIDTH}" height="{HEIGHT}" fill="{SURF}"/>')
text(24, 30, "24-cell hyperbit subtheory: frames, the 8-point model, and the threshold ladder", 17, weight="bold")
text(24, 50, "Independent exact checks of the Dec 19 manuscript (d92abba, main.tex lines 40-64). Every number drawn is recomputed by the scripts in this folder.", 12, color=TXT2)

# ---- left panel: projection ------------------------------------------------
cx, cy, sc = 290, 312, 108
ang = [k * math.pi / 4 for k in range(4)]
def proj(v):
    x = sum(float(v[k]) * math.cos(ang[k]) for k in range(4)); y = sum(float(v[k]) * math.sin(ang[k]) for k in range(4))
    return cx + sc * x, cy - sc * y
text(24, 84, "A. States in the B4 Coxeter plane (linear projection of R^4)", 14, weight="bold")
for r in (0.5412, 1.0, 1.3066, 1.8478):
    add_(f'<circle cx="{cx}" cy="{cy}" r="{sc*r:.1f}" fill="none" stroke="{GRID}" stroke-width="1" stroke-dasharray="2 4"/>')
# midpoint segments: each state v is the midpoint of two Lambda_8 points (lam = 1 model)
for v in V24:
    prs = [(a, b) for a, b in itertools.combinations(L8, 2) if scale(F(1, 2), add(a, b)) == v]
    assert len(prs) == 1
    a, b = prs[0]
    (x1, y1), (x2, y2) = proj(a), proj(b)
    add_(f'<line x1="{x1:.1f}" y1="{y1:.1f}" x2="{x2:.1f}" y2="{y2:.1f}" stroke="#bdbdbd" stroke-width="1"/>')
for w in L8:
    x, y = proj(w)
    marker("L", x, y, TXT, title="Lambda_8 point " + str(tuple(int(t) for t in w)))
for v, fr in zip(V24, FRAME_OF_VERTEX):
    x, y = proj(v)
    marker(fr, x, y, COL[fr], title=f"frame {fr} state " + str(tuple(str(t) for t in v)))
# legend (two rows so labels never collide)
items = [("A", "frame A: \u00b1e_i (8 states)", 30, 536), ("B", "frame B: even-parity s/2 (8 states)", 265, 536),
         ("C", "frame C: odd-parity s/2 (8 states)", 30, 556), ("L", "\u039b_8 = (\u00b11,\u00b11,0,0), (0,0,\u00b11,\u00b11)", 265, 556)]
for shape, lab, lx, ly in items:
    marker(shape, lx + 6, ly - 4, COL.get(shape, TXT))
    text(lx + 18, ly, lab, 11.5)
text(30, 580, "Grey segments: each state is the midpoint of two \u039b_8 points (the \u03bb = 1 measurement-NC model).", 11, color=TXT2)

# ---- right panel: ladder ------------------------------------------------------
x0, x1 = 700, 1130
def X(l):
    return x0 + (x1 - x0) * float(l)
text(600, 84, "B. Largest visibility \u03bb with a noncontextual model", 14, weight="bold")
add_('<defs><pattern id="hatch" width="6" height="6" patternUnits="userSpaceOnUse" patternTransform="rotate(45)">'
     f'<rect width="6" height="6" fill="#f4f4f4"/><line x1="0" y1="0" x2="0" y2="6" stroke="#bdbdbd" stroke-width="2"/></pattern></defs>')
for t in (0, F(1, 4), F(1, 2), F(2, 3), F(3, 4), 1):
    add_(f'<line x1="{X(t):.1f}" y1="110" x2="{X(t):.1f}" y2="470" stroke="{GRID}" stroke-width="1"/>')
    lab = {0: "0", F(1, 4): "1/4", F(1, 2): "1/2", F(2, 3): "2/3", F(3, 4): "3/4", 1: "1"}[t]
    text(X(t), 490, lab, 12, anchor="middle", color=TXT2)
text((x0 + x1) / 2, 512, "depolarising visibility \u03bb  (state x \u2192 \u03bbx)", 12, anchor="middle", color=TXT2)
ys = [140, 225, 310, 395]
for (label, lu, lp, note), y in zip(rows, ys):
    text(600, y - 16, label, 12.5, weight="bold")
    text(600, y + 30, note, 11, color=TXT2, italic=True)
    bh = 14
    # contextual region
    if lp < 1:
        add_(f'<rect x="{X(lp):.1f}" y="{y-bh/2:.1f}" width="{X(1)-X(lp):.1f}" height="{bh}" fill="url(#hatch)"><title>contextual for \u03bb &gt; {lp}</title></rect>')
    # universal NC region
    add_(f'<rect x="{X(0):.1f}" y="{y-bh/2:.1f}" width="{X(lu)-X(0):.1f}" height="{bh}" rx="2" fill="#4d4d4d"><title>preparation- and measurement-noncontextual for \u03bb \u2264 {lu}</title></rect>')
    if lp > lu:
        add_(f'<rect x="{X(lu)+2:.1f}" y="{y-bh/2:.1f}" width="{X(lp)-X(lu)-2:.1f}" height="{bh}" rx="2" fill="#a6a6a6"><title>preparation-noncontextual only for {lu} &lt; \u03bb \u2264 {lp}</title></rect>')
        text(X(lu), y - 12, f"{lu}", 11.5, anchor="middle")
    text(X(lp), y - 12 if lp != lu else y - 12, f"{lp}", 11.5, anchor="middle", weight="bold")
# legend for ladder
lgx, lgy = 600, 545
add_(f'<rect x="{lgx}" y="{lgy-10}" width="22" height="12" rx="2" fill="#4d4d4d"/>'); text(lgx + 28, lgy, "prep. and meas. NC (simplex-embeddable)", 11.5)
add_(f'<rect x="{lgx+270}" y="{lgy-10}" width="22" height="12" rx="2" fill="#a6a6a6"/>'); text(lgx + 298, lgy, "prep. NC only", 11.5)
add_(f'<rect x="{lgx+400}" y="{lgy-10}" width="22" height="12" fill="url(#hatch)" stroke="#bdbdbd"/>'); text(lgx + 428, lgy, "contextual", 11.5)
text(600, 580, "Full 24-cell and hexagon: both notions coincide. Only the one-frame fragment separates them.", 11, color=TXT2)
add_("</svg>")
path = os.path.join(HERE, "fig_24cell_thresholds.svg")
open(path, "w").write("\n".join(out))
print("wrote", path, "thresholds:", [(r[0], str(r[1]), str(r[2])) for r in rows])
