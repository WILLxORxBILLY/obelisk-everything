"""Three static mathematical plates as SVG (my code, Jan 1 2027). Usage: python3 -I plates.py [--write]
Without --write the SVGs are regenerated in memory and compared with the saved files. Colours: the three validated
all-pairs categorical slots of the dataviz reference palette (blue, orange, aqua), each with a direct text label."""
import os, sys, json, itertools, math, html, textwrap
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import numpy as np
import clifford as c
COL = {0: '#257de0', 1: '#f47230', 2: '#00b894'}; NAME = {0: 'commute (λ = +1)', 1: 'anticommute (λ = −1)', 2: 'noncommuting'}
INK, INK2, SURF, GRID = '#191919', '#666666', '#ffffff', '#e5e5e5'
def svg(w, h, body, title):
    return (f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}" font-family="Helvetica, Arial, sans-serif">'
            f'<title>{title}</title><rect width="{w}" height="{h}" fill="{SURF}"/>' + ''.join(body) + '</svg>\n')
def text(x, y, s, size=13, fill=INK, anchor='start', weight='normal'):
    return f'<text x="{x}" y="{y}" font-size="{size}" fill="{fill}" text-anchor="{anchor}" font-weight="{weight}">{html.escape(s)}</text>'
def para(x, y, s, size=12, fill=INK2, width=112):
    """a caption wrapped to lines of at most `width` characters; returns (elements, next y)"""
    lines = textwrap.wrap(s, width); return [text(x, y + k * (size + 5), ln, size, fill) for k, ln in enumerate(lines)], y + len(lines) * (size + 5)
out = {}
# ---- plate 1: the 16 cross patterns ----
disc = json.load(open(os.path.join(HERE, 'cover_replay.json')))['discriminator']
cap, _ = para(24, 56, 'Cell colour: the exact class of U = ax+by against V = cz+dw. Number: the native comparison β(x+y, z+w) = parity of M.')
body = [text(24, 34, 'Plate 1 · Sixteen cross patterns M = (xz, xw, yz, yw)', 18, weight='bold')] + cap
x0, y0, cs = 150, 110, 92
for r, (m11, m12) in enumerate(itertools.product('01', repeat=2)):
    body.append(text(x0 - 12, y0 + r * cs + cs / 2 + 4, f'xz={m11} xw={m12}', 12, INK2, 'end'))
for q, (m21, m22) in enumerate(itertools.product('01', repeat=2)):
    body.append(text(x0 + q * cs + cs / 2, y0 - 12, f'yz={m21} yw={m22}', 12, INK2, 'middle'))
clsid = {'commute (+1)': 0, 'anticommute (-1)': 1, 'noncommuting': 2}
for r, (m11, m12) in enumerate(itertools.product('01', repeat=2)):
    for q, (m21, m22) in enumerate(itertools.product('01', repeat=2)):
        d = disc[m11 + m12 + m21 + m22]; k = clsid[d['class']]
        x, y = x0 + q * cs, y0 + r * cs
        body.append(f'<rect x="{x + 2}" y="{y + 2}" width="{cs - 4}" height="{cs - 4}" rx="4" fill="{COL[k]}"><title>M = {m11}{m12}{m21}{m22}: {NAME[k]}; native bit {d["native_pair_bit"]}</title></rect>')
        body.append(text(x + cs / 2, y + cs / 2 + 8, str(d['native_pair_bit']), 24, '#ffffff', 'middle', 'bold'))
ly = y0 + 4 * cs + 34
for k in range(3):
    body.append(f'<rect x="{x0 + k * 190}" y="{ly - 12}" width="14" height="14" rx="3" fill="{COL[k]}"/>'); body.append(text(x0 + k * 190 + 20, ly, NAME[k], 12))
