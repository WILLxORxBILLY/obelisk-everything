"""The colour map of the atlas, computed from the contract in encodings.json. Own code, Python 3 standard library.

A claim's role is a point (u, v) with entries -1, 0 or 1. Its colour in OKLab is  origin + u U + v V,  where U and V have equal length:
the same chroma and the same step in lightness, away from the ground, in two fixed hues. So opposite roles get opposite colours, 'price' is the sum of 'derived'
and 'countermodel', and 'control' is grey. Every other colour of the atlas is a pure grey.

  python3 tools/palette.py            check the map, and that assets/atlas.css holds exactly these colours
  python3 tools/palette.py --write    write the colour tokens into assets/atlas.css and data/encodings.js

The checks: every pair of roles under normal vision and under simulated protanopia, deuteranopia and tritanopia (Machado, Oliveira and
Fernandes 2009, severity 1), as distances in OKLab times 100; and the contrast with the surface."""
import itertools, math, os, re, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
C = jload(os.path.join(HERE, 'encodings.json'))
ROLES = list(C['colour']['roles'])
RGB2LMS = ((.4122214708, .5363325363, .0514459929), (.2119034982, .6806995451, .1073969566), (.0883024619, .2817188376, .6299787005))
LMS2LAB = ((.2104542553, .7936177850, -.0040720468), (1.9779984951, -2.4285922050, .4505937099), (.0259040371, .7827717662, -.8086757660))
SIM = {'protan': [[.152286, 1.052583, -.204868], [.114503, .786281, .099216], [-.003882, -.048116, 1.051998]],
       'deutan': [[.367322, .860646, -.227968], [.280085, .672501, .047413], [-.011820, .042940, .968881]],
       'tritan': [[1.255528, -.076749, -.178779], [-.078411, .930809, .147602], [.004733, .691367, .303900]]}
dot = lambda M, v: [sum(a * b for a, b in zip(r, v)) for r in M]


def inverse(M):
    (a, b, c), (d, e, f), (g, h, i) = M
    D = a * (e * i - f * h) - b * (d * i - f * g) + c * (d * h - e * g)
    return [[(e * i - f * h) / D, (c * h - b * i) / D, (b * f - c * e) / D], [(f * g - d * i) / D, (a * i - c * g) / D, (c * d - a * f) / D], [(d * h - e * g) / D, (b * g - a * h) / D, (a * e - b * d) / D]]


LAB2LMS, LMS2RGB = inverse(LMS2LAB), inverse(RGB2LMS)


def lin(h):
    v = [int(h[i:i + 2], 16) / 255 for i in (1, 3, 5)]
    return [c / 12.92 if c <= .04045 else ((c + .055) / 1.055) ** 2.4 for c in v]


def oklab(c):
    return dot(LMS2LAB, [abs(x) ** (1 / 3) * (1 if x >= 0 else -1) for x in dot(RGB2LMS, c)])


def rgb(lab):
    return dot(LMS2RGB, [x ** 3 for x in dot(LAB2LMS, lab)])


def hexof(lab):
    f = lambda c: 12.92 * c if c <= .0031308 else 1.055 * c ** (1 / 2.4) - .055
    return '#' + ''.join('%02x' % round(255 * f(min(1, max(0, c)))) for c in rgb(lab))


def role_lab(role, theme):
    """the linear map itself. 'step' is how much darker a plus answer makes the colour; it is negative in dark mode, for there the ground is dark"""
    k, t = C['colour'], C['colour'][theme]
    axis = lambda a: (-t['step'], t['chroma'] * math.cos(math.radians(k['hue'][a])), t['chroma'] * math.sin(math.radians(k['hue'][a])))
    (u, v), U, V = k['roles'][role]['at'], axis('u'), axis('v')
    return [o + u * x + v * y for o, x, y in zip((t['origin'], 0, 0), U, V)]


def colours(theme):
    return {**C['neutral'][theme], **{r: hexof(role_lab(r, theme)) for r in ROLES}}


def sim(c, k):
    return [min(1, max(0, x)) for x in dot(SIM[k], c)] if k else c


def dist(a, b, k=None):
    return 100 * math.dist(oklab(sim(lin(a), k)), oklab(sim(lin(b), k)))


