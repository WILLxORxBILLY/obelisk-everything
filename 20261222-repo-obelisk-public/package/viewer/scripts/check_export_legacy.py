#!/usr/bin/env python3
"""check_export.py — audit an Obelisk OBJ or GLB export against the approved geometry.

Usage:  python3 check_export.py model.obj [--json report.json]
        python3 check_export.py model.glb

Stdlib only. Y is up (OBJ/glTF convention). The unit is detected from `ideal_cone`
(apex height = base radius = the export's scale), then everything is measured in unit
coordinates: height h in [0,1], axis distance r, direction from +x toward +z.

Checks, with the governing statement (theory at origin/main 1d62e719; see THEORY-REFS.md):
  CONE      cone has unit height, base radius 1, 45° sides                      S49 / RULES D1
  APEX      apex marker present, at A, not labelled as an application choice     S49 / A13
  POLES     global 0°, output 90°, local 180°, input 270°                         S49 / D2
  EXPR      every expression on or outside the cone, none at the apex            S47, S49 / A13
  REFSTATE  no reference state drawn as a single point; ghosts outside the cone  S47, S48
  OPPOSE    opposition lines = exactly the pairs with negative pairing from A    RULES D12, D13
  ENVELOPE  drawn state space contains every expression and the whole cone        S50 / A5, A6, A7
  HEADER    export states window, A, L1, L2, L3, V and reading status            State Law (S28, S41, S42)
  MTL       the referenced .mtl ships with the OBJ
Exit code: 0 if no FAIL, 1 otherwise.
"""
import sys, os, re, json, math, struct, itertools, collections

TOL = 1e-3


# ----------------------------------------------------------------------------- loading
def load_obj(path):
    objs, cur, V, header, mtllib = collections.OrderedDict(), None, [], [], None
    for line in open(path, encoding='utf-8', errors='replace'):
        if line.startswith('#'):
            header.append(line[1:].strip()); continue
        p = line.split()
        if not p:
            continue
        t = p[0]
        if t == 'mtllib':
            mtllib = ' '.join(p[1:])
        elif t in ('o', 'g'):
            cur = ' '.join(p[1:]) or f'unnamed_{len(objs)}'
            objs.setdefault(cur, dict(verts=[], faces=0, segs=[], mat=None))
        elif t == 'usemtl' and cur:
            objs[cur]['mat'] = p[1] if len(p) > 1 else None
        elif t == 'v':
            V.append(tuple(float(c) for c in p[1:4]))
            if cur is None:
                cur = 'default'; objs.setdefault(cur, dict(verts=[], faces=0, segs=[], mat=None))
            objs[cur]['verts'].append(V[-1])
        elif t == 'f' and cur:
            objs[cur]['faces'] += 1
        elif t == 'l' and cur:
            idx = [int(s.split('/')[0]) for s in p[1:]]
            idx = [i - 1 if i > 0 else len(V) + i for i in idx]
            objs[cur]['segs'] += [(V[a], V[b]) for a, b in zip(idx, idx[1:])]
    return objs, header, mtllib


def _mat_mul(a, b):
    return [sum(a[r + 4 * k] * b[k + 4 * c] for k in range(4)) for c in range(4) for r in range(4)]


def _trs(n):
    if 'matrix' in n:
        return list(n['matrix'])
    t = n.get('translation', [0, 0, 0]); s = n.get('scale', [1, 1, 1]); q = n.get('rotation', [0, 0, 0, 1])
    x, y, z, w = q
    R = [1 - 2 * (y * y + z * z), 2 * (x * y + z * w), 2 * (x * z - y * w), 0,
         2 * (x * y - z * w), 1 - 2 * (x * x + z * z), 2 * (y * z + x * w), 0,
         2 * (x * z + y * w), 2 * (y * z - x * w), 1 - 2 * (x * x + y * y), 0, 0, 0, 0, 1]
    for c in range(3):
        for r in range(3):
            R[r + 4 * c] *= s[c]
    R[12], R[13], R[14] = t
    return R


def _apply(M, p):
    x, y, z = p
    return (M[0] * x + M[4] * y + M[8] * z + M[12], M[1] * x + M[5] * y + M[9] * z + M[13],
            M[2] * x + M[6] * y + M[10] * z + M[14])


