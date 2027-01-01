"""Colour checks for the role palette, read from assets/atlas.css: every pair of the five coloured roles, under normal vision and under
simulated protanopia, deuteranopia and tritanopia (Machado, Oliveira and Fernandes 2009, severity 1), as distances in OKLab times 100,
and the contrast with the surface. Own code, standard library. 'control' is a neutral grey on purpose and is told apart by its shape."""
import itertools, os, re, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
ROLES = ['derived', 'supplied', 'countermodel', 'open', 'price']
SIM = {'protan': [[.152286, 1.052583, -.204868], [.114503, .786281, .099216], [-.003882, -.048116, 1.051998]],
       'deutan': [[.367322, .860646, -.227968], [.280085, .672501, .047413], [-.011820, .042940, .968881]],
       'tritan': [[1.255528, -.076749, -.178779], [-.078411, .930809, .147602], [.004733, .691367, .303900]]}


def lin(h):
    v = [int(h[i:i + 2], 16) / 255 for i in (1, 3, 5)]
    return [c / 12.92 if c <= .04045 else ((c + .055) / 1.055) ** 2.4 for c in v]


def oklab(c):
    l, m, s = (sum(a * b for a, b in zip(r, c)) for r in ((.4122214708, .5363325363, .0514459929), (.2119034982, .6806995451, .1073969566), (.0883024619, .2817188376, .6299787005)))
    l, m, s = (abs(x) ** (1 / 3) * (1 if x >= 0 else -1) for x in (l, m, s))
    return (.2104542553 * l + .7936177850 * m - .0040720468 * s, 1.9779984951 * l - 2.4285922050 * m + .4505937099 * s, .0259040371 * l + .7827717662 * m - .8086757660 * s)


def sim(c, k):
    return [min(1, max(0, sum(a * b for a, b in zip(r, c)))) for r in SIM[k]] if k else c


def dist(a, b, k=None):
    return 100 * sum((x - y) ** 2 for x, y in zip(oklab(sim(lin(a), k)), oklab(sim(lin(b), k)))) ** .5


def contrast(a, b):
    la, lb = (sum(w * c for w, c in zip((.2126, .7152, .0722), lin(h))) for h in (a, b))
    return (max(la, lb) + .05) / (min(la, lb) + .05)


def themes():
    css = read(os.path.join(ATLAS, 'assets', 'atlas.css'))
    light = css[css.index(':root {'):css.index(":root[data-theme='dark']")]
    dark = css[css.index(":root[data-theme='dark']"):]
    dark = dark[:dark.index('}')]
    get = lambda t: dict(re.findall(r'--([\w-]+):\s*(#[0-9a-fA-F]{6})', t))
    return {'light': get(light), 'dark': {**get(light), **get(dark)}}


def check():
    """[(name, ok, detail)]"""
    out = []
    for name, t in themes().items():
        pairs = list(itertools.combinations(ROLES, 2))
        for k, floor in ((None, 15), ('protan', 8), ('deutan', 8), ('tritan', 7)):
            d, a, b = min((dist(t[a], t[b], k), a, b) for a, b in pairs)
            out.append(('palette %s, %s: worst of all %d pairs' % (name, k or 'normal vision', len(pairs)), d >= floor, '%.1f (%s and %s), floor %d' % (d, a, b, floor)))
        low = min((contrast(t[r], t['surface']), r) for r in ROLES)
        line = min((contrast(t[r], t['surface']), r) for r in ('supplied-line', 'open-line', 'countermodel', 'derived', 'price'))
        out.append(('palette %s: contrast of fills with the surface' % name, low[0] >= 2.4, '%.2f to 1 at worst (%s); every mark also has a text label' % low))
        out.append(('palette %s: contrast of outlines with the surface' % name, line[0] >= 3, '%.2f to 1 at worst (%s)' % line))
        txt = min((contrast(t[r], t['surface']), r) for r in ('ink', 'ink-2'))
        out.append(('palette %s: contrast of body text' % name, txt[0] >= 4.5, '%.2f to 1 at worst (%s)' % txt))
    return out


if __name__ == '__main__':
    for n, ok, d in check():
        print('PASS' if ok else 'FAIL', n, d)
