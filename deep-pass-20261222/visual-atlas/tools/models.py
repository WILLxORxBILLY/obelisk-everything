"""CAD files for the algebra exhibits, from the specification in data/algebra.js, for the five families of meanings, from data/worlds.js, for the verdict, from data/verdict.js, and for the insulator cut in three, from data/papers.js. Needs CadQuery, manifold3d and numpy (tools/requirements.txt).
For each exhibit, in models/:
  NAME.step  an assembly of exact solids (spheres, cylinders, tori, lofts), named and coloured, in millimetres
  NAME.stl   the exact union of the object itself, closed, in millimetres; without the frame of premises and the hairline axes, which are labels
  NAME.glb   glTF 2.0 with physically based materials; every part is a named node with its meaning in 'extras'
and models/index.json with sizes, volumes, counts and the checksum of the specification, which tools/check.py compares with the data. Run tools/usdz.py after it.
usage: python tools/models.py [exhibit ...]"""
import hashlib, json, math, os, struct, sys
from concurrent.futures import ProcessPoolExecutor
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
import numpy as np

OUT = os.path.join(ATLAS, 'models')
from algebra import MAT                                       # the one material table
import palette
MAT = {**MAT, **{r: (tuple(round(c, 4) for c in palette.lin(palette.colours('light')[r])), 0, .5) for r in ('countermodel', 'derived', 'open')}, 'plate': ((.6, .6, .6), 0, .75)}      # only the verdict and the twin boxes have these
GAP = .22                                                     # half the slit between a white and a black half
LABEL = ('supplied', 'hair')                                  # parts that are labels, not part of the object
spec_sum = lambda spec: hashlib.sha256(json.dumps(spec['groups'], sort_keys=True).encode()).hexdigest()


def srgb(c):
    return [1.055 * x ** (1 / 2.4) - .055 if x > .0031308 else 12.92 * x for x in c]


def unit(v):
    v = np.array(v, float)
    return v / np.linalg.norm(v)


def frame_y(d):
    """a rotation whose y axis is d"""
    y = unit(d)
    x = unit(np.cross([0, 0, 1], y)) if abs(y[2]) < .95 else unit(np.cross([1, 0, 0], y))
    return np.column_stack([x, y, np.cross(x, y)])


# ------------------------------------------------------------------------------------------------ triangle meshes, for GLB and STL
def segs(r, tol=.022):
    """how many straight sides keep a circle of radius r within tol millimetres"""
    return max(10, min(96, 2 * math.ceil(math.pi / math.acos(1 - min(tol / r, .5)) / 2)))


