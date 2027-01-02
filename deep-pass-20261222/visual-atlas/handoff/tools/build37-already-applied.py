"""atlas 37: the twin boxes as solid objects. Run once in the atlas folder"""
import os
os.chdir('REPO/deep-pass-20261222/visual-atlas')
def edit(p, *pairs):
    s = open(p, encoding='utf8').read()
    for a, b in pairs:
        assert s.count(a) == 1, (p, s.count(a), a[:110])
        s = s.replace(a, b)
    open(p, 'w', encoding='utf8').write(s)
open('tools/letters.py', 'w', encoding='utf8').write('''"""Raised letters in the font of the pages, for the CAD files: as a triangle mesh and as exact solids. Own code. Needs numpy, fontTools, brotli and manifold3d, and for the solids CadQuery.
The outlines come from assets/fonts-print.css. A text begins at the left end of its line, and its middle height is 0: that is the middle of a capital letter."""
import base64, functools, io, os, re, tempfile
import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
WEIGHT, MIDDLE = 600, .3636                                   # half the height of a capital letter, in units of the size


@functools.lru_cache(1)
def font():
    from fontTools.ttLib import TTFont
    for m in re.finditer(r'@font-face\\s*{([^}]*)}', open(os.path.join(HERE, '..', 'assets', 'fonts-print.css'), encoding='utf8').read()):
        if "'Inter Atlas'" in m[1] and 'font-weight:%d' % WEIGHT in m[1]:
            f = TTFont(io.BytesIO(base64.b64decode(re.search(r'base64,([^)]*)', m[1])[1])))
            f.flavor = None
            return f


def outline(text, size, steps=5):
    """the closed curves of all letters as polygons, outer ones to the left, and the width of the line"""
    from fontTools.pens.recordingPen import DecomposingRecordingPen
    f = font()
    G, at, em, x, out = f.getGlyphSet(), f.getBestCmap(), f['head'].unitsPerEm, 0, []
    for ch in text:
        name, pen, cur = at[ord(ch)], DecomposingRecordingPen(G), []
        G[name].draw(pen)
        for op, a in pen.value:
            if op == 'moveTo':
                cur = [a[0]]
            elif op == 'lineTo':
                cur.append(a[0])
            elif op == 'qCurveTo':
                for k in range(len(a) - 1):
                    b, c = cur[-1], a[k]
                    e = a[k + 1] if k == len(a) - 2 else ((c[0] + a[k + 1][0]) / 2, (c[1] + a[k + 1][1]) / 2)
                    cur += [tuple((1 - t) ** 2 * b[i] + 2 * t * (1 - t) * c[i] + t * t * e[i] for i in (0, 1)) for t in (np.arange(steps) + 1) / steps]
            elif op == 'closePath':
                out.append(np.array([(x + u, v) for u, v in cur])[::-1] * size / em)
                cur = []
            else:
                raise ValueError(op)
        x += G[name].width
    return out, x * size / em


def mesh(text, size, depth):
    """vertices, triangles and flat normals. The letters stand on z = 0 and rise to z = depth"""
    import manifold3d as m3
    m = m3.CrossSection([p.tolist() for p in outline(text, size)[0]]).extrude(depth).to_mesh()
    V, F = np.asarray(m.vert_properties, float)[:, :3], np.asarray(m.tri_verts)
    V = V - [0, MIDDLE * size, 0]
    P = V[F].reshape(-1, 3)
    n = np.cross(P[1::3] - P[::3], P[2::3] - P[::3])
    n /= np.maximum(np.linalg.norm(n, axis=1, keepdims=True), 1e-20)
    return P, np.arange(len(P)).reshape(-1, 3), np.repeat(n, 3, axis=0)


@functools.lru_cache(1)
def ttf():
    p = os.path.join(tempfile.mkdtemp(), 'letters.ttf')
    font().save(p)
    return p


def solid(text, size, depth):
    """the same as exact solids, with the curves of the font"""
    import cadquery as cq
    s = cq.Workplane('XY').text(text, size, depth, fontPath=ttf(), halign='left', valign='baseline', combine=False).val()
    b, P = s.BoundingBox(), np.vstack(outline(text, size)[0])
    return s.translate(cq.Vector(float(P[:, 0].min()) - b.xmin, float(P[:, 1].min()) - MIDDLE * size - b.ymin, -b.zmin))          # the kernel places a line by its own rule, and the page by the one above
''')
edit('tools/twins.py', ("import math, os, re, sys\n", "import itertools, math, os, re, sys\n"), ("def main():\n    notes = jload(", '''# the columns of the faces and their heads, as in assets/twins2d.js. tools/check.py compares them
COLS = {'O1': [(-54, 'left'), (-44, 'left'), (54, 'right')], 'O2': [(-54, 'left'), (-8, 'center'), (18, 'center'), (54, 'right')], 'O3': [(-54, 'left'), (-34, 'left'), (54, 'right')], 'O4': [(-54, 'left'), (54, 'right')]}
HEADS = {'O2': ['', 'left', 'right', 'compared'], 'O3': ['mark', 'goes to', 'and comes']}


def solid(T, o):
    """both boxes of one question as a list of exact solids for the CAD files, in millimetres. From the front the two boxes are the same, word for word. Inside is the world, and on the back stands
    in which fact the two differ. T is the content of data/twins.js"""
    P, (w, h, d), G, ALIGN = T['pairs'][o], T['box'], [], {'left': 0, 'center': .5, 'right': 1}
    for k, world in enumerate(P['worlds']):
        dx, side = (2 * k - 1) * (w / 2 + 13), ('left', 'right')[k]
        add = lambda kind, mat, name, r, data, tags: G.append(dict(kind=kind, mat=mat, name='%s box: %s' % (side, name), r=r, data=[[round(float(v), 4) + 0. for v in x] for x in data], tags=tags))
        for g in world['groups']:
            add(g['kind'], g['mat'], g['name'], g['r'], [[x[0] + dx, x[1], x[2] + d / 2] + ([x[3] + dx, x[4], x[5] + d / 2] if g['kind'] == 'rod' else list(x[3:])) for x in g['data']], g['tags'])
        c = [(a, b, e) for a in (-1, 1) for b in (-1, 1) for e in (-1, 1)]
        edges = [(p, q) for p, q in itertools.combinations(c, 2) if sum(a != b for a, b in zip(p, q)) == 1]
        at = lambda p: [dx + p[0] * w / 2, p[1] * h / 2, p[2] * d / 2]
        add('rod', 'countermodel', 'the frame of a world that is a countermodel', 1.1, [at(p) + at(q) for p, q in edges], [None] * 12)
        add('ball', 'countermodel', 'a corner of the frame', 1.1, [at(p) for p in c], [None] * 8)
        add('slab', 'plate', 'the face: what can be read there', .5, [[dx, 0, d / 2, w, h, 2]], [None])
        words, put = [], lambda t, x, y, size, align: words.append(([dx + x, y, d / 2 + 1, size, .6, ALIGN[align], 0], t))
        top = 14.5 if o in HEADS else 23.5
        step = min(11, (top + 32) / (len(P['face']['rows']) - 1 or 1))
        put(P['face']['title'], -54, 38, 7.4, 'left')
        for (x, a), t in zip(COLS[o], HEADS.get(o, ())):
            if t:
                put(t, x, 25, 5, a)
        for i, r in enumerate(P['face']['rows']):
            for (x, a), t in zip(COLS[o], r):
                if t:
                    put(t, x, top - i * step, 5.9, a)
        put(P['face']['foot'], -54, -41.5, 5, 'left')
        add('text', 'black', 'words on the face', 0, [x for x, _ in words], [t for _, t in words])
        add('slab', 'plate', 'the back: what is so in this world', .5, [[dx, -h / 2 + 9, -d / 2, w, 18, 2]], [None])
        add('text', 'black', 'words on the back', 0, [[dx, -h / 2 + 9, -d / 2 - 1, 8, .6, .5, 1]], [T['notes'][o]['worlds'][k][0]])
    return dict(id='twin-' + o.lower(), title='%s: two boxes with the same face and different worlds behind it' % T['notes'][o]['title'], source='deep-pass-20261222/visual-atlas/tools/twins.py', groups=G)


def main():
    notes = jload('''))
