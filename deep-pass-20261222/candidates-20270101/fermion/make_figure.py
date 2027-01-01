"""Figure: GM_2 on the (1,1,1) parity simplex of Fock weights (even sector; the odd sector is identical).
Panel A: heatmap on the planar slice p2 = p3 of the tetrahedron {p0,p1,p2,p3 >= 0, sum 1}, spanned by the
vertices |000> (p0=1), |011> (p1=1) and the midpoint of edge 23.  It contains the biseparable edge 01, the
equal-weight dimer (centre, isolated interior zero) and two face centres (the W-type maxima).
Panel B: GM_2 along the segment W-face-centre -> dimer -> |000>, i.e. local parities (a,b,c)=(t,t,t).
Exact formula used: Z/(E_A E_B E_C) = ((sum p^2)^2 + 16 p0p1p2p3)/(eA eB eC) (verified symbolically in
check_111_symbolic.py).  Writes gm2_simplex.svg.  Run: python3 make_figure.py"""
import math, os
HERE = os.path.dirname(os.path.abspath(__file__))
GMAX = 0.5 * math.log(125 / 81)

def gm2(p0, p1, p2, p3):
    z = (p0 * p0 + p1 * p1 + p2 * p2 + p3 * p3) ** 2 + 16 * p0 * p1 * p2 * p3
    e = ((p0 + p1) ** 2 + (p2 + p3) ** 2) * ((p0 + p2) ** 2 + (p1 + p3) ** 2) * ((p0 + p3) ** 2 + (p1 + p2) ** 2)
    return max(0.0, -0.5 * math.log(z / e))

# sequential blue ramp (dataviz reference palette, steps 100..700)
RAMP = ['#cce3fd', '#b6d5f8', '#9dc8f7', '#84b9f3', '#6aabf1', '#519ced', '#338ced',
        '#257de0', '#2370cd', '#1b64be', '#1757ac', '#0f4a96', '#0e3d7e']
def hex2rgb(h): return tuple(int(h[i:i + 2], 16) for i in (1, 3, 5))
RGB = [hex2rgb(h) for h in RAMP]
def color(v):
    x = min(max(v / GMAX, 0.0), 1.0) * (len(RGB) - 1)
    i = min(int(x), len(RGB) - 2); f = x - i
    c = [round(RGB[i][k] + f * (RGB[i + 1][k] - RGB[i][k])) for k in range(3)]
    return '#%02x%02x%02x' % tuple(c)

INK, INK2, GRID, AXIS, SURF = '#191919', '#666666', '#e7e7e7', '#c2c2c2', '#ffffff'
FONT = 'system-ui, -apple-system, "Segoe UI", sans-serif'
W_, H_ = 1040, 520
svg = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W_}" height="{H_}" viewBox="0 0 {W_} {H_}" font-family=\'{FONT}\'>',
       '<title>Rényi-2 genuine multi-entropy GM2 on the (1,1,1) parity simplex of Fock weights</title>',
       '<desc>Panel A: heatmap of GM2 on the slice p2=p3 of the even-sector simplex; zero on the biseparable edge, '
       'at the edge-23 midpoint and at the equal-weight dimer; maximum (1/2)log(125/81) at the two W-type face centres. '
       'Panel B: GM2 along the path from a W-type face centre through the dimer to the vacuum vertex.</desc>',
       f'<rect width="{W_}" height="{H_}" fill="{SURF}"/>']

# ---------------- panel A geometry
X0, Y0 = 60, 440      # vertex |000>  (p0 = 1)
X1, Y1 = 500, 440     # vertex |011>  (p1 = 1)
X2, Y2 = 280, 70      # midpoint of edge 23 (p2 = p3 = 1/2)
def xy(al, be, ga):
    return (al * X0 + be * X1 + ga * X2, al * Y0 + be * Y1 + ga * Y2)
def pvec(al, be, ga):
    return (al, be, ga / 2, ga / 2)
N = 72
val = {}
for i in range(N + 1):
    for j in range(N + 1 - i):
        k = N - i - j
        val[(i, j)] = gm2(*pvec(i / N, j / N, k / N))
svg.append('<g id="heatmap" shape-rendering="crispEdges">')
for i in range(N):
    for j in range(N - i):
        tris = [((i, j), (i + 1, j), (i, j + 1))]
        if i + j + 1 < N:
            tris.append(((i + 1, j), (i + 1, j + 1), (i, j + 1)))
        for tri in tris:
            v = sum(val[t] for t in tri) / 3
            pts = ' '.join('%.2f,%.2f' % xy(a / N, b / N, (N - a - b) / N) for (a, b) in tri)
            svg.append(f'<polygon points="{pts}" fill="{color(v)}" stroke="{color(v)}" stroke-width="0.6"/>')
