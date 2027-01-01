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
ok = True
for name, s in out.items():
    path = os.path.join(HERE, 'plates', name)
    if '--write' in sys.argv:
        os.makedirs(os.path.dirname(path), exist_ok=True); open(path, 'w').write(s)
    same = os.path.exists(path) and open(path).read() == s; ok &= same
    print(f"{'PASS' if same else 'FAIL'}  plates/{name} is exactly the generated plate")
print("PASS" if ok else "FAIL")