edit('tools/models.py',
 ("for r in ('countermodel', 'derived', 'open')}}      # only the verdict has these\n", "for r in ('countermodel', 'derived', 'open')}, 'plate': ((.6, .6, .6), 0, .75)}      # only the verdict and the twin boxes have these\n"),
 ("# ------------------------------------------------------------------------------------------------ writers\n", '''            elif k == 'text':
                import letters
                size, depth, align, back = d[3:]
                R = np.diag([-1., 1., -1.]) if back else np.eye(3)
                yield ('text', tag, size, depth), lambda t=tag, s=size, h=depth: (lambda V, F, N: (V, F, N))(*letters.mesh(t, s, h)), R, np.array(d[:3]) - R @ np.array([align * letters.outline(tag, size)[1], 0, 0]), g, tag


# ------------------------------------------------------------------------------------------------ writers
'''),
 ("        R, w, t, half = key[1:]\n        wires, n = [], 24\n", "        if k == 'text':\n            import letters\n            return letters.solid(*key[1:])\n        R, w, t, half = key[1:]\n        wires, n = [], 24\n"),
 ("'insulator': read_js('papers.js')['solid']}\n    want =", "'insulator': read_js('papers.js')['solid'], **{s['id']: s for s in twin_solids()}}\n    want ="),
 ("if __name__ == '__main__':\n    os.makedirs(OUT", '''def twin_solids():
    import twins
    T = read_js('twins.js')
    return [twins.solid(T, o) for o in T['pairs']]


if __name__ == '__main__':
    os.makedirs(OUT'''))
print('written')