def contrast(a, b):
    la, lb = (sum(w * c for w, c in zip((.2126, .7152, .0722), lin(h))) for h in (a, b))
    return (max(la, lb) + .05) / (min(la, lb) + .05)


def themes():
    """the colours that assets/atlas.css really holds"""
    css = read(os.path.join(ATLAS, 'assets', 'atlas.css'))
    light = css[css.index(':root {'):css.index(":root[data-theme='dark']")]
    dark = css[css.index(":root[data-theme='dark']"):]
    dark = dark[:dark.index('}')]
    get = lambda t: dict(re.findall(r'--([\w-]+):\s*(#[0-9a-fA-F]{6})', t))
    return {'light': get(light), 'dark': {**get(light), **get(dark)}}


def chroma(h):
    return math.hypot(*oklab(lin(h))[1:])


def check():
    """[(name, ok, detail)]"""
    out = []
    at = {r: x['at'] for r, x in C['colour']['roles'].items()}
    out.append(('colour: no two roles share a point of the logic plane', len({tuple(p) for p in at.values()}) == len(at), at))
    for name, t in themes().items():
        want = colours(name)
        bad = {k: (t.get(k), v) for k, v in want.items() if t.get(k) != v}
        out.append(('palette %s: the style sheet holds exactly the colours of the contract' % name, not bad, bad or '%d colours' % len(want)))
        L = {r: oklab(lin(t[r])) for r in ROLES}
        err = max(abs(a + b - 2 * o) for p, q in (('derived', 'supplied'), ('countermodel', 'open')) for a, b, o in zip(L[p], L[q], L['control']))
        err = max(err, max(abs(d + c - o - p) for d, c, o, p in zip(L['derived'], L['countermodel'], L['control'], L['price'])))
        out.append(('palette %s: opposite roles have opposite colours, and price is derived plus countermodel' % name, err < .004, 'largest error %.4f in OKLab, from rounding to 8 bits' % err))
        g = {k: chroma(v) for k, v in t.items() if k not in ROLES or k == 'control'}
        out.append(('palette %s: every colour that is not a role is a pure grey' % name, max(g.values()) < 1e-4, max(g, key=g.get)))
        pairs = list(itertools.combinations(ROLES, 2))
        for k, floor in ((None, 15), ('protan', 8), ('deutan', 8), ('tritan', 8)):
            d, a, b = min((dist(t[a], t[b], k), a, b) for a, b in pairs)
            out.append(('palette %s, %s: worst of all %d pairs' % (name, k or 'normal vision', len(pairs)), d >= floor, '%.1f (%s and %s), floor %d' % (d, a, b, floor)))
        low = min((contrast(t[r], t['surface']), r) for r in ROLES)
        out.append(('palette %s: contrast of every role colour with the surface' % name, low[0] >= 3, '%.2f to 1 at worst (%s)' % low))
        txt = min((contrast(t[r], t[s]), r, s) for r in ('ink', 'ink-2', 'ink-3') for s in ('surface', 'page'))
        out.append(('palette %s: contrast of text' % name, txt[0] >= 4.5, '%.2f to 1 at worst (%s on %s)' % txt))
    return out


def write():
    p = os.path.join(ATLAS, 'assets', 'atlas.css')
    css = read(p)
    for theme, head in (('light', ':root {'), ('dark', ":root[data-theme='dark'] {")):
        i = css.index(head)
        j = css.index('}', i)
        block = css[i:j]
        for k, v in colours(theme).items():
            block, n = re.subn(r'(--%s:\s*)#[0-9a-fA-F]{6}' % re.escape(k), lambda m: m.group(1) + v, block)
            assert n == 1, (theme, k, n)
        css = css[:i] + block + css[j:]
    open(p, 'w', encoding='utf8').write(css)
    write_js('encodings.js', 'encodings', {**C, 'words': jload(os.path.join(HERE, 'words.json')), 'hex': {t: colours(t) for t in ('light', 'dark')}}, 'The encoding contract: what every colour and every mark stands for, with the computed colours.')


if __name__ == '__main__':
    if '--write' in sys.argv:
        write()
    bad = 0
    for n, ok, d in check():
        bad += not ok
        print('PASS' if ok else 'FAIL', n, d)
    sys.exit(1 if bad else 0)
