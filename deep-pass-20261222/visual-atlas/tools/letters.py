"""Raised letters in the font of the pages, for the CAD files. Own code. Needs numpy, fontTools, brotli and manifold3d.
The outlines come from assets/fonts-print.css, with a tolerance of a fiftieth of a millimetre. A line begins at x = 0, and y = 0 is the middle of its capital letters."""
import base64, functools, io, os, re
import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
WEIGHT, MIDDLE, TOLERANCE = 600, .3636, .02                   # half the height of a capital letter, in units of the size; millimetres


@functools.lru_cache(1)
def font():
    from fontTools.ttLib import TTFont
    for m in re.finditer(r'@font-face\s*{([^}]*)}', open(os.path.join(HERE, '..', 'assets', 'fonts-print.css'), encoding='utf8').read()):
        if "'Inter Atlas'" in m[1] and 'font-weight:%d' % WEIGHT in m[1]:
            return TTFont(io.BytesIO(base64.b64decode(re.search(r'base64,([^)]*)', m[1])[1])))


@functools.lru_cache(None)
def outline(text, size):
    """the flat shape of a line, and its width"""
    import manifold3d as m3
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
                    cur += [tuple((1 - t) ** 2 * b[i] + 2 * t * (1 - t) * c[i] + t * t * e[i] for i in (0, 1)) for t in (.25, .5, .75, 1)]
            elif op == 'closePath':
                out.append([((x + u) * size / em, (v / em - MIDDLE) * size) for u, v in cur][::-1])
                cur = []
            else:
                raise ValueError(op)
        x += G[name].width
    return m3.CrossSection(out).simplify(TOLERANCE), x * size / em


def body(text, size, depth):
    """a closed body from z = 0 to z = depth"""
    return outline(text, size)[0].extrude(depth)


def mesh(text, size, depth):
    """vertices, triangles and normals of what can be seen of it: the fronts and the sides. The backs lie on a plate"""
    import manifold3d as m3
    P = [np.asarray(p, float) for p in outline(text, size)[0].to_polygons()]
    V, N, F, n = [np.column_stack([np.vstack(P), np.full(sum(map(len, P)), depth)])], [np.tile([0., 0, 1], (sum(map(len, P)), 1))], [np.asarray(m3.triangulate([p.tolist() for p in P]))], sum(map(len, P))
    for p in P:
        q = np.roll(p, -1, 0)
        d = q - p
        out = np.column_stack([d[:, 1], -d[:, 0], np.zeros(len(p))]) / np.linalg.norm(d, axis=1)[:, None]
        z, h, i = np.zeros(len(p)), np.full(len(p), depth), n + 4 * np.arange(len(p))
        V.append(np.stack([np.column_stack([p, z]), np.column_stack([q, z]), np.column_stack([q, h]), np.column_stack([p, h])], 1).reshape(-1, 3))
        N.append(np.repeat(out, 4, 0))
        F += [np.column_stack([i, i + 1, i + 2]), np.column_stack([i, i + 2, i + 3])]
        n += 4 * len(p)
    return np.vstack(V), np.vstack(F), np.vstack(N)