cap, yend = para(24, ly + 30, 'Native silence (0) holds λ = +1, λ = −1 and six mixed patterns. Odd parity forces noncommuting. The four parent comparisons decide the class (Lean row 99, Discriminator.obl).')
body += cap
out['plate-discriminator.svg'] = svg(760, yend + 14, body, 'Sixteen cross patterns')
# ---- plate 2: levels and compiler obligation per graph ----
nat = json.load(open(os.path.join(HERE, 'native_comparator.json')))['judgments']['width']
cap, y = para(24, 56, 'Bars: log₂ of the number of grade permutations (native endpoint), signed actions, and literal elements. Labels: extra bits beyond the native state.')
body = [text(24, 34, 'Plate 2 · What the native state keeps, and what a compiler must add', 18, weight='bold')] + cap
y += 24; scale = 40; ytop = y + 18
names = ['native endpoint (grade)', 'ordinary signed readout', 'anchored phase reply']
for k in range(3):
    body.append(f'<rect x="{230 + k * 190}" y="{y - 12}" width="14" height="14" rx="3" fill="{COL[k]}"/>'); body.append(text(250 + k * 190, y, names[k], 12))
y += 26
for gname, nL, rows in nat:
    classes = [rows[0][1], rows[1][1], rows[2][1]]
    body.append(text(24, y + 26, gname, 13, weight='bold'))
    for k, n_ in enumerate(classes):
        w = max(2, math.log2(n_) * scale); yy = y + k * 17
        body.append(f'<rect x="230" y="{yy}" width="{w:.1f}" height="13" rx="3" fill="{COL[k]}"><title>{gname}: {names[k]} {n_} classes</title></rect>')
        extra = rows[k][3]
        body.append(text(236 + w, yy + 11, f'{n_} classes · +{extra} bit' + ('s' if extra != 1 else ''), 11, INK2))
    y += 64
for t in range(0, 10):
    body.insert(1, f'<line x1="{230 + t * scale}" y1="{ytop}" x2="{230 + t * scale}" y2="{y - 8}" stroke="{GRID}" stroke-width="1"/>')
    if t % 2 == 0: body.append(text(230 + t * scale, y + 6, str(t), 11, INK2, 'middle'))
body.append(text(230 + 9 * scale + 8, y + 6, 'log₂(classes)', 11, INK2))
cap, yend = para(24, y + 32, 'Report 19 theorem 19.1 with the native endpoint as old name: 0, Σ b(n−1), 1 + Σ b(n−1) extra bits (native_comparator.py).')
body += cap
out['plate-levels.svg'] = svg(760, yend + 14, body, 'Levels and compiler obligation')
# ---- plate 3: the phase lives in the record ----
L = 4; words = list(itertools.product((1, 0), repeat=L))
ph = lambda w: sum((1 - w[s]) * w[t] for t in range(L) for s in range(t)) % 2
groups = {}
for w in words: groups.setdefault((sum(w) % 2, (L - sum(w)) % 2), []).append(w)
cap, _ = para(24, 56, 'Columns: the native endpoint (parities of a and b). Colour: the literal phase z, computed from the issue record as the sum over s < t of (1 − c_s) c_t.')
body = [text(24, 34, 'Plate 3 · Four-letter words over two disjoint contacts a, b', 18, weight='bold')] + cap
x = 40
for key in sorted(groups):
    body.append(text(x + 80, 96, f'a-parity {key[0]}, b-parity {key[1]}', 12, INK2, 'middle'))
    for i, w in enumerate(groups[key]):
        z = ph(w); yy = 106 + i * 34
        body.append(f'<rect x="{x}" y="{yy}" width="160" height="28" rx="4" fill="{COL[z]}"><title>{"".join("a" if l else "b" for l in w)}: phase {z}</title></rect>')
        body.append(text(x + 80, yy + 19, ''.join('a' if l else 'b' for l in w) + f'   z = {z}', 14, '#ffffff', 'middle', 'bold'))
    x += 180