svg.append('</g>')
# contours by marching triangles
levels = [0.025, 0.05, 0.1, 0.15, 0.2]
svg.append(f'<g id="contours" fill="none" stroke-width="1" stroke-linecap="round">')
for L in levels:
    segs = []
    for i in range(N):
        for j in range(N - i):
            tris = [((i, j), (i + 1, j), (i, j + 1))]
            if i + j + 1 < N:
                tris.append(((i + 1, j), (i + 1, j + 1), (i, j + 1)))
            for tri in tris:
                pts = []
                for u, w in ((0, 1), (1, 2), (2, 0)):
                    a_, b_ = tri[u], tri[w]
                    va, vb = val[a_] - L, val[b_] - L
                    if (va < 0) != (vb < 0):
                        f = va / (va - vb)
                        aa = a_[0] + f * (b_[0] - a_[0]); bb = a_[1] + f * (b_[1] - a_[1])
                        pts.append(xy(aa / N, bb / N, (N - aa - bb) / N))
                if len(pts) == 2:
                    segs.append(pts)
    stroke = '#ffffff' if L >= 0.1 else INK2
    d = ' '.join('M%.2f,%.2fL%.2f,%.2f' % (p[0][0], p[0][1], p[1][0], p[1][1]) for p in segs)
    svg.append(f'<path d="{d}" stroke="{stroke}" stroke-opacity="0.85"/>')
svg.append('</g>')
# triangle outline; zero-locus edge 01 emphasised
svg.append(f'<polygon points="{X0},{Y0} {X1},{Y1} {X2},{Y2}" fill="none" stroke="{AXIS}" stroke-width="1"/>')
svg.append(f'<line x1="{X0}" y1="{Y0}" x2="{X1}" y2="{Y1}" stroke="{INK}" stroke-width="3"><title>biseparable edge: GM2 = 0</title></line>')
# path of panel B: (a,b,c)=(t,t,t) <=> p1=p2=p3 ; from face centre (0,1/3,1/3,1/3) to |000>
pa = xy(0, 1 / 3, 2 / 3); pb = xy(1, 0, 0)
svg.append(f'<line x1="{pa[0]:.1f}" y1="{pa[1]:.1f}" x2="{pb[0]:.1f}" y2="{pb[1]:.1f}" stroke="{INK}" stroke-width="1.5" stroke-dasharray="5 4"/>')
# special points
def marker(x, y, label, title, dx, dy, anchor='start', fill=INK):
    svg.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="6" fill="{fill}" stroke="#ffffff" stroke-width="2"><title>{title}</title></circle>')
    svg.append(f'<text x="{x+dx:.1f}" y="{y+dy:.1f}" font-size="12.5" fill="{INK}" text-anchor="{anchor}">{label}</text>')
wA = xy(0, 1 / 3, 2 / 3); wB = xy(1 / 3, 0, 2 / 3); dm = xy(1 / 4, 1 / 4, 1 / 2); mid = xy(0, 0, 1)
marker(*wA, 'W-type maximum', 'p=(0,1/3,1/3,1/3): GM2=(1/2)log(125/81)~0.2169', 10, -8)
svg.append(f'<text x="{wA[0]+10:.1f}" y="{wA[1]+8:.1f}" font-size="12" fill="{INK2}">GM₂ = ½ log(125/81) ≈ 0.2169</text>')
marker(*wB, 'W-type maximum', 'p=(1/3,0,1/3,1/3): GM2=(1/2)log(125/81)', -10, -8, 'end')
marker(*dm, 'dimer: GM₂ = 0', 'p=(1/4,1/4,1/4,1/4): isolated interior zero (local-Hadamard image of GHZ)', 10, 18, 'start', '#ffffff')
svg[-2] = svg[-2].replace('stroke="#ffffff"', f'stroke="{INK}"')
marker(*mid, 'edge-23 midpoint: GM₂ = 0', 'p=(0,0,1/2,1/2): biseparable', 10, 4)
svg.append(f'<text x="{X0}" y="{Y0+22}" font-size="12.5" fill="{INK}" text-anchor="middle">|000⟩  (p₀=1)</text>')
svg.append(f'<text x="{X1}" y="{Y1+22}" font-size="12.5" fill="{INK}" text-anchor="middle">|011⟩  (p₁=1)</text>')
svg.append(f'<text x="{(X0+X1)/2}" y="{Y0+22}" font-size="12.5" fill="{INK}" text-anchor="middle">biseparable edge: GM₂ = 0</text>')
svg.append(f'<text x="30" y="30" font-size="15" font-weight="600" fill="{INK}">A. GM₂ on the slice p₂ = p₃ of the even-sector weight simplex (odd sector identical)</text>')
svg.append(f'<text x="30" y="50" font-size="12" fill="{INK2}">weights p on |000⟩,|011⟩,|101⟩,|110⟩; every such state is Gaussian; phases do not matter</text>')
# colour bar
CBX, CBY, CBW, CBH = 540, 110, 14, 300
for s in range(150):
    v = GMAX * (1 - s / 150)
    svg.append(f'<rect x="{CBX}" y="{CBY + s*CBH/150:.2f}" width="{CBW}" height="{CBH/150+0.6:.2f}" fill="{color(v)}"/>')