def load_glb(path):
    b = open(path, 'rb').read()
    if b[:4] != b'glTF':
        raise SystemExit('not a GLB file')
    jl = struct.unpack('<I', b[12:16])[0]
    J = json.loads(b[20:20 + jl])
    bin_off = 20 + jl + 8
    comp = {5126: ('f', 4), 5123: ('H', 2), 5125: ('I', 4), 5121: ('B', 1)}
    ncomp = {'SCALAR': 1, 'VEC2': 2, 'VEC3': 3, 'VEC4': 4}

    def acc(i):
        a = J['accessors'][i]; bv = J['bufferViews'][a['bufferView']]
        fmt, sz = comp[a['componentType']]; n = ncomp[a['type']]
        off = bin_off + bv.get('byteOffset', 0) + a.get('byteOffset', 0); stride = bv.get('byteStride', sz * n)
        return [struct.unpack_from('<' + fmt * n, b, off + k * stride) for k in range(a['count'])]

    objs = collections.OrderedDict()
    mats = [m.get('name') for m in J.get('materials', [])]

    def walk(ni, M):
        n = J['nodes'][ni]
        W = _mat_mul(M, _trs(n))
        name = n.get('name', f'node_{ni}')
        if 'mesh' in n:
            d = objs.setdefault(name, dict(verts=[], faces=0, segs=[], mat=None))
            for prim in J['meshes'][n['mesh']]['primitives']:
                P = [_apply(W, p) for p in acc(prim['attributes']['POSITION'])]
                idx = acc(prim['indices']) if 'indices' in prim else [(i,) for i in range(len(P))]
                idx = [i[0] for i in idx]
                mode = prim.get('mode', 4)
                if 'material' in prim and prim['material'] < len(mats):
                    d['mat'] = mats[prim['material']]
                d['verts'] += P
                if mode == 4:
                    d['faces'] += len(idx) // 3
                elif mode == 1:
                    d['segs'] += [(P[idx[k]], P[idx[k + 1]]) for k in range(0, len(idx) - 1, 2)]
                elif mode == 3:
                    d['segs'] += [(P[idx[k]], P[idx[k + 1]]) for k in range(len(idx) - 1)]
        for c in n.get('children', []):
            walk(c, W)

    I = [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1]
    scene = J.get('scenes', [{}])[J.get('scene', 0)] if J.get('scenes') else {'nodes': list(range(len(J['nodes'])))}
    for r in scene.get('nodes', []):
        walk(r, I)
    header = []
    for src in (J.get('asset', {}).get('extras'), J.get('extras'), scene.get('extras')):
        if isinstance(src, dict):
            header += [f'{k}: {v}' for k, v in src.items()]
    return objs, header, None


# ----------------------------------------------------------------------------- checks
class Report:
    def __init__(self):
        self.items = []

    def add(self, check, status, msg, ref, detail=None):
        self.items.append(dict(check=check, status=status, message=msg, ref=ref, detail=detail))

    @property
    def failed(self):
        return any(i['status'] == 'FAIL' for i in self.items)


def bbox_centre(pts):
    return tuple((max(p[k] for p in pts) + min(p[k] for p in pts)) / 2 for k in range(3))