body.append(f'<rect x="40" y="{106 + 8 * 34 + 10}" width="14" height="14" rx="3" fill="{COL[0]}"/>'); body.append(text(60, 106 + 8 * 34 + 22, 'phase z = 0', 12))
body.append(f'<rect x="170" y="{106 + 8 * 34 + 10}" width="14" height="14" rx="3" fill="{COL[1]}"/>'); body.append(text(190, 106 + 8 * 34 + 22, 'phase z = 1', 12))
cap, yend = para(24, 106 + 8 * 34 + 50, 'Every endpoint column holds both phases: the state does not decide the sign, the record does (Comparator4.obl; exact price 2 products).')
body += cap
out['plate-comparator.svg'] = svg(760, yend + 14, body, 'The phase lives in the record')
# ---- plate 4: the native acceptance battery ----
bat = json.load(open(os.path.join(HERE, 'battery.json')))
cap, yy = para(24, 56, 'Cross matrices of the actual receipts (rows: parents of the first contact; columns: parents of the second). The cover needs all ones; genuine silence is all zeros. Every actual pair is mixed, while the native comparison of the two actors is 0.')
body = [text(24, 34, 'Plate 4 · The actual fixtures against the cover', 18, weight='bold')] + cap
cases = [('Square: R = (3,35) and (39,103)', bat['pairs']['(39,103) & R=(3,35)']['M'], ('39', '103'), ('3', '35')),
         ('Square: R = (3,35) and (71,7)', bat['pairs']['(71,7) & R=(3,35)']['M'], ('71', '7'), ('3', '35')),
         ('PairFold: (1,2) and (4,8)', bat['pairfold']['M'], ('1', '2'), ('4', '8'))]
x = 40; top = yy + 30; cs2 = 44
for title, M, rowp, colp in cases:
    body.append(text(x, top, title, 13, weight='bold'))
    for j, cp in enumerate(colp): body.append(text(x + 60 + j * cs2 + cs2 / 2, top + 22, cp, 12, INK2, 'middle'))
    for i, rp in enumerate(rowp):
        body.append(text(x + 52, top + 30 + i * cs2 + cs2 / 2 + 4, rp, 12, INK2, 'end'))
        for j in range(2):
            v = int(M[2 * i + j]); xx = x + 60 + j * cs2; yy2 = top + 30 + i * cs2
            body.append(f'<rect x="{xx + 2}" y="{yy2 + 2}" width="{cs2 - 4}" height="{cs2 - 4}" rx="4" fill="{COL[1] if v else "#e5e5e5"}"><title>comparison {v}</title></rect>')
            body.append(text(xx + cs2 / 2, yy2 + cs2 / 2 + 5, str(v), 15, '#ffffff' if v else INK, 'middle', 'bold'))
    body.append(text(x, top + 30 + 2 * cs2 + 22, 'class: noncommuting', 12))
    body.append(text(x, top + 30 + 2 * cs2 + 40, 'native actor comparison: 0', 12, INK2))
    x += 240
cap, yend = para(24, top + 30 + 2 * cs2 + 76, 'Signed structure: with every resident even, the actual hit (7,39) joins an even and an odd version and its real lift is nilpotent; with every resident odd (Blueprint 16\'s declared charge) both versions are odd and the lift squares to -1. Rows 104 and 105, battery.py.')
body += cap
out['plate-battery.svg'] = svg(760, yend + 14, body, 'The actual fixtures against the cover')

# ---- plate 5: where the substrate stops being classical ----
cap, yy = para(24, 56, 'Each rung is a layer of the Obelisk substrate. Blue rungs are classically simulable (proved). The orange rung is universal for the real or quaternionic unitary group (proved for every even number of marks). The aqua rung, with one supplied non-real phase, gives every unitary (proved).')
body = [text(24, 34, 'Plate 5 · The quantum frontier of the Obelisk substrate', 18, weight='bold')] + cap
rungs = [(0, 'Native turns (F18 on profiles)', 'the symplectic shadow of Clifford circuits: all of Sp(4,2), Sp(6,2) (720; 1,451,520)'),
         (0, 'Literal contacts (g_i + g_j)/sqrt2', 'Majorana braid x Majorana: a finite Clifford and free-fermion group; the sign is a classical register'),
         (0, 'Coherent two-sector control, same native endpoint', 'diag(U, V) is Clifford: 16 of 384 controlled elements of K4, exactly those with trivial endpoint'),
         (1, 'Coherent two-sector control, different endpoints', 'universal: closure exactly USp(8) on 4 marks; USp or SO(2^(k+1)) on 2k marks (encoded universality)'),
         (2, 'Plus one non-real phase S = diag(1, i)', 'closure SU(2^(k+1)), every unitary; no native or literal datum supplies this phase')]
