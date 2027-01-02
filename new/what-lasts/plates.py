# writes plates/lasting.svg: how many things last on an L x L torus, a start of links against a start of places (numbers computed by lasts.py)
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lasts
os.makedirs("plates", exist_ok=True)
Ls = list(range(3, 11)); links = []; places = []; check = []
for L in Ls:
    A = lasts.torus_places(L); places.append(len(A) - lasts.rank2(A))
    B, V, E = lasts.torus_links(L); links.append(len(B) - lasts.rank2(B)); check.append(E - V + 1 + (V % 2 == 0))
assert links == check
W, H = 904, 520; X0, X1, Y0, Y1 = 90, 580, 440, 110; ymax = 110
px = lambda L: X0 + (L - 3) / 7 * (X1 - X0); py = lambda v: Y0 - v / ymax * (Y0 - Y1)
o = [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" width="{W}" height="{H}" role="img" aria-label="What lasts" font-family="system-ui,-apple-system,Segoe UI,Helvetica,Arial,sans-serif"><rect width="{W}" height="{H}" fill="#ffffff"/>']
T = lambda x, y, s, sz=13.5, c="#191919", w=400, a="start": o.append(f'<text x="{x:.1f}" y="{y:.1f}" font-size="{sz}" fill="{c}" font-weight="{w}" text-anchor="{a}">{s}</text>')
T(28, 38, "What every act leaves alone: n − rank of the table of comparisons", 19, w=600)
T(28, 60, "L × L torus. Links: one per independent ring, +1 if the points are even (area). Places: 2L or 2L − 1 (side).", 13.5, "#666666")
for v in range(0, 111, 20):
    o.append(f'<line x1="{X0}" y1="{py(v):.1f}" x2="{X1}" y2="{py(v):.1f}" stroke="#e6e6e6" stroke-width="1"/>'); T(X0 - 10, py(v) + 4, v, 12, "#666666", a="end")
for L in Ls: T(px(L), Y0 + 20, L, 12, "#666666", a="middle")
T((X0 + X1) / 2, Y0 + 44, "side L of the torus", 13, "#191919", a="middle")
o.append(f'<text x="30" y="{(Y0 + Y1) / 2:.1f}" font-size="13" fill="#191919" text-anchor="middle" transform="rotate(-90 30 {(Y0 + Y1) / 2:.1f})">things that last</text>')
for ser, col, lab in ((links, "#257de0", ("links: one per independent ring,", "+1 when the points are even")), (places, "#f47230", ("places: 2L when L is even,", "2L − 1 when L is odd"))):
    pts = " ".join(f"{px(L):.1f},{py(v):.1f}" for L, v in zip(Ls, ser))
    o.append(f'<polyline points="{pts}" fill="none" stroke="{col}" stroke-width="2"/>')
    for L, v in zip(Ls, ser): o.append(f'<circle cx="{px(L):.1f}" cy="{py(v):.1f}" r="5" fill="{col}" stroke="#ffffff" stroke-width="2"/>')
    T(px(10) + 14, py(ser[-1]) + 4, f"{ser[-1]}", 13, "#191919", 600)
    T(px(10) + 46, py(ser[-1]) - 4, lab[0], 12.5, "#191919"); T(px(10) + 46, py(ser[-1]) + 12, lab[1], 12.5, "#191919")
T(28, H - 18, "Five each two other: 1 (J). E6: 0. Row: 1 if odd, 0 if even. Ring: 2 if even, 1 if odd. Proof: Lasts.lean; every pattern on 1 to 6 things: lasts.py.", 12, "#666666")
o.append("</svg>"); open("plates/lasting.svg", "w").write("\n".join(o))
print("plates/lasting.svg written"); print("L      ", Ls); print("links  ", links); print("places ", places)