def sphere(r=1):
    n = segs(r)
    m = max(8, n // 2 + 2)
    V, F = [[0, 1, 0]], []
    for i in range(1, m):
        a = math.pi * i / m
        V += [[math.sin(a) * math.sin(2 * math.pi * k / n), math.cos(a), math.sin(a) * math.cos(2 * math.pi * k / n)] for k in range(n)]
    V.append([0, -1, 0])
    for k in range(n):
        F.append([0, 1 + k, 1 + (k + 1) % n])
        F.append([len(V) - 1, 1 + (m - 2) * n + (k + 1) % n, 1 + (m - 2) * n + k])
        for i in range(m - 2):
            a, b = 1 + i * n + k, 1 + i * n + (k + 1) % n
            F += [[a, a + n, b], [b, a + n, b + n]]
    return np.array(V, float), np.array(F), np.array(V, float)


def revolve(profile, n=20):
    """a closed solid of revolution about y from (radius, height) points, bottom to top; flat shading across corners"""
    V, N, F = [], [], []
    def ring(r, y, nr, ny):
        V.extend([[r * math.sin(2 * math.pi * k / n), y, r * math.cos(2 * math.pi * k / n)] for k in range(n)])
        N.extend([[nr * math.sin(2 * math.pi * k / n), ny, nr * math.cos(2 * math.pi * k / n)] for k in range(n)])
    for (r0, y0), (r1, y1) in zip(profile, profile[1:]):
        d = math.hypot(r1 - r0, y1 - y0)
        nr, ny = (y1 - y0) / d, -(r1 - r0) / d
        b = len(V)
        ring(r0, y0, nr, ny)
        ring(r1, y1, nr, ny)
        for k in range(n):
            a, c = b + k, b + (k + 1) % n
            F += [[a, c, a + n], [c, c + n, a + n]]
    return np.array(V, float), np.array(F), np.array(N, float)


def arc_mesh(R, r, a0, a1):
    n = segs(r)
    full = abs(a1 - a0 - 2 * math.pi) < 1e-3
    m = max(8, int(abs(a1 - a0) / (2 * math.pi) * segs(R)))
    V, N, F = [], [], []
    for i in range(m + (0 if full else 1)):
        t = a0 + (a1 - a0) * i / m
        c, s = math.cos(t), math.sin(t)
        for k in range(n):
            p = 2 * math.pi * k / n
            e = math.cos(p)
            V.append([(R + r * e) * c, (R + r * e) * s, r * math.sin(p)])
            N.append([e * c, e * s, math.sin(p)])
    L = m if full else m + 1
    for i in range(m):
        for k in range(n):
            a, b, c, d = i * n + k, i * n + (k + 1) % n, ((i + 1) % L) * n + k, ((i + 1) % L) * n + (k + 1) % n
            F += [[a, c, b], [b, c, d]]
    if not full:
        for i, s in ((0, -1), (m, 1)):
            t = a0 + (a1 - a0) * i / m
            b = len(V)
            V.append([R * math.cos(t), R * math.sin(t), 0])
            N.append([-s * math.sin(t), s * math.cos(t), 0])
            for k in range(n):
                V.append(V[i * n + k])
                N.append(N[b])
            for k in range(n):
                F.append([b, b + 1 + k, b + 1 + (k + 1) % n] if s < 0 else [b, b + 1 + (k + 1) % n, b + 1 + k])
    return np.array(V, float), np.array(F), np.array(N, float)


def cap_mesh(r, g=GAP):
    """a little less than half a ball, on the side of +y: what is above the plane y = g"""
    n, m, a = segs(r), 12, math.asin(g / r)
    V, F = [], []
    for i in range(m):
        t = a + (math.pi / 2 - a) * i / m
        V += [[r * math.cos(t) * math.sin(2 * math.pi * k / n), r * math.sin(t), r * math.cos(t) * math.cos(2 * math.pi * k / n)] for k in range(n)]
    V.append([0, r, 0])
    for k in range(n):
        for i in range(m - 1):
            p, q = i * n + k, i * n + (k + 1) % n
            F += [[p, q, p + n], [q, q + n, p + n]]
        F.append([(m - 1) * n + k, (m - 1) * n + (k + 1) % n, m * n])
    N = [list(np.array(v) / r) for v in V]
    b = len(V)
    V += [[0, g, 0]] + V[:n]
    N += [[0, -1, 0]] * (n + 1)
    F += [[b, b + 1 + (k + 1) % n, b + 1 + k] for k in range(n)]
    return np.array(V, float), np.array(F), np.array(N, float)


def slab_mesh(w, h, d, r, n=5):
    """a box with rounded upright edges"""
    P = []
    for k, (x, z) in enumerate(((1, 1), (-1, 1), (-1, -1), (1, -1))):
        for i in range(n + 1):
            a = math.pi / 2 * (k + i / n)
            P.append([x * (w / 2 - r) + r * math.cos(a), z * (d / 2 - r) + r * math.sin(a)])
    m = len(P)
    V, N, F = [], [], []
    for i in range(m):
        for s in (-1, 1):
            V.append([P[i][0], s * h / 2, P[i][1]])
            c = [P[i][0] - np.sign(P[i][0]) * (w / 2 - r), 0, P[i][1] - np.sign(P[i][1]) * (d / 2 - r)]
            N.append(list(unit(c)))
    for i in range(m):
        a, b, c, e = 2 * i, 2 * i + 1, 2 * ((i + 1) % m), 2 * ((i + 1) % m) + 1
        F += [[a, b, c], [b, e, c]]
    for s in (-1, 1):
        b = len(V)
        V.append([0, s * h / 2, 0])
        N.append([0, s, 0])
        for p in P:
            V.append([p[0], s * h / 2, p[1]])
            N.append([0, s, 0])
        for i in range(m):
            j = (i + 1) % m
            F.append([b, b + 1 + j, b + 1 + i] if s > 0 else [b, b + 1 + i, b + 1 + j])
    return np.array(V, float), np.array(F), np.array(N, float)


def band_section(R, w, t, half, a):
    """corners of the band's cross section at angle a: half turns of twist in one lap"""
    q = a / 2 * half
    up, out = np.array([math.cos(q), math.sin(q)]), np.array([-math.sin(q), math.cos(q)])
    return [(s * up * w / 2 + e * out * t / 2) for s, e in ((1, 1), (1, -1), (-1, -1), (-1, 1))]


def band_mesh(R, w, t, half, n=192):
    """the band as a closed solid: a rectangle carried round a circle, turned by half a turn or not"""
    V, N, F = [], [], []
    put = lambda c, a: [(R + c[1]) * math.sin(a), c[0], (R + c[1]) * math.cos(a)]
    for i in range(n):
        a = 2 * math.pi * i / n
        S = band_section(R, w, t, half, a)
        for k in range(4):
            e = S[(k + 1) % 4] - S[k]
            nn = unit([e[1], -e[0]])
            if nn @ S[k] < 0:
                nn = -nn
            for c in (S[k], S[(k + 1) % 4]):
                V.append(put(c, a))
                N.append([nn[1] * math.sin(a), nn[0], nn[1] * math.cos(a)])
    for i in range(n):
        for k in range(4):
            a, b = i * 8 + 2 * k, i * 8 + 2 * k + 1
            j = (i + 1) % n
            kk = (k + 2) % 4 if (i + 1 == n and half % 2) else k    # after one lap of a twisted band the section comes back turned over
            c, d = j * 8 + 2 * kk, j * 8 + 2 * kk + 1
            F += [[a, b, c], [b, d, c]]
    V, F, N = np.array(V, float), np.array(F), np.array(N, float)
    f = F[0]
    if np.cross(V[f[1]] - V[f[0]], V[f[2]] - V[f[0]]) @ N[f[0]] < 0:
        F = F[:, ::-1]
    return V, F, N


def parts(spec):
    """every part: (shape key, mesh maker, rotation, position, material, name, tag)"""
    for g in spec['groups']:
        for d, tag in zip(g['data'], g['tags']):
            k, r = g['kind'], g['r']
            if k == 'ball':
                yield ('ball', r), lambda r=r: (lambda S: (S[0] * r, S[1], S[2]))(sphere(r)), np.eye(3), np.array(d), g, tag
            elif k == 'rod':
                a, b = np.array(d[:3]), np.array(d[3:])
                L = round(float(np.linalg.norm(b - a)), 4)
                yield ('rod', r, L), lambda r=r, L=L: revolve([(1e-9, -L / 2), (r, -L / 2), (r, L / 2), (1e-9, L / 2)], segs(r)), frame_y(b - a), (a + b) / 2, g, tag
            elif k == 'coin':
                t, c = d[6], .25
                yield ('coin', r, t), lambda r=r, t=t, c=c: revolve([(1e-9, -t / 2), (r - c, -t / 2), (r, c - t / 2), (r, t / 2 - c), (r - c, t / 2), (1e-9, t / 2)], segs(r)), frame_y(d[3:6]), np.array(d[:3]), g, tag
            elif k == 'half':
                yield ('half', r), lambda r=r: cap_mesh(r), frame_y(d[3:6]), np.array(d[:3]), g, tag
            elif k == 'slab':
                yield ('slab', *d[3:], r), lambda d=d, r=r: slab_mesh(*d[3:], r), np.eye(3), np.array(d[:3]), g, tag
            elif k == 'arc':
                u, v = unit(d[3:6]), unit(d[6:9])
                R, a0, a1 = d[9:]
                yield ('arc', R, r, a0, a1), lambda R=R, r=r, a0=a0, a1=a1: arc_mesh(R, r, a0, a1), np.column_stack([u, v, np.cross(u, v)]), np.array(d[:3]), g, tag
            elif k == 'band':
                R, w, t, half = d[3:]
                yield ('band', R, w, t, half), lambda R=R, w=w, t=t, half=half: band_mesh(R, w, t, int(half)), np.eye(3), np.array(d[:3]), g, tag


            elif k == 'text':
                import letters
                size, depth, align, back = d[3:]
                R = np.diag([-1., 1., -1.]) if back else np.eye(3)
                yield ('text', tag, size, depth), lambda t=tag, s=size, h=depth: letters.mesh(t, s, h), R, np.array(d[:3]) - R @ np.array([align * letters.outline(tag, size)[1], 0, 0]), g, tag


# ------------------------------------------------------------------------------------------------ writers
def write_glb(spec, path):
    bin_, views, acc, meshes, nodes, mats, mi, ki = bytearray(), [], [], [], [], [], {}, {}

    def put(arr, target, typ, comp, mm=False):
        while len(bin_) % 4:
            bin_.append(0)
        b = arr.tobytes()
        views.append(dict(buffer=0, byteOffset=len(bin_), byteLength=len(b), target=target))
        bin_.extend(b)
        a = dict(bufferView=len(views) - 1, componentType=comp, count=len(arr) if typ != 'SCALAR' else arr.size, type=typ)
        if mm:
            a.update(min=[float(x) for x in arr.min(0)], max=[float(x) for x in arr.max(0)])
        acc.append(a)
        return len(acc) - 1

    geo = {}
    for key, make, R, p, g, tag in parts(spec):
        if g['mat'] not in mi:
            c, metal, rough = MAT[g['mat']]
            mi[g['mat']] = len(mats)
            mats.append(dict(name=g['mat'], pbrMetallicRoughness=dict(baseColorFactor=[*c, 1], metallicFactor=metal, roughnessFactor=rough)))
        if key not in geo:
            V, F, N = make()
            V = V / 1000                                     # glTF is in metres
            geo[key] = (put(V.astype('<f4'), 34962, 'VEC3', 5126, True), put(N.astype('<f4'), 34962, 'VEC3', 5126), put(F.astype('<u4').ravel(), 34963, 'SCALAR', 5125))
        mk = (key, g['mat'])
        if mk not in ki:
            a, n, f = geo[key]
            ki[mk] = len(meshes)
            meshes.append(dict(name='%s %s' % (key[0], g['mat']), primitives=[dict(attributes=dict(POSITION=a, NORMAL=n), indices=f, material=mi[g['mat']])]))
        q = quat(R)
        nd = dict(mesh=ki[mk], name=g['name'] + ('' if tag is None else ' ' + (','.join(map(str, tag)) if isinstance(tag, list) else str(tag))), translation=[round(float(x) / 1000, 7) for x in p], extras=dict(meaning=g['name'], tag=tag))
        if abs(q[3] - 1) > 1e-9:
            nd['rotation'] = [round(float(x), 7) for x in q]
        nodes.append(nd)
    top = dict(name=spec['title'], children=list(range(len(nodes))), extras=dict(source=spec.get('source', 'deep-pass-20261222/visual-atlas/tools/algebra.py'), note='What each mark stands for: tools/encodings.json. Premises are supplied: the dashed frame.'))
    nodes.append(top)
    js = dict(asset=dict(version='2.0', generator='obelisk visual atlas, tools/models.py'), scene=0, scenes=[dict(name=spec['title'], nodes=[len(nodes) - 1])], nodes=nodes, meshes=meshes, materials=mats, accessors=acc, bufferViews=views, buffers=[dict(byteLength=len(bin_))])
    j = json.dumps(js, separators=(',', ':')).encode()
    j += b' ' * (-len(j) % 4)
    bin_ += b'\0' * (-len(bin_) % 4)
    with open(path, 'wb') as f:
        f.write(struct.pack('<III', 0x46546C67, 2, 12 + 8 + len(j) + 8 + len(bin_)) + struct.pack('<II', len(j), 0x4E4F534A) + j + struct.pack('<II', len(bin_), 0x004E4942) + bytes(bin_))
    return len(nodes) - 1


def quat(R):
    t = np.trace(R)
    if t > 0:
        s = 2 * math.sqrt(1 + t)
        q = [(R[2, 1] - R[1, 2]) / s, (R[0, 2] - R[2, 0]) / s, (R[1, 0] - R[0, 1]) / s, s / 4]
    else:
        i = int(np.argmax(np.diag(R)))
        j, k = (i + 1) % 3, (i + 2) % 3
        s = 2 * math.sqrt(max(1e-12, 1 + R[i, i] - R[j, j] - R[k, k]))
        q = [0, 0, 0, (R[k, j] - R[j, k]) / s]
        q[i], q[j], q[k] = s / 4, (R[j, i] + R[i, j]) / s, (R[k, i] + R[i, k]) / s
    return np.array(q) / np.linalg.norm(q)


def write_stl(spec, path):
    """the exact union of every part as one closed body (Manifold library)"""
    import manifold3d as m3
    cache, bodies = {}, []
    for key, make, R, p, g, tag in parts(spec):
        if g['mat'] in spec.get('labels', LABEL):
            continue
        if key[0] == 'text' and key not in cache:
            import letters
            cache[key] = letters.body(*key[1:])
        if key not in cache:
            V, F, _ = make()
            W, ix = np.unique(np.round(V, 5), axis=0, return_inverse=True)
            T = ix.ravel()[F]
            T = T[(T[:, 0] != T[:, 1]) & (T[:, 1] != T[:, 2]) & (T[:, 0] != T[:, 2])]
            m = m3.Manifold(m3.Mesh(W.astype('f4'), T.astype('u4')))
            assert m.status() == m3.Error.NoError and m.volume() > 0, (spec['id'], key, m.status(), m.volume())
            cache[key] = m
        bodies.append(cache[key].transform(np.column_stack([R, p]).astype(float)))
    u = m3.Manifold.batch_boolean(bodies, m3.OpType.Add)
    me = u.to_mesh()
    V, T = np.asarray(me.vert_properties)[:, :3], np.asarray(me.tri_verts)
    A, B, C = V[T[:, 0]], V[T[:, 1]], V[T[:, 2]]
    n = np.cross(B - A, C - A)
    n /= np.maximum(np.linalg.norm(n, axis=1, keepdims=True), 1e-20)
    rec = np.zeros(len(T), dtype=[('d', '<f4', (12,)), ('a', '<u2')])
    rec['d'] = np.hstack([n, A, B, C])
    with open(path, 'wb') as f:
        f.write(('Obelisk visual atlas: ' + spec['title']).encode('ascii', 'replace')[:79].ljust(80, b' ') + struct.pack('<I', len(T)) + rec.tobytes())
    bb = [float(x) for x in u.bounding_box()]
    return dict(triangles=len(T), volume_mm3=round(u.volume(), 2), pieces=len(u.decompose()), closed=True, size_mm=[round(bb[i + 3] - bb[i], 2) for i in range(3)])


def write_step(spec, path):
    """exact solids in an assembly. Equal parts share one solid, so the file stays small"""
    import cadquery as cq
    from OCP.gp import gp_Trsf
    cache = {}

    def solid(key):
        k = key[0]
        if k == 'ball':
            return cq.Workplane().sphere(key[1]).val()
        if k == 'rod':
            return cq.Solid.makeCylinder(key[1], key[2], cq.Vector(0, -key[2] / 2, 0), cq.Vector(0, 1, 0))
        if k == 'coin':
            return cq.Workplane('XZ').circle(key[1]).extrude(key[2] / 2, both=True).edges().chamfer(.25).val()
        if k == 'half':
            return cq.Solid.makeSphere(key[1], cq.Vector(0, 0, 0), cq.Vector(0, 1, 0), math.degrees(math.asin(GAP / key[1])), 90, 360)
        if k == 'slab':
            w, h, d, r = key[1:]
            return cq.Workplane('XZ').rect(w, d).extrude(h / 2, both=True).edges('|Y').fillet(r).val()
        if k == 'arc':
            R, r, a0, a1 = key[1:]
            from OCP.BRepPrimAPI import BRepPrimAPI_MakeTorus
            from OCP.gp import gp_Ax2, gp_Dir, gp_Pnt
            full = abs(a1 - a0 - 2 * math.pi) < 1e-3
            ax = gp_Ax2(gp_Pnt(0, 0, 0), gp_Dir(0, 0, 1), gp_Dir(math.cos(a0), math.sin(a0), 0))
            if full:
                return cq.Solid(BRepPrimAPI_MakeTorus(ax, R, r).Solid())
            from OCP.BRepPrimAPI import BRepPrimAPI_MakeRevol
            from OCP.gp import gp_Ax1
            disc = cq.Face.makeFromWires(cq.Wire.makeCircle(r, cq.Vector(R * math.cos(a0), R * math.sin(a0), 0), cq.Vector(-math.sin(a0), math.cos(a0), 0)))
            return cq.Shape.cast(BRepPrimAPI_MakeRevol(disc.wrapped, gp_Ax1(gp_Pnt(0, 0, 0), gp_Dir(0, 0, 1)), a1 - a0).Shape())
        R, w, t, half = key[1:]
        wires, n = [], 24
        for i in range(n + 1):                                # a loft through 25 sections; the last one is the first, turned over or not
            a = 2 * math.pi * i / n
            P = [cq.Vector((R + c[1]) * math.sin(a), c[0], (R + c[1]) * math.cos(a)) for c in band_section(R, w, t, int(half), a)]
            wires.append(cq.Wire.makePolygon(P, close=True))
        halves = [cq.Solid.makeLoft(wires[:n // 2 + 1], False), cq.Solid.makeLoft(wires[n // 2:], False)]
        return halves[0].fuse(halves[1], tol=1e-3).Solids()[0]

    asm = cq.Assembly(name=spec['id'])
    count = 0
    for key, _, R, p, g, tag in parts(spec):
        if key[0] == 'text':                                  # letters have thousands of faces. Here the plates stay blank
            continue
        if key not in cache:
            cache[key] = solid(key)
        t = gp_Trsf()
        t.SetValues(*[float(x) for row in np.column_stack([R, p]) for x in row])
        c = srgb(MAT[g['mat']][0])
        count += 1
        asm.add(cache[key], loc=cq.Location(t), name='%s %d' % (re.sub(r'[^\w +,-]', ' ', g['name']), count), color=cq.Color(*[float(x) for x in c], 1))
    asm.export(path, 'STEP')
    txt = open(path, encoding='latin-1').read()
    txt = re.sub(r"(FILE_NAME\('[^']*',)'[^']*'", r"\1'2027-01-01T00:00:00'", txt)      # no build time and no machine detail in the file
    txt = re.sub(r"FILE_NAME\('[^']*'", "FILE_NAME('%s.step'" % spec['id'], txt)
    open(path, 'w', encoding='latin-1').write(txt)
    vol = {k: float(s.Volume()) for k, s in cache.items()}
    return dict(parts=count, solids=len(cache), valid=not [k for k, s in cache.items() if not s.isValid()], invalid=[list(map(str, k)) for k, s in cache.items() if not s.isValid()]), vol


def one(spec):
    name = os.path.join(OUT, spec['id'])
    n = sum(len(g['data']) for g in spec['groups'])
    r = dict(id=spec['id'], title=spec['title'], spec=spec_sum(spec), parts=n)
    r['glb'] = dict(nodes=write_glb(spec, name + '.glb'))
    r['stl'] = write_stl(spec, name + '.stl')
    r['step'], vol = write_step(spec, name + '.step')
    # the triangle mesh of each part against the exact solid: volumes agree closely, so STL and STEP are the same object
    worst = 0
    import manifold3d as m3
    for key, make, *_ in {k[0]: k for k in parts(spec) if k[0][0] != 'text'}.values():
        V, F, _ = make()
        a, b, c = V[F[:, 0]], V[F[:, 1]], V[F[:, 2]]
        v = abs(float(np.einsum('ij,ij->i', a, np.cross(b, c)).sum() / 6))
        worst = max(worst, abs(v / vol[key] - 1))
    r['mesh_vs_exact'] = round(worst, 4)
    for e in ('glb', 'stl', 'step'):
        r[e]['bytes'] = os.path.getsize('%s.%s' % (name, e))
    return r


def twin_solids():
    import twins
    T = read_js('twins.js')
    return [twins.solid(T, o) for o in T['pairs']]


if __name__ == '__main__':
    os.makedirs(OUT, exist_ok=True)
    A = {**read_js('algebra.js')['exhibits'], 'families': read_js('worlds.js')['solid'], 'verdict': read_js('verdict.js')['solid'], 'insulator': read_js('papers.js')['solid'], **{s['id']: s for s in twin_solids()}}
    want = sys.argv[1:] or list(A)
    with ProcessPoolExecutor(4) as ex:
        res = list(ex.map(one, [A[k] for k in want]))
    p = os.path.join(OUT, 'index.json')
    old = {r['id']: r for r in jload(p)} if os.path.exists(p) else {}
    old.update({r['id']: r for r in res})
    idx = [old[k] for k in A if k in old]
    json.dump(idx, open(p, 'w'), indent=1)
    write_js('models.js', 'models', {r['id']: {k: r[k] for k in ('parts', 'spec', 'glb', 'stl', 'step', 'usdz') if k in r} for r in idx}, 'Sizes and counts of the CAD files in models/.')
    for r in res:
        print('%-6s parts %4d; GLB %d nodes, %.0f kB; STL %d triangles, %d piece(s), %.0f cm3/1000, %s mm, %.1f MB; STEP %d parts from %d solids, valid %s, %.1f MB; mesh against exact volume %.2f%%' % (
            r['id'], r['parts'], r['glb']['nodes'], r['glb']['bytes'] / 1e3, r['stl']['triangles'], r['stl']['pieces'], r['stl']['volume_mm3'], 'x'.join('%.0f' % x for x in r['stl']['size_mm']), r['stl']['bytes'] / 1e6, r['step']['parts'], r['step']['solids'], r['step']['valid'], r['step']['bytes'] / 1e6, 100 * r['mesh_vs_exact']))