y = yy + 24
for k, (cl, title, sub) in enumerate(rungs):
    body.append(f'<rect x="40" y="{y}" width="680" height="56" rx="6" fill="{COL[cl]}"><title>{html.escape(title)}</title></rect>')
    fg = INK if cl == 2 else '#ffffff'
    body.append(text(56, y + 23, title, 15, fg, 'start', 'bold'))
    body.append(text(56, y + 43, sub, 12, fg))
    if k < len(rungs) - 1: body.append(f'<line x1="380" y1="{y + 56}" x2="380" y2="{y + 72}" stroke="{INK2}" stroke-width="2"/>')
    y += 72
cap, yend = para(24, y + 12, 'The first step beyond classical simulation is the premise this lane found missing: coherent control of contact words whose native endpoints differ. The literal layer is real (every coefficient is +1 or -1), so all of SU needs one more supplied phase. Compile cost: O(log(1/eps)^1.45) gates per logical 2-qubit gate (quantum_frontier.py, universality.py, compile_cost.py; ledger section M).')
body += cap
out['plate-frontier.svg'] = svg(760, yend + 14, body, 'The quantum frontier')

# ---- plate 6: the actual chart J8, classified by the Arf invariant of its signed structure ----
J8r = [22, 41, 73, 134, 97, 146, 148, 104]
def B8r(x, y):
    acc = 0
    for i in range(8):
        if x >> i & 1: acc ^= J8r[i]
    return bin(acc & y).count('1') % 2
Jm8 = [[J8r[j] >> i & 1 for j in range(8)] for i in range(8)]
Q8r = [sum(Jm8[i][j] for i in range(8) for j in range(i) if v >> i & 1 and v >> j & 1) % 2 for v in range(256)]
def q8(c, v): return (bin(c & v).count('1') + Q8r[v]) % 2
def arf8(c): return 0 if sum((-1) ** q8(c, v) for v in range(256)) > 0 else 1
real8 = [c for c in range(256) if q8(c, 32) and q8(c, 64)]; turn8 = [c for c in real8 if q8(c, 35)]
rows8 = [('All 256 signed structures of J8', list(range(256))), ("64 with the square's actors 32, 64 odd", real8),
         ("32 of those where R's own turn is live", turn8), ('The declared charge (every axis odd)', [255])]
cap, yy = para(24, 56, 'For every signed structure q of the actual chart J8, coherent two-sector control of the real contacts is universal for exactly one group, fixed by the Arf invariant of q: SO(32) when Arf(q) = 0 (blue), USp(32) when Arf(q) = 1 (orange). Bars show counts of structures.')
body = [text(24, 34, 'Plate 6 · The actual chart J8: which group each signed structure gives', 18, weight='bold')] + cap
y = yy + 20; X0, W = 300, 420
for label, cs in rows8:
    a0 = sum(1 for c in cs if arf8(c) == 0); a1 = len(cs) - a0; tot = len(cs)
    body.append(text(24, y + 17, label, 13, INK))
    w0 = W * a0 / tot; w1 = W * a1 / tot
    if a0: body.append(f'<rect x="{X0}" y="{y}" width="{max(w0 - (1 if a1 else 0), 1):.1f}" height="24" rx="4" fill="{COL[0]}"><title>{html.escape(label)}: {a0} give SO(32)</title></rect>')
    if a1: body.append(f'<rect x="{X0 + w0 + (1 if a0 else 0):.1f}" y="{y}" width="{max(w1 - (1 if a0 else 0), 1):.1f}" height="24" rx="4" fill="{COL[1]}"><title>{html.escape(label)}: {a1} give USp(32)</title></rect>')
    if a0: body.append(text(X0 + 8, y + 17, f'{a0} SO(32)', 12, '#ffffff', 'start', 'bold'))
    if a1: body.append(text(X0 + W - 8, y + 17, f'{a1} USp(32)', 12, '#ffffff', 'end', 'bold'))
    y += 40