def main(path, json_out=None):
    ext = os.path.splitext(path)[1].lower()
    objs, header, mtllib = load_glb(path) if ext == '.glb' else load_obj(path)
    R = Report()
    names = list(objs)

    # ---- scale & cone
    cone = objs.get('ideal_cone')
    if not cone or not cone['verts']:
        R.add('CONE', 'FAIL', 'no ideal_cone object; cannot set the unit', 'S49 / D1')
        return finish(R, path, json_out)
    s = max(p[1] for p in cone['verts'])
    if s <= 0:
        R.add('CONE', 'FAIL', 'cone apex not above the floor', 'S49'); return finish(R, path, json_out)
    U = lambda p: (p[0] / s, p[1] / s, p[2] / s)
    rad = lambda p: math.hypot(p[0], p[2])
    side = [U(p) for p in cone['verts'] if p[1] / s > 1e-6]
    base = [U(p) for p in cone['verts'] if abs(p[1]) / s <= 1e-6]
    res = max((abs(rad(p) - (1 - p[1])) for p in side), default=1)
    base_r = max((rad(p) for p in base), default=0)
    st = 'PASS' if res < 1e-3 and abs(base_r - 1) < 1e-3 else 'FAIL'
    R.add('CONE', st, f'scale {s:g}; side residual {res:.2e}; base radius {base_r:.4f} (unit)', 'S49 / D1')

    # ---- apex
    apex = next((n for n in names if n.lower().startswith('apex') or n.lower() == 'a_apex'), None)
    if not apex:
        R.add('APEX', 'WARN', 'no apex marker object', 'S49 / A13')
    else:
        c = U(bbox_centre(objs[apex]['verts']))
        mat = objs[apex]['mat'] or ''
        ok = abs(c[1] - 1) < 0.02 and rad(c) < 0.02
        st = 'PASS' if ok and not mat.startswith('application_choice') else ('WARN' if ok else 'FAIL')
        R.add('APEX', st, f'{apex} at h={c[1]:.3f}, r={rad(c):.3f}; material {mat!r}', 'S49 / A13',
              'apex is A (approved), not an application choice' if mat.startswith('application_choice') else None)

    # ---- poles
    want = {'global': 0, 'output': 90, 'local': 180, 'input': 270}
    for k, deg in want.items():
        n = next((x for x in names if x.lower() == f'pole_{k}'), None)
        if not n:
            R.add('POLES', 'WARN', f'pole_{k} missing', 'S49 / D2'); continue
        c = U(bbox_centre(objs[n]['verts']))
        a = math.degrees(math.atan2(c[2], c[0])) % 360
        err = min(abs(a - deg), 360 - abs(a - deg))
        R.add('POLES', 'PASS' if err < 1 else 'FAIL', f'{n} at {a:.2f}° (want {deg}°)', 'S49 / D2')

    # ---- expressions
    rx = re.compile(r'^expressions?_\d+$|^expression_\d+', re.I)
    ex = [n for n in names if rx.match(n) and objs[n]['verts']]
    E = {}
    bad, touch = [], []
    for n in ex:
        pts = objs[n]['verts']; c = U(bbox_centre(pts))
        radius = max(math.dist(U(p), c) for p in pts)
        h, r = c[1], rad(c)
        dep = r - (1 - h)
        E[n] = dict(c=c, h=h, r=r, dep=dep, ang=math.degrees(math.atan2(c[2], c[0])) % 360, mat=objs[n]['mat'])
        if dep < -TOL or (abs(h - 1) < 0.02 and r < 0.02) or h < -TOL or h > 1 + TOL:
            bad.append((n, round(h, 4), round(dep, 4)))
        elif dep / math.sqrt(2) < radius:
            touch.append(n)
    lumped = [n for n in names if re.match(r'^expressions?(_activation)?$', n, re.I) and objs[n]['verts']]
    for n in lumped:
        c = U(bbox_centre(objs[n]['verts']))
        if math.dist(c, (0, 0, 0)) < 0.05:
            R.add('EXPR', 'FAIL', f'{n}: one marker at the origin (inside the cone) — positions were not exported', 'S47 / A13')
    if not ex:
        R.add('EXPR', 'FAIL', 'no expression objects (names expressions_N)', 'S47')
    else:
        R.add('EXPR', 'FAIL' if bad else 'PASS',
              f'{len(ex)} expressions; inside cone / at apex / out of height range: {len(bad)}', 'S47, S49 / A13',
              bad or None)
        if touch:
            R.add('EXPR', 'WARN', f'{len(touch)} expression markers intersect the cone surface (centre outside)',
                  'drawing only', touch)
        zero = [n for n in ex if abs(E[n]['c'][0]) < 1e-6 and abs(E[n]['c'][2]) < 1e-6 and abs(E[n]['c'][1]) < 1e-6]
        if zero:
            R.add('EXPR', 'FAIL', f'{len(zero)} expressions exported at the origin (positions lost)', 'S47', zero)
        groups = collections.Counter(E[n]['mat'] for n in ex)
        R.add('EXPR', 'INFO', f'materials/groups: {dict(groups)}', 'legend must say what colour means')

    # ---- reference states / ghosts
    ref = [n for n in names if 'reference_state' in n.lower() or 'ghost' in n.lower()]
    for n in ref:
        pts = objs[n]['verts']
        if not pts:
            R.add('REFSTATE', 'FAIL', f'{n} has no geometry', 'S48'); continue
        c = U(bbox_centre(pts))
        if max(math.dist(U(p), c) for p in pts) < 0.1:  # a single marker
            dep = rad(c) - (1 - c[1])
            R.add('REFSTATE', 'FAIL' if dep < 0 else 'WARN',
                  f'{n} is a single point (dep {dep:.3f}); a reference state is a state, a set of expressions',
                  'S47, S48')
        else:
            inside = sum(1 for p in pts if rad(U(p)) - (1 - U(p)[1]) < -0.03)
            R.add('REFSTATE', 'PASS' if inside == 0 else 'WARN',
                  f'{n}: {len(pts)} vertices; {inside} clearly inside the cone', 'S47, S48')
    pulls = [n for n in names if 'pull' in n.lower()]
    for n in pulls:
        R.add('REFSTATE', 'PASS' if objs[n]['segs'] else 'FAIL', f'{n}: {len(objs[n]["segs"])} line segments', 'S48')
    if not ref and not pulls:
        R.add('REFSTATE', 'WARN', 'no reference-state ghosts or pull lines in this export', 'S48')

    # ---- opposition
    def fromA(c):
        return (c[0], c[2], 1 - c[1])
    truth = {frozenset((a, b)) for a, b in itertools.combinations(E, 2)
             if sum(x * y for x, y in zip(fromA(E[a]['c']), fromA(E[b]['c']))) < 0}
    opp = [n for n in names if 'oppos' in n.lower()]
    if not opp:
        R.add('OPPOSE', 'WARN' if truth else 'PASS', f'no opposition object; {len(truth)} opposed pairs exist', 'D12, D13')
    for n in opp:
        segs = objs[n]['segs']

        def near(p):
            q = U(p)
            k = min(E, key=lambda m: math.dist(q, E[m]['c'])) if E else None
            return k if k and math.dist(q, E[k]['c']) < 0.03 else None
        drawn, unmatched = set(), 0
        for a, b in segs:
            ka, kb = near(a), near(b)
            if ka and kb and ka != kb:
                drawn.add(frozenset((ka, kb)))
            else:
                unmatched += 1
        wrong, missing = drawn - truth, truth - drawn
        topk = re.search(r'top_?k|subset|only', n, re.I)
        st = 'FAIL' if wrong or (missing and not topk) or (not segs and truth) else ('WARN' if unmatched else 'PASS')
        R.add('OPPOSE', st, f'{n}: {len(segs)} segments; pairs drawn {len(drawn)}, true {len(truth)}, '
                            f'wrong {len(wrong)}, missing {len(missing)}, segments not between expressions {unmatched}',
              'D12, D13', sorted(map(sorted, list(missing)[:10])) if missing else None)

    # ---- envelope / state space
    envs = [n for n in names if n.lower().startswith('drawing_candidate') or 'state_space' in n.lower()]
    for n in envs:
        pts = [U(p) for p in objs[n]['verts']]
        if not pts:
            R.add('ENVELOPE', 'FAIL', f'{n} has no geometry', 'S50 / A5, A6'); continue
        spread = max(math.dist(p, pts[0]) for p in pts)
        if spread < 1e-6:
            R.add('ENVELOPE', 'FAIL', f'{n} collapsed to a single point', 'S50 / A5'); continue
        top = max(p[1] for p in pts); bottom = min(p[1] for p in pts)
        rings = collections.defaultdict(dict)
        for p in pts:
            rings[round(p[1], 4)][round(math.atan2(p[2], p[0]) % (2 * math.pi), 4)] = rad(p)
        levels = sorted(rings)
        is_grid = len(levels) >= 3 and all(len(rings[l]) >= 8 for l in levels)

        def ring_at(l, a):
            angs = sorted(rings[l]); a %= 2 * math.pi
            j = next((k for k, x in enumerate(angs) if x >= a), 0)
            a0, a1 = angs[j - 1], angs[j]
            span = (a1 - a0) % (2 * math.pi) or 2 * math.pi
            t = ((a - a0) % (2 * math.pi)) / span
            return rings[l][a0] * (1 - t) + rings[l][a1] * t

        def env_r(h, a):
            if is_grid:   # bilinear on the ring grid (height levels x angle)
                if h < levels[0] or h > levels[-1]:
                    return None
                k = next(k for k, l in enumerate(levels) if l >= h)
                l0, l1 = levels[max(k - 1, 0)], levels[k]
                t = 0 if l1 == l0 else (h - l0) / (l1 - l0)
                return ring_at(l0, a) * (1 - t) + ring_at(l1, a) * t
            band = [p for p in pts if abs(p[1] - h) <= 0.035]   # fallback: generous upper bound
            if not band:
                return None
            sect = [p for p in band if abs(((math.atan2(p[2], p[0]) - a + math.pi) % (2 * math.pi)) - math.pi) <= math.radians(8)]
            return max(rad(p) for p in (sect or band))
        R.add('ENVELOPE', 'INFO', f'{n}: containment by {"ring-grid interpolation" if is_grid else "band maximum (lenient)"}',
              'method')
        outside = []
        for m, e in E.items():
            if e['h'] > top + 1e-6:
                outside.append((m, round(e['h'], 3), 'above envelope top')); continue
            R_ = env_r(e['h'], math.atan2(e['c'][2], e['c'][0]))
            if R_ is not None and e['r'] > R_ + 0.005:
                outside.append((m, round(e['r'], 3), round(R_, 3)))
        R.add('ENVELOPE', 'FAIL' if outside else 'PASS',
              f'{n}: {len(outside)} of {len(E)} expressions outside the drawn state space', 'S50 / A6', outside or None)
        cone_out = top < 1 - 1e-3
        R.add('ENVELOPE', 'FAIL' if cone_out else 'PASS',
              f'{n}: top at h={top:.3f}; the cone above it is {"outside" if cone_out else "inside"}', 'S50 / A5')
        R.add('ENVELOPE', 'PASS' if bottom >= -TOL and top <= 1 + TOL else 'FAIL',
              f'{n}: height range [{bottom:.3f}, {top:.3f}]', 'S50 / A7')
        if 'candidate' not in n.lower():
            R.add('ENVELOPE', 'WARN', f'{n} is not labelled a candidate; the drawing rule is open', 'S50 §12')

    # ---- second invocations (separate maps)
    sec = [n for n in names if n.lower().startswith('second_invocation')]
    if sec:
        R.add('INVOCATION', 'INFO', f'{len(sec)} second-invocation objects: each invocation is one A\'s space; '
                                    'draw it as a separate map', 'S44 / A2, A3')

    # ---- header
    hdr = ' '.join(header).lower()
    need = ['window', 'moment', 'a', 'l1', 'l2', 'l3', 'v', 'status']
    missing = [k for k in need if not re.search(rf'(^|\W){re.escape(k)}\s*[:=]', hdr)]
    R.add('HEADER', 'FAIL' if missing else 'PASS',
          'header fields missing: ' + ', '.join(missing) if missing else 'header carries window, moment, A, L1, L2, L3, V, status',
          'State Law (S28, S41, S42)')
    if re.search(r'(^|\W)a\s*[:=]\s*(?!a_\[will fixes\])[^\s,;]+', hdr) and 'a_[will fixes]' not in hdr:
        R.add('HEADER', 'WARN', 'A is named in the header; A is fixed by Will — leave A_[Will fixes] unless he named it',
              'K1; A is fixed by Will')

    # ---- mtl
    if ext == '.obj':
        if not mtllib:
            R.add('MTL', 'WARN', 'no mtllib line', '-')
        else:
            there = os.path.exists(os.path.join(os.path.dirname(os.path.abspath(path)), mtllib))
            R.add('MTL', 'PASS' if there else 'WARN', f'{mtllib} {"found" if there else "not shipped with the OBJ"}', '-')
    return finish(R, path, json_out)


def finish(R, path, json_out):
    order = {'FAIL': 0, 'WARN': 1, 'PASS': 2, 'INFO': 3}
    print(f'Obelisk export audit: {path}')
    for i in sorted(R.items, key=lambda i: (order[i['status']], i['check'])):
        print(f"  [{i['status']:4}] {i['check']:10} {i['message']}   ({i['ref']})")
        if i['detail'] and i['status'] in ('FAIL', 'WARN'):
            d = i['detail'] if isinstance(i['detail'], list) else [i['detail']]
            for x in d[:8]:
                print(f'           - {x}')
            if len(d) > 8:
                print(f'           … {len(d) - 8} more')
    c = collections.Counter(i['status'] for i in R.items)
    print(f"  summary: {c.get('FAIL', 0)} FAIL, {c.get('WARN', 0)} WARN, {c.get('PASS', 0)} PASS")
    if json_out:
        json.dump(R.items, open(json_out, 'w'), indent=1, default=str)
    return 1 if R.failed else 0


if __name__ == '__main__':
    if len(sys.argv) < 2:
        print(__doc__); sys.exit(2)
    jo = sys.argv[sys.argv.index('--json') + 1] if '--json' in sys.argv else None
    sys.exit(main(sys.argv[1], jo))