svg.append(f'<rect x="{CBX}" y="{CBY}" width="{CBW}" height="{CBH}" fill="none" stroke="rgba(11,11,11,0.10)"/>')
for tv in [0, 0.05, 0.1, 0.15, 0.2, GMAX]:
    y = CBY + CBH * (1 - tv / GMAX)
    lab = '%.2f' % tv if tv != GMAX else 'max 0.2169'
    svg.append(f'<line x1="{CBX+CBW}" y1="{y:.1f}" x2="{CBX+CBW+4}" y2="{y:.1f}" stroke="{AXIS}"/>')
    svg.append(f'<text x="{CBX+CBW+7}" y="{y+4:.1f}" font-size="11" fill="{INK2}" style="font-variant-numeric:tabular-nums">{lab}</text>')
svg.append(f'<text x="{CBX-4}" y="{CBY-12}" font-size="12" fill="{INK2}">GM₂ (nats)</text>')

# ---------------- panel B
PX, PY, PW, PH = 680, 110, 280, 300
tmin, tmax, ymax = -1 / 3, 1.0, 0.24
def bx(t): return PX + PW * (t - tmin) / (tmax - tmin)
def by(y): return PY + PH * (1 - y / ymax)
svg.append(f'<text x="640" y="30" font-size="15" font-weight="600" fill="{INK}">B. GM₂ along the dashed path</text>')
svg.append(f'<text x="640" y="50" font-size="12" fill="{INK2}">local parities (a,b,c) = (t,t,t), W face centre → dimer → |000⟩</text>')
for yv in [0, 0.05, 0.1, 0.15, 0.2]:
    svg.append(f'<line x1="{PX}" y1="{by(yv):.1f}" x2="{PX+PW}" y2="{by(yv):.1f}" stroke="{GRID if yv else AXIS}" stroke-width="1"/>')
    svg.append(f'<text x="{PX-8}" y="{by(yv)+4:.1f}" font-size="11" fill="{INK2}" text-anchor="end" style="font-variant-numeric:tabular-nums">{yv:.2f}</text>')
for tv, lab in [(-1 / 3, '−1/3'), (0, '0'), (math.sqrt(2) - 1, '√2−1'), (1, '1')]:
    svg.append(f'<line x1="{bx(tv):.1f}" y1="{PY+PH}" x2="{bx(tv):.1f}" y2="{PY+PH+4}" stroke="{AXIS}"/>')
    svg.append(f'<text x="{bx(tv):.1f}" y="{PY+PH+17}" font-size="11" fill="{INK2}" text-anchor="middle">{lab}</text>')
svg.append(f'<text x="{PX+PW/2}" y="{PY+PH+36}" font-size="12" fill="{INK2}" text-anchor="middle">t</text>')
def gm2_t(t):
    F = (1 + 3 * t ** 4 + 4 * t ** 3) / (1 + t * t) ** 3
    return max(0.0, -0.5 * math.log(F))
pts = ' '.join('%.2f,%.2f' % (bx(t), by(gm2_t(t))) for t in [tmin + (tmax - tmin) * s / 400 for s in range(401)])
svg.append(f'<polyline points="{pts}" fill="none" stroke="#257de0" stroke-width="2" stroke-linejoin="round"/>')
for tv, lab, dx, dy, anc in [(-1 / 3, 'W: ½ log(125/81)', 8, -4, 'start'), (0, 'dimer: 0', 10, -30, 'start'),
                             (math.sqrt(2) - 1, 'saddle of GM₂: ≈0.0792', 0, -14, 'middle'), (1, 'vacuum: 0', 9, 4, 'start')]:
    x, y = bx(tv), by(gm2_t(tv))
    svg.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="5" fill="#257de0" stroke="#ffffff" stroke-width="2"><title>{lab}</title></circle>')
    svg.append(f'<text x="{x+dx:.1f}" y="{y+dy:.1f}" font-size="11.5" fill="{INK}" text-anchor="{anc}">{lab}</text>')
svg.append(f'<text x="30" y="{H_-14}" font-size="11" fill="{INK2}">Exact closed form Z/(E_A E_B E_C) = ((Σp²)² + 16 p₀p₁p₂p₃)/(e_A e_B e_C); '
           f'critical points certified in check_111_completeness.py. Source: own code, make_figure.py.</text>')
svg.append('</svg>')
open(os.path.join(HERE, 'gm2_simplex.svg'), 'w').write('\n'.join(svg))
print('wrote gm2_simplex.svg', len('\n'.join(svg)) // 1024, 'KB')
print('saddle value on path t=sqrt2-1:', gm2_t(math.sqrt(2) - 1))