cap, yend = para(24, y + 8, 'The same rule holds for every nondegenerate chart of every rank (native_charts.py; ledger M14 to M16). With one supplied non-real phase, every structure gives SU(32); and every odd charge h is a native i for the charges silent to it (native_radical.py; ledger M17, M18).')
body += cap
out['plate-native-charts.svg'] = svg(760, yend + 14, body, 'The actual chart J8, classified')

# ---- plate 7: the count boundary ----
import math as _m
cap, yy = para(24, 56, 'Each point is a coherent sum of leaving a word alone a times and acting on it by an odd word b times, (a + b w)/sqrt(a^2 + b^2), drawn at angle atan2(b, a). Blue: finite order, classical (a zero count, or equal counts: the native real turn). Orange: unequal nonzero counts, infinite order, universal with the real turns.')
body = [text(24, 34, 'Plate 7 · The count boundary', 18, weight='bold')] + cap
cx, cy, R = 250, yy + 190, 150
body.append(f'<circle cx="{cx}" cy="{cy}" r="{R}" fill="none" stroke="{GRID}" stroke-width="2"/>')
body.append(f'<line x1="{cx - R - 20}" y1="{cy}" x2="{cx + R + 20}" y2="{cy}" stroke="{GRID}"/><line x1="{cx}" y1="{cy - R - 20}" x2="{cx}" y2="{cy + R + 20}" stroke="{GRID}"/>')
pts = {}
for a in range(-3, 4):
    for b in range(-3, 4):
        if (a, b) == (0, 0): continue
        g_ = _m.gcd(abs(a), abs(b)); key = (a // g_, b // g_)
        pts[key] = (a * b == 0 or abs(a) == abs(b))
for (a, b), classical in sorted(pts.items(), key=lambda kv: kv[1]):
    ang = _m.atan2(b, a); x = cx + R * _m.cos(ang); y = cy - R * _m.sin(ang)
    col = COL[0] if classical else COL[1]; r_ = 8 if classical else 6
    body.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="{r_}" fill="{col}" stroke="{SURF}" stroke-width="2"><title>counts {a} : {b} - {"finite order (classical)" if classical else "infinite order (universal)"}</title></circle>')
for (a, b), lab in (((1, 0), 'alone'), ((1, 1), '1 : 1 real turn'), ((0, 1), 'the word'), ((1, 2), '1 : 2'), ((2, 1), '2 : 1')):
    ang = _m.atan2(b, a); x = cx + (R + 18) * _m.cos(ang); y = cy - (R + 18) * _m.sin(ang)
    body.append(text(x, y + 4, lab, 12, INK, 'start' if _m.cos(ang) > 0.2 else 'middle' if abs(_m.cos(ang)) <= 0.2 else 'end'))
lx = 470
body.append(f'<circle cx="{lx}" cy="{yy + 60}" r="8" fill="{COL[0]}"/>'); body.append(text(lx + 16, yy + 64, 'finite order: classical (Clifford)', 13, INK))
body.append(f'<circle cx="{lx}" cy="{yy + 92}" r="6" fill="{COL[1]}"/>'); body.append(text(lx + 16, yy + 96, 'infinite order: universal', 13, INK))
body += para(lx - 8, yy + 130, 'One orange sum on one odd word, with the native real turns, gives SO or USp(2^m) by the Arf invariant from rank 6 on, and U(2^m) on a sector of an odd silent charge. No control qubit.', 12, INK2, 38)[0]
cap, yend = para(24, cy + R + 40, 'Why the boundary is exact: the square of the sum is z/conj(z) in Q(i), whose only roots of unity are +-1 and +-i (counts_boundary.py; ledger M19).')
body += cap
out['plate-counts.svg'] = svg(760, yend + 14, body, 'The count boundary')
ok = True
for name, s in out.items():
    path = os.path.join(HERE, 'plates', name)
    if '--write' in sys.argv:
        os.makedirs(os.path.dirname(path), exist_ok=True); open(path, 'w').write(s)
    same = os.path.exists(path) and open(path).read() == s; ok &= same
    print(f"{'PASS' if same else 'FAIL'}  plates/{name} is exactly the generated plate")
print("PASS" if ok else "FAIL")
