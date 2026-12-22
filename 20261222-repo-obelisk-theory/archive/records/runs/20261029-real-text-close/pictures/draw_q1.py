"""tracker #97. Picture for core question Q1 (the drawing): the same two cells drawn three ways.
Vertical cross-section through the axis (the plane y = 0); both cells lie in that plane. Drawn 1:1
(one unit of height = one unit of width). Membership from the package (obelisk.regions.member); no
drawing is selected by this picture. Panels left to right: tent, sector, sweep (package names);
labels use the names of TC-025 line 33 (the tent, the own-distance drawing, the slid cone).
Run: PYTHONPATH=package/src python draw_q1.py > q1-three-drawings.svg
"""
import sys
from obelisk.geometry import Place
from obelisk.regions import member, DRAWINGS

CELLS = [Place(0.95, 0.0, 0.40), Place(-0.62, 0.0, 0.66)]   # both outside the cone (distance > 1 - height)
XMIN, XMAX, NX, NZ = -1.5, 1.5, 300, 100
H = 220                                   # px per unit of height; 1:1 so W = (XMAX - XMIN) * H
W = (XMAX - XMIN) * H
PAD, GAPX, TOP = 20, 30, 34
LABEL = {"tent": "the tent", "sector": "the own-distance drawing", "sweep": "the slid cone"}

def inside(x, z, drawing):
    q = Place(x, 0.0, z)
    return any(member(q, p, drawing) for p in CELLS)

def px(x, i):
    return PAD + i * (W + GAPX) + (x - XMIN) / (XMAX - XMIN) * W
def pz(z):
    return TOP + (1.0 - z) * H

TW, TH = int(3 * W + 2 * GAPX + 2 * PAD), int(TOP + H + 110)
out = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{TW}" height="{TH}" viewBox="0 0 {TW} {TH}" font-family="Helvetica, Arial, sans-serif">',
       '<rect width="100%" height="100%" fill="white"/>']
dx = (XMAX - XMIN) / NX
for i, d in enumerate(DRAWINGS):
    for ix in range(NX):
        x = XMIN + (ix + 0.5) * dx
        iz = 0
        while iz < NZ:
            if inside(x, (iz + 0.5) / NZ, d):
                j = iz
                while j < NZ and inside(x, (j + 0.5) / NZ, d):
                    j += 1
                out.append(f'<rect x="{px(x - dx/2, i):.2f}" y="{pz(j / NZ):.2f}" width="{dx / (XMAX - XMIN) * W + 0.4:.2f}" height="{(j - iz) / NZ * H:.2f}" fill="#cfe0f5"/>')
                iz = j
            else:
                iz += 1
    out.append(f'<polygon points="{px(0,i):.1f},{pz(1):.1f} {px(1,i):.1f},{pz(0):.1f} {px(-1,i):.1f},{pz(0):.1f}" fill="#f2f2f2" stroke="#333" stroke-width="1.5"/>')
    out.append(f'<line x1="{px(XMIN,i):.1f}" y1="{pz(0):.1f}" x2="{px(XMAX,i):.1f}" y2="{pz(0):.1f}" stroke="#999" stroke-width="1"/>')
    out.append(f'<text x="{px(0,i):.1f}" y="{pz(1)-7:.1f}" font-size="13" text-anchor="middle">A, the top point</text>')
    for p in CELLS:
        out.append(f'<circle cx="{px(p.x,i):.1f}" cy="{pz(p.height):.1f}" r="5" fill="#c0392b" stroke="white" stroke-width="1.2"/>')
    out.append(f'<text x="{px(0,i):.1f}" y="{pz(0)+22:.1f}" font-size="15" font-weight="bold" text-anchor="middle">{LABEL[d]}</text>')
cap = ["The same two cells (red), seen in a cut straight through the middle of the cone (grey), drawn three ways, to scale.",
       "Blue is the extra room the drawing adds around the cone. The gap is that room counted all the way round, not the blue area alone.",
       "A fourth drawing, the thin standing blade, is in play but not built. None of the four is chosen."]
for k, line in enumerate(cap):
    out.append(f'<text x="{PAD}" y="{TOP + H + 48 + 19 * k}" font-size="13" fill="#333">{line}</text>')
out.append('</svg>')
sys.stdout.write("\n".join(out))
