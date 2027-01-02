"""The algebra exhibits: exact computation first, then one geometry specification per object. Own code, Python 3 standard library,
integers only (powers of 1/sqrt 2 are kept as an exponent). The browser scene, the GLB, STL and STEP files and the path-traced stills
are all made from the specification written here (data/algebra.js), so they cannot drift apart.

One grammar for every exhibit (tools/encodings.json, view 'algebra'):
  bead               one element: an act, a meaning, a resident or a thing
  grey, white, black    no sign given; sign +1; sign -1, always against a named reference
  half and half      both signs occur over the same signed act
  black rod          the two beads are other: swapping them costs -1. No rod: silent
  bar, bead at each end   one signed act and its two literal acts
  thin track         one step, one more contact
  coin in a loop     the sign picked up by going round the loop once
  hairline           an axis: one yes-or-no question
  dashed amber frame the premises under the object are supplied

  cover   contacts 12, 23 and 34 on four marks: the corners, edges and faces of a truncated octahedron are the acts, contacts and relations
  cross   the sixteen ways two contacts on independent parents can meet, each drawn as its own comparison graph, on a cube of four questions
  turns   the eight one-bit rules for a pair that is other, on a cube of three questions
  band    two contacts that share a mark: the strip of twin acts closes with half a twist, or without one
  ring    residents round a ring and the thing they hit
  charts  all 15,625 ways to put signed contacts on four marks, each at its own place, and the 153 that hide no sign
  lap     the lap 7, 39, 103, 71 that the handoff names, among the fifteen sums of four parents, and what one lap leaves
  apart   contacts that share no mark: a cube of sets of contacts, each square of it costs -1"""
import functools, itertools, math, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
import palette

# physically based materials, one table for the page, the GLB files and the path-traced stills: base colour (linear), metalness, roughness.
# Pure greys, and the one colour of a supplied premise
MAT = {'grey': ((.30, .30, .30), .45, .46), 'white': ((.87, .87, .87), 0, .30), 'black': ((.022, .022, .022), 0, .38), 'hair': ((.30, .30, .30), 0, .6),
       'supplied': (tuple(round(c, 4) for c in palette.lin(palette.colours('light')['supplied'])), 0, .55)}


# ------------------------------------------------------------------------------------------------ exact twisted group algebra
class Algebra:
    """basis e_a for a in F2^n, e_a e_b = (-1)^beta(a, b) e_(a+b), beta the strict upper triangle of the comparison form, so e_i^2 = 1"""

    def __init__(self, B):
        self.n = n = len(B)
        self.row = [sum(1 << j for j in range(n) if j > i and B[i][j]) for i in range(n)]

    def sign(self, a, b):
        s = 0
        i = 0
        while a >> i:
            if a >> i & 1:
                s ^= bin(self.row[i] & b).count('1') & 1
            i += 1
        return -1 if s else 1

    def mul(self, x, y):
        (k, c), (l, d) = x, y
        o = {}
        for a, u in c:
            for b, v in d:
                o[a ^ b] = o.get(a ^ b, 0) + self.sign(a, b) * u * v
        return norm(k + l, o)


def norm(k, o):
    """(1/sqrt2)^k times an integer combination, reduced so that equal elements have equal keys"""
    o = {a: v for a, v in o.items() if v}
    while k >= 2 and o and all(v % 2 == 0 for v in o.values()):
        o = {a: v // 2 for a, v in o.items()}
        k -= 2
    return (k if o else 0, tuple(sorted(o.items())))


neg = lambda x: (x[0], tuple((a, -v) for a, v in x[1]))
ONE = (0, ((0, 1),))
chart = lambda m: Algebra([[int(i != j) for j in range(m)] for i in range(m)])       # every pair of marks anticommutes
contact = lambda i, j, a=1, b=1: norm(1, {1 << i: a, 1 << j: b})


def orbit(A, gens):
    """all products of the generators (each its own inverse), with the table of right multiplications and the inverse of each"""
    idx, elems, inv, nxt = {ONE: 0}, [ONE], [ONE], []
    i = 0
    while i < len(elems):
        row = []
        for g in gens:
            y = A.mul(elems[i], g)
            if y not in idx:
                idx[y] = len(elems)
                elems.append(y)
                inv.append(A.mul(g, inv[i]))
            row.append(idx[y])
        nxt.append(row)
        i += 1
    return elems, inv, nxt


def action(A, x, xi):
    """conjugation on the marks: [(image mark, sign)]"""
    out = []
    for j in range(A.n):
        k, c = A.mul(A.mul(x, (0, ((1 << j, 1),))), xi)
        assert k == 0 and len(c) == 1 and abs(c[0][1]) == 1
        out.append((c[0][0].bit_length() - 1, c[0][1]))
    return tuple(out)


# ------------------------------------------------------------------------------------------------ geometry specification (millimetres)
add3 = lambda *v: [sum(c) for c in zip(*v)]
mul3 = lambda k, v: [k * c for c in v]
dot3 = lambda a, b: sum(x * y for x, y in zip(a, b))
cross3 = lambda a, b: [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]]
unit3 = lambda v: mul3(1 / math.sqrt(dot3(v, v)), v)


class Spec:
    """parts grouped by primitive and material. kinds and their numbers:
    ball [p] r; rod [a, b] r; arc [c, u, v, R, a0, a1] r; slab [p, w, h, d] r = rounding; coin [c, n, t] r; half [c, n] r, the half ball on
    the side of n; band [c, R, w, t, half turns]"""

    def __init__(self, id, title):
        self.d = dict(id=id, title=title, groups=[])
        self.g = {}

    def add(self, kind, mat, name, data, r=None, tag=None):
        key = (kind, mat, name, r)
        if key not in self.g:
            self.g[key] = dict(kind=kind, mat=mat, name=name, r=r, data=[], tags=[])
            self.d['groups'].append(self.g[key])
        self.g[key]['data'].append([round(float(x), 4) for x in data])
        self.g[key]['tags'].append(tag)

    def ball(self, mat, name, p, r, tag=None):
        self.add('ball', mat, name, p, r, tag)

    def rod(self, mat, name, a, b, r, tag=None):
        self.add('rod', mat, name, [*a, *b], r, tag)

    def arc(self, mat, name, c, u, v, R, r, a0, a1, tag=None):
        self.add('arc', mat, name, [*c, *u, *v, R, a0, a1], r, tag)

    def bow(self, mat, name, a, m, b, r, tag=None):
        """the circular arc from a through m to b"""
        p, q = add3(b, mul3(-1, a)), add3(m, mul3(-1, a))
        n = cross3(p, q)
        d = 2 * dot3(n, n)
        c = add3(a, mul3(dot3(p, p) / d, cross3(q, n)), mul3(dot3(q, q) / d, cross3(n, p)))
        u = add3(a, mul3(-1, c))
        R = math.sqrt(dot3(u, u))
        u = mul3(1 / R, u)
        w = add3(b, mul3(-1, c))
        v = unit3(add3(w, mul3(-dot3(w, u), u)))
        if dot3(add3(m, mul3(-1, c)), v) < 0:
            v = mul3(-1, v)
        t = math.atan2(dot3(w, v), dot3(w, u)) % (2 * math.pi)
        self.arc(mat, name, c, u, v, R, r, 0, t, tag)

    def coin(self, mat, name, c, n, r, t, tag=None):
        self.add('coin', mat, name, [*c, *unit3(n), t], r, tag)

    def half(self, mat, name, c, n, r, tag=None):
        self.add('half', mat, name, [*c, *unit3(n)], r, tag)

    def frame(self, x0, x1, z0, z1, y):
        """the dashed amber frame of supplied premises, with the same dashes as in the claim graph"""
        on, off, t = 5, 3.4, 1.0
        for lo, hi, sides, put in ((x0, x1, (z0, z1), lambda m, L, e: [m, y, e, L, t, t]), (z0, z1, (x0, x1), lambda m, L, e: [e, y, m, t, t, L])):
            n = max(2, round((hi - lo) / (on + off)))
            pitch = (hi - lo) / n
            for e in sides:
                for i in range(n):
                    self.add('slab', 'supplied', 'frame: the premises under this object are supplied', put(lo + (i + .5) * pitch, pitch * on / (on + off), e), .3, None)


# ------------------------------------------------------------------------------------------------ 1. the cover
MARKS = [(1, 1, 1), (1, -1, -1), (-1, 1, -1), (-1, -1, 1)]      # four marks as the corners of a tetrahedron: every two are equally far apart
OUT, IN = 41.0, 30.0


def corner(p):
    """where the symmetry of the tetrahedron that does p takes one fixed point. Turned so that the first square faces the viewer"""
    x, y, z = (sum(c * MARKS[p[m]][k] for m, c in enumerate((1.5, .5, -.5, -1.5))) for k in range(3))
    return unit3([z, -y, x])


def cover():
    A, E = chart(4), list(itertools.combinations(range(4), 2))
    el, inv, nxt = orbit(A, [contact(i, j) for i, j in E])
    acts = [action(A, x, y) for x, y in zip(el, inv)]
    pos = {x: i for i, x in enumerate(el)}
    twin = [pos[neg(x)] for x in el]
    perms = sorted({tuple(a for a, _ in s) for s in acts})
    CH = [E.index(e) for e in ((0, 1), (1, 2), (2, 3))]                       # the chain 12, 23, 34
    base = [0]                                                               # the 48 literal acts that the chain alone can reach
    for x in base:
        for k in CH:
            if nxt[x][k] not in base:
                base.append(nxt[x][k])
    vert = [perms.index(tuple(a for a, _ in s)) for s in acts]
    over = {}
    for x in base:
        over.setdefault(vert[x], []).append(x)
    assert len(base) == 48 and len(over) == 24 and all(acts[a] == acts[b] and twin[a] == b for a, b in over.values())
    P = [corner(p) for p in perms]
    edges = sorted({(min(v, vert[nxt[over[v][0]][k]]), max(v, vert[nxt[over[v][0]][k]]), i) for v in range(24) for i, k in enumerate(CH)})
    # faces: do two contacts in turn until the signed act comes back. What did the literal act do?
    faces = {}
    for v in range(24):
        for a, b in itertools.combinations(range(3), 2):
            x, cyc, k = over[v][0], [], 0
            while True:
                cyc.append(vert[x])
                x = nxt[x][CH[(a, b)[k % 2]]]
                k += 1
                if vert[x] == v and k % 2 == 0:
                    break
            sign = 1 if x == over[v][0] else -1 if x == twin[over[v][0]] else 0
            faces.setdefault((a, b, tuple(sorted(cyc))), dict(pair=[a, b], ring=cyc, sign=sign))
    faces = [faces[k] for k in sorted(faces)]
    assert len(edges) == 36 and len(faces) == 14 and 24 - len(edges) + len(faces) == 2 and all(f['sign'] == -1 for f in faces)
    # which literal act is drawn on the outer shell is free. An edge is crossed where that choice fails to fit the contact. Every face must
    # have an odd number of crossed edges, so seven is the least, and a perfect matching of the faces gives it
    rim = lambda f: {tuple(sorted((a, b))) for a, b in zip(f['ring'], f['ring'][1:] + f['ring'][:1])}
    R = [rim(f) for f in faces]
    shared = {}
    for a, b, k in edges:
        i, j = (n for n in range(14) if (a, b) in R[n])
        shared.setdefault((i, j), []).append((a, b))

    def match(todo, got):
        if not todo:
            return got
        i = todo[0]
        for j in todo[1:]:
            for e in shared.get((i, j), []):
                r = match([t for t in todo if t not in (i, j)], got + [e])
                if r:
                    return r
        return None
    crossed = set(match(list(range(14)), []))
    outer = {vert[0]: 0}                                                     # the unit is drawn outside
    todo = [vert[0]]
    con = {(a, b): CH[k] for a, b, k in edges}
    for v in todo:
        for (a, b), k in con.items():
            if v in (a, b):
                w, x = b if v == a else a, nxt[outer[v]][k]
                if (a, b) in crossed:
                    x = twin[x]
                if w not in outer:
                    outer[w] = x
                    todo.append(w)
                assert outer[w] == x
    for v, x in outer.items():
        assert v == vert[x]
    bad = [(a, b) for (a, b), k in con.items() if nxt[outer[a]][k] != outer[b]]
    assert set(bad) == crossed and len(crossed) == 7 and all(len(r & crossed) % 2 for r in R)
    # the sign of each lift is a choice. For each of the eight choices of three signs: which faces multiply to -1, the fewest crossings that fit them, and
    # which bars to turn round to get there. The fewest crossings are a shortest set of edges that meets exactly the faces with -1 an odd number of times
    step, far = [[None] * 14 for _ in range(14)], [[0 if i == j else 99 for j in range(14)] for i in range(14)]
    for i in range(14):
        todo2 = [i]
        for g in todo2:
            for h in range(14):
                e = shared.get((min(g, h), max(g, h)))
                if e and far[i][h] == 99:
                    far[i][h], step[i][h] = far[i][g] + 1, (g, e[0])
                    todo2.append(h)

    @functools.lru_cache(None)
    def pairs_up(left):
        """the shortest way to pair up these faces"""
        if not left:
            return 0, ()
        i, rest = left[0], left[1:]
        return min((far[i][j] + pairs_up(tuple(t for t in rest if t != j))[0], ((i, j),) + pairs_up(tuple(t for t in rest if t != j))[1]) for j in rest)
    signs = []
    for lifts in itertools.product((1, -1), repeat=3):
        turned = {k for k, s in zip(CH, lifts) if s < 0}
        go = lambda x, k: twin[nxt[x][k]] if k in turned else nxt[x][k]

        def once(f):
            x = first = over[f['ring'][0]][0]
            for i in range(len(f['ring'])):
                x = go(x, CH[f['pair'][i % 2]])
            return 1 if x == first else -1
        minus = tuple(i for i, f in enumerate(faces) if once(f) < 0)
        cost, two = pairs_up(minus)
        cut = set()
        for i, j in two:
            while j != i:
                j, e = step[i][j][0], step[i][j][1]
                cut ^= {e}
        assert len(cut) == cost and all(len(r & cut) % 2 == (i in minus) for i, r in enumerate(R))
        out2, todo2 = {vert[0]: 0}, [vert[0]]
        for v in todo2:
            for (a, b), k in con.items():
                if v in (a, b):
                    w, x = b if v == a else a, go(out2[v], k)
                    x = twin[x] if (a, b) in cut else x
                    if w not in out2:
                        out2[w] = x
                        todo2.append(w)
                    assert out2[w] == x
        signs.append(dict(lifts=list(lifts), minus=list(minus), least=cost, turn=[int(out2[v] != outer[v]) for v in range(24)]))
    four = [i for i, f in enumerate(faces) if len(f['ring']) == 4]
    assert len(four) == 6 and all(set(four) <= set(c['minus']) for c in signs)   # no choice takes a four-sided face away
    assert signs[0]['least'] == 7 and min(len(c['minus']) for c in signs) == 6 and all(sorted(c['minus']) == sorted(four + [i for i, f in enumerate(faces) if len(f['ring']) == 6 and c['lifts'][f['pair'][0]] * c['lifts'][f['pair'][1]] > 0]) for c in signs)
    # all six contacts: eight copies of the shell, one for each set of marks that turned negative
    plain = {}
    for x, s in enumerate(acts):
        if all(a == j for j, (a, _) in enumerate(s)):
            plain.setdefault(tuple(b for _, b in s), x)                       # the first literal act that only changes signs in this way
    side, shell, pats = [0] * len(el), [0] * len(el), sorted(plain, key=lambda n: (n.count(-1), n), reverse=False)
    for i, n in enumerate(pats):
        for y in base:
            x = pos[A.mul(el[plain[n]], el[y])]
            side[x], shell[x] = 1 if outer[vert[y]] == y else -1, i
            assert vert[x] == vert[y]
    assert all(side) and sorted(shell) == [i for i in range(8) for _ in range(48)] and all(side[x] == -side[twin[x]] and shell[x] == shell[twin[x]] for x in range(len(el)))
    at8 = []
    for n in pats:
        a = n[0] == -1
        b = a != (n[1] == -1)
        at8.append([50 * (2 * q - 1) for q in (a, b, n[3] == -1)])            # which marks are negative, as three yes-or-no answers: {1,2}, {2,3}, {3,4}
    S = Spec('cover', 'The cover of the chain 12, 23, 34: 24 signed acts, 48 literal acts')
    unit = vert[0]
    for v in range(24):
        o, i = mul3(OUT, P[v]), mul3(IN, P[v])
        S.rod('grey', 'bar: one signed act', o, i, .8, v)
        for p, sgn in ((o, 1), (i, -1)):
            S.ball('grey' if v != unit else 'white' if sgn == 1 else 'black', 'literal act' if v != unit else 'the unit, +1: the reference' if sgn == 1 else 'the other act over the unit, -1', p, 2.5, [v, sgn])
    for a, b, k in edges:
        for sa in (1, -1):
            sb = -sa if (a, b) in crossed else sa
            p, q = mul3(OUT if sa > 0 else IN, P[a]), mul3(OUT if sb > 0 else IN, P[b])
            if sa == sb:
                S.rod('grey', 'track: one contact', p, q, .55, [a, b, k])
            else:
                m = add3(mul3(.5, add3(p, q)), mul3(2.3 * sa, unit3(cross3(P[a], P[b]))))
                S.bow('grey', 'track: one contact, crossing over', p, m, q, .55, [a, b, k])
    for i, f in enumerate(faces):
        c = mul3(1 / len(f['ring']), add3(*[P[v] for v in f['ring']]))
        f['n'] = [round(t, 5) for t in unit3(c)]
        f['c'] = [round(t, 4) for t in mul3((OUT + IN) / 2, c)]
        S.coin('black', 'coin: once round this face costs -1', f['c'], f['n'], 5.0, 1.3, i)
    S.frame(-46, 46, -46, 46, -48)
    dist, todo = [0] + [None] * (len(el) - 1), [0]
    for x in todo:
        for y in nxt[x]:
            if dist[y] is None:
                dist[y] = dist[x] + 1
                todo.append(y)
    return dict(S.d, signs=signs, size=[len(el), len(set(acts)), len(perms)], chain=[48, 24, 24], contacts=[[i + 1, j + 1] for i, j in E], chainOf=CH, next=nxt, twin=twin, vert=vert, side=side, shell=shell, perm=[[a + 1 for a, _ in s] for s in acts], sign=[[b for _, b in s] for s in acts],
                dir=[[round(t, 5) for t in p] for p in P], R=[OUT, IN], edges=[list(e) for e in edges], faces=faces, unit=unit, at8=at8, patterns=[list(n) for n in pats], fewest=[dist.count(k) for k in range(max(dist) + 1)])


# ------------------------------------------------------------------------------------------------ 2. sixteen meetings
def cross():
    rows = []
    for m in range(16):
        M = [[m & 1, m >> 1 & 1], [m >> 2 & 1, m >> 3 & 1]]
        B4 = [[0, 1, M[0][0], M[0][1]], [1, 0, M[1][0], M[1][1]], [M[0][0], M[1][0], 0, 1], [M[0][1], M[1][1], 1, 0]]
        B8 = [[0] * 8 for _ in range(8)]
        for i in range(4):
            for j in range(4):
                B8[i][j] = B4[i][j]
            B8[i][4 + i] = B8[4 + i][i] = 1               # a dual partner for each parent: no hidden central direction
        A8, A4 = Algebra(B8), Algebra(B4)
        two = set()
        central, scalar4 = True, True
        for a, b, c, d in itertools.product((1, -1), repeat=4):
            U, V = norm(1, {1: a, 2: b}), norm(1, {4: c, 8: d})
            uv, vu = A8.mul(U, V), A8.mul(V, U)
            two.add(1 if uv == vu else -1 if uv == neg(vu) else 0)
            K = A4.mul(A4.mul(A4.mul(U, V), U), V)        # the commutator, inside the four parents alone
            central &= all(A4.mul(K, (0, ((g, 1),))) == A4.mul((0, ((g, 1),)), K) for g in (1, 2, 4, 8))
            scalar4 &= set(x for x, _ in K[1]) == {0}
        assert len(two) == 1                                # the same answer for all sixteen sign choices
        # the shortest pair of words with the same contacts, the same length and opposite value
        U, V = norm(1, {1: 1, 2: 1}), norm(1, {4: 1, 8: 1})
        first, layer = None, {(): ONE}
        for n in range(1, 9):
            layer = {w + (g,): A8.mul(x, (U, V)[g]) for w, x in layer.items() for g in (0, 1)}
            seen = {}
            for w, x in layer.items():
                seen.setdefault((sum(w), x), w)
            hit = [(w, seen[k[0], neg(k[1])]) for k, w in seen.items() if (k[0], neg(k[1])) in seen]
            if hit:
                w, v = min(hit)
                first = [n, ''.join('UV'[g] for g in w), ''.join('UV'[g] for g in v)]
                break
        det = (M[0][0] & M[1][1]) ^ (M[0][1] & M[1][0])
        rank = 0 if m == 0 else 2 if det else 1
        rows.append(dict(m=m, M=M, ones=bin(m).count('1'), rank=rank, two=two.pop(), first=first, central4=central, scalar4=scalar4))
    S = Spec('cross', 'Sixteen ways two contacts can meet')
    # position is linear in the four answers: each comparison has its own direction, 45 degrees from the next (the usual eightfold view of a
    # cube in four dimensions), and each one that is other lifts the case by one step
    TURN, A, H = {0: 0, 1: 45, 3: 90, 2: 135}, 50.0, 27.0                     # bit 0: xz, 1: xw, 3: yw, 2: yz. Neighbours share a parent
    axis = {k: [A * math.cos(math.radians(t)), H, A * math.sin(math.radians(t))] for k, t in TURN.items()}
    at = [add3(*[mul3((m >> k & 1) - .5, axis[k]) for k in range(4)]) for m in range(16)]
    near = min(math.dist(a, b) for a, b in itertools.combinations(at, 2))
    t = 6.0                                                                  # four parents as the corners of a tetrahedron: every pair is equally far apart
    assert near > 2 * (t * math.sqrt(3) + 2.3), near
    par = [mul3(t, v) for v in ((-1, 1, 1), (-1, -1, -1), (1, 1, -1), (1, -1, 1))]     # x, y of U on the left; z, w of V on the right
    for r in rows:
        c = at[r['m']]
        q = [add3(c, v) for v in par]
        for i, n in enumerate('xyzw'):
            S.ball('grey', 'a parent of U' if i < 2 else 'a parent of V', q[i], 2.3, [r['m'], n])
        S.rod('black', 'other: the two parents of one contact', q[0], q[1], .9, [r['m'], 'xy'])
        S.rod('black', 'other: the two parents of one contact', q[2], q[3], .9, [r['m'], 'zw'])
        for i in range(2):
            for j in range(2):
                if r['M'][i][j]:
                    S.rod('black', 'other: a parent of U and a parent of V', q[i], q[2 + j], .9, [r['m'], 'xy'[i] + 'zw'[j]])
        if r['rank'] == 1:
            S.half('white', 'both signs occur over one signed act', c, [-1, 0, 0], 3.1, r['m'])
            S.half('black', 'both signs occur over one signed act', c, [1, 0, 0], 3.1, r['m'])
    for a in range(16):
        for k in range(4):
            if not a >> k & 1:
                S.rod('hair', 'axis: this one comparison changes', at[a], at[a | 1 << k], .16, [a, a | 1 << k, k])
    S.frame(-72, 72, -72, 72, -68)
    return dict(S.d, rows=rows, at=[[round(x, 3) for x in p] for p in at], parents=[[round(x, 3) for x in p] for p in par], axis={str(k): [round(x, 3) for x in v] for k, v in axis.items()})


# ------------------------------------------------------------------------------------------------ 3. quarter turns
def turns():
    """every one-bit rule beta on two meanings x, y with swap sign -1: (s, u)(t, v) = (s + t + beta(u, v), u + v)"""
    rules = []
    for bxx, bxy, byy in itertools.product((0, 1), repeat=3):
        byx = bxy ^ 1
        beta = lambda u, v: (bxx & u[0] & v[0]) ^ (bxy & u[0] & v[1]) ^ (byx & u[1] & v[0]) ^ (byy & u[1] & v[1])
        mult = lambda a, b: (a[0] ^ b[0] ^ beta(a[1], b[1]), (a[1][0] ^ b[1][0], a[1][1] ^ b[1][1]))
        els = [(s, (a, b)) for s in (0, 1) for a in (0, 1) for b in (0, 1)]
        assert all(mult(mult(a, b), c) == mult(a, mult(b, c)) for a in els for b in els for c in els)       # it is a group
        sq = [-1 if mult((0, u), (0, u))[0] else 1 for u in ((1, 0), (0, 1), (1, 1))]
        name = {(0, (0, 0)): '+1', (1, (0, 0)): '-1', (0, (1, 0)): 'x', (1, (1, 0)): '-x', (0, (0, 1)): 'y', (1, (0, 1)): '-y', (0, (1, 1)): 'xy', (1, (1, 1)): '-xy'}
        table = {name[a]: {name[b]: name[mult(a, b)] for b in els if b in ((0, (1, 0)), (0, (0, 1)), (0, (1, 1)))} for a in els}
        n = sq.count(-1)
        rules.append(dict(beta=[bxx, bxy, byx, byy], squares=sq, quarter=n, name='quaternion' if n == 3 else 'dihedral', times=table))
        assert n in (1, 3)
    S = Spec('turns', 'The eight one-bit rules for a pair that is other')
    R0, D = 15.0, 25.0
    globes = []
    for i, K in enumerate(rules):
        c = [D * K['squares'][0], D * K['squares'][1], D * (1 - 2 * K['beta'][1])]            # three questions: what is x squared, y squared, and which order carries the sign
        pts = {'+1': add3(c, [0, R0, 0]), '-1': add3(c, [0, -R0, 0])}
        S.ball('white', 'the unit, +1', pts['+1'], 2.3, [i, '+1'])
        S.ball('black', 'the unit with the sign, -1', pts['-1'], 2.3, [i, '-1'])
        for a, (nm, sq) in enumerate(zip(('x', 'y', 'xy'), K['squares'])):
            t = math.radians((30, 90, 150)[a])                                 # three meanings, equal angles: none of them is special
            u = [math.sin(t), 0, math.cos(t)]
            pts[nm], pts['-' + nm] = add3(c, mul3(R0, u)), add3(c, mul3(-R0, u))
            S.ball('white', 'a meaning, sign +', pts[nm], 2.3, [i, nm])
            S.ball('black', 'the same meaning, sign -', pts['-' + nm], 2.3, [i, '-' + nm])
            if sq == -1:
                S.arc('black', 'its square is -1: a quarter turn, four steps to come home', c, [0, 1, 0], u, R0, .75, 0, 2 * math.pi, [i, nm])
            else:
                S.arc('white', 'its square is +1: a half turn, two steps and home', c, [0, 1, 0], u, R0, .75, 0, math.pi / 2, [i, nm])
                S.arc('white', 'its square is +1: a half turn, two steps and home', c, [0, 1, 0], u, R0, .75, math.pi, 1.5 * math.pi, [i, '-' + nm])
        globes.append({n: [round(x, 3) for x in p] for n, p in pts.items()})
    for a in itertools.product((-1, 1), repeat=3):
        for k in range(3):
            if a[k] == -1:
                b = list(a)
                b[k] = 1
                S.rod('hair', 'axis: this one answer changes', mul3(D, a), mul3(D, b), .16, [k])
    S.frame(-46, 46, -46, 46, -47)
    return dict(S.d, rules=rules, at=globes, D=D, radius=R0)


# ------------------------------------------------------------------------------------------------ 4. the strip of twin acts
def band():
    A = chart(4)
    out = []
    S = Spec('band', 'Three strips of twin acts: what the sign of a lift can change, and what it cannot')
    R, wd, th, gap = 27.0, 15.0, 1.8, 84.0

    def turns(gens):
        """two contacts in turn until every mark is home: how many contacts, and the sign of the word"""
        g, x, k = gens, ONE, 0
        while True:
            x, k = A.mul(x, g[k % 2]), k + 1
            if x in (ONE, neg(ONE)):
                return k, 1 if x == ONE else -1
    for b, (pair, shared) in enumerate((((1, 2), 1), ((1, 2), -1), ((2, 3), 0))):
        gens = contact(0, 1, 1, 1), contact(*pair, shared or 1, 1)             # the first two strips: both contacts touch mark 2, and 'shared' is the second one's coefficient there. The third: no shared mark
        el, inv, nxt = orbit(A, gens)
        acts = [action(A, x, y) for x, y in zip(el, inv)]
        words, x = [0], 0                                                      # u, then v, then u, ... each word one contact longer
        while True:
            x = nxt[x][(len(words) - 1) % 2]
            if x == 0:
                break
            words.append(x)
        signed = sorted(set(acts))
        n, lap = turns(gens)                                                     # after one lap of n contacts, every mark is home
        assert n == len(signed) == (6 if shared else 4) and len(words) == (2 * n if lap < 0 else n)
        assert all(acts[w] == acts[words[i % n]] for i, w in enumerate(words))
        flip = [[turns((contact(0, 1, p, p), contact(*pair, q * (shared or 1), q)))[1] for q in (1, -1)] for p in (1, -1)]      # the same lap for each choice of the signs of the two lifts
        tot = dict(A.mul(*gens)[1])
        for a, c in A.mul(gens[1], gens[0])[1]:
            tot[a] = tot.get(a, 0) + c
        anti = norm(2, tot)
        out.append(dict(pair=[[1, 2], [pair[0] + 1, pair[1] + 1]], n=n, flip=flip, shared=shared, lap=lap, literal=len(el), signed=len(signed), order=len(words) // 2, anti=1 if anti == ONE else -1 if anti == neg(ONE) else 0, marks=[[[a + 1, s] for a, s in acts[w][:3 if shared else 4]] for w in words]))
        half = 1 if lap == -1 else 0
        c = [(b - 1) * gap, 0, 0]
        S.add('band', 'grey', 'strip: every line across it joins two acts that differ only by a sign', [*c, R, wd, th, half], None, b)

        def edge(k, s=1):
            a, t = 2 * math.pi * k / n, math.pi * k / n * half
            r = R + s * math.sin(t) * wd / 2
            return [c[0] + r * math.sin(a), s * math.cos(t) * wd / 2, r * math.cos(a)]
        for k in range(n):
            S.rod('grey', 'bar: one signed act', edge(k), edge(k, -1), 1.5, [b, k])
        beads = [[round(x, 3) for x in edge(k)] for k in range(len(words))]
        for k, p in enumerate(beads):
            S.ball('white' if k == 0 else 'black' if k == n else 'grey', 'the unit, +1: the reference' if k == 0 else 'one lap later: the same signed act, sign -1' if k == n else 'literal act', p, 2.5, [b, k])
        S.coin('black' if half else 'white', 'coin: once round costs -1' if half else 'coin: once round costs nothing, +1', c, [0, 1, 0], 5.0, 1.3, b)
        out[-1]['at'] = beads
    S.frame(-122, 122, -40, 40, -17)
    assert [o['flip'] for o in out] == [[[-1, 1], [1, -1]], [[1, -1], [-1, 1]], [[-1, -1], [-1, -1]]]      # a sign of a lift changes the first two strips into each other, and never the third
    return dict(S.d, bands=out, R=R, width=wd, thick=th, centres=[[(b - 1) * gap, 0, 0] for b in range(3)])


# ------------------------------------------------------------------------------------------------ 5. the ring
def ring_reach(g, h):
    """every (parity of visits, sign) a legal list of hits can reach from readings h on a ring of g residents. A hit at i is legal when
    its reading is 1; it flips the readings of both neighbours. The sign is that of the word against the sorted word: moving actor i past
    the actors already there with an odd count costs a sign for each neighbour with a higher place."""
    nb = [(1 << ((i - 1) % g)) | (1 << ((i + 1) % g)) for i in range(g)]
    up = [nb[i] & ~((1 << (i + 1)) - 1) for i in range(g)]
    start = (0, 0)
    seen, todo = {start}, [start]
    while todo:
        y, s = todo.pop()
        for i in range(g):
            r = (h >> i & 1) ^ (bin(y & nb[i]).count('1') & 1)
            if r:
                t = (y ^ (1 << i), s ^ (bin(y & up[i]).count('1') & 1))
                if t not in seen:
                    seen.add(t)
                    todo.append(t)
    return seen


def ring_orders(g, h):
    """two legal orders with one hit each and opposite sign, by the construction of Hits.md; None if the start does not fit"""
    bits = [h >> i & 1 for i in range(g)]
    if g % 2 == 0 or not any(bits) or sum(bits) % 2:
        return None
    f = [0] * g
    for i in range(1, g):
        f[i] = f[i - 1] ^ bits[i]                          # f[i-1] + f[i] = h[i]; edge i,i+1 points forward when f[i] = 1
    before = {i: set() for i in range(g)}
    for i in range(g):
        a, b = (i, (i + 1) % g) if f[i] else ((i + 1) % g, i)
        before[b].add(a)
    order, done = [], set()
    while len(order) < g:
        i = next(k for k in range(g) if k not in done and before[k] <= done)
        order.append(i)
        done.add(i)
    return order, order[::-1]


def legal(g, h, order):
    for i in order:
        if not h >> i & 1:
            return False
        h ^= (1 << ((i - 1) % g)) | (1 << ((i + 1) % g))
    return h


def ring_check():
    """all 680 starts on rings of 3, 5, 7 and 9: the criterion of R35-31 against exhaustive search, and the two orders where they exist"""
    good = bad = 0
    for g in (3, 5, 7, 9):
        for h in range(1 << g):
            seen = ring_reach(g, h)
            both = any((y, 1 - s) in seen for y, s in seen)
            fit = h != 0 and bin(h).count('1') % 2 == 0
            bad += both != fit
            good += fit
            o = ring_orders(g, h)
            if fit:
                a, b = (legal(g, h, x) for x in o)
                flips = sum(1 for i in range(g) if (o[0].index(i) < o[0].index((i + 1) % g)) != (o[1].index(i) < o[1].index((i + 1) % g)))
                bad += a is False or a != b or flips % 2 == 0
            else:
                bad += o is not None
    even = sum(1 for g in (4, 6, 8) for h in range(1 << g) for seen in [ring_reach(g, h)] if any((y, 1 - s) in seen for y, s in seen))
    return dict(starts=680, fit=good, failures=bad, even_rings_with_opposite_orders=even)


def ring():
    S = Spec('ring', 'A ring of five residents and the thing they hit')
    R = 34.0
    sizes = {g: [[round(R * math.sin(2 * math.pi * i / g), 3), 0, round(R * math.cos(2 * math.pi * i / g), 3)] for i in range(g)] for g in range(3, 10)}
    g, h = 5, 0b10001                                                          # residents 1 and 5 may hit at the start: two of them, so the start fits
    for i in range(g):
        S.ball('grey', 'a resident', sizes[g][i], 2.9, i)
        S.rod('black', 'other: these two residents', sizes[g][i], sizes[g][(i + 1) % g], .95, i)
        if h >> i & 1:
            S.rod('black', 'other: this resident and the thing, so it may hit now', sizes[g][i], [0, 0, 0], .95, [i, 'thing'])
    S.ball('grey', 'the thing', [0, 0, 0], 2.9, 'thing')
    S.frame(-42, 42, -42, 42, -8)
    return dict(S.d, sizes=sizes, radius=R, start=h, check=ring_check())


# ------------------------------------------------------------------------------------------------ 6. every sign chart on four marks
DISJOINT = [((0, 1), (2, 3)), ((0, 2), (1, 3)), ((0, 3), (1, 2))]         # the three pairs of contacts that share no mark: one axis each
SIGNS = [(1, 1), (1, -1), (-1, -1), (-1, 1)]                              # the signs at the two ends of a contact. Each next pair differs in one sign


def option(c):
    """place c on an axis, -12 to 12, as the signs of its two contacts; None: this contact is not there. In the middle neither is there, on the next four places of each side
    one of them, further out both. A step to the next place changes one sign, or adds or removes one contact"""
    k = abs(c) - 1
    if c == 0:
        return None, None
    if k < 4:
        return (SIGNS[k], None) if c < 0 else (None, SIGNS[k])
    i, j = (0, k - 4) if k < 8 else (1, 11 - k)
    return (SIGNS[3 - i], SIGNS[j]) if c < 0 else (SIGNS[i], SIGNS[3 - j])


def chart_at(p):
    """{contact: (sign at its lower mark, sign at its higher mark)} for a place p = (x, y, z)"""
    return {e: s for c, pair in zip(p, DISJOINT) for e, s in zip(pair, option(c)) if s}


def reason(ch):
    """the rule of the source for a hidden sign. 2: two contacts share no mark. 1: no such two, but two contacts have the same sign at a mark that they share. 0: neither"""
    if any(a in ch and b in ch for a, b in DISJOINT):
        return 2
    return int(any(ch[e][e.index(v)] == ch[f][f.index(v)] for e, f in itertools.combinations(ch, 2) for v in set(e) & set(f)))


def by_formula(ch):
    """the two numbers of acts after the formulas of the source: signed acts, a product over the connected parts; literal acts, twice as many if there is a hidden sign"""
    col, seen, G = {}, set(), 1
    near = lambda v: [(f[1 - f.index(v)], -ch[f][0] * ch[f][1]) for f in ch if v in f]
    for s in range(4):
        if s in col:
            continue
        col[s], todo, part, twisted = 1, [s], [s], False
        while todo:
            v = todo.pop()
            for w, t in near(v):
                if w not in col:
                    col[w] = col[v] * t
                    todo.append(w)
                    part.append(w)
                twisted |= col[w] != col[v] * t
        G *= math.factorial(len(part)) * 2 ** (twisted * (len(part) - 1))
    return G * (2 if reason(ch) else 1), G


def without_hidden_sign(n):
    """how many sign charts on n marks fit the rule for no hidden sign, by search: every two contacts share a mark and have opposite signs there"""
    V = [(e, s) for e in itertools.combinations(range(n), 2) for s in SIGNS]
    fits = lambda a, b: len(set(a[0]) & set(b[0])) == 1 and all(a[1][a[0].index(v)] != b[1][b[0].index(v)] for v in set(a[0]) & set(b[0]))
    grow = lambda left: 1 + sum(grow([w for w in left[i + 1:] if fits(left[i], w)]) for i in range(len(left)))
    return grow(V)


KINDS = {(): 'no contact', (1, 1): 'one contact', (1, 1, 2): 'two that share a mark', (1, 1, 1, 1): 'two that share none', (2, 2, 2): 'three in a triangle', (1, 1, 1, 3): 'three at one mark',
         (1, 1, 2, 2): 'three in a chain', (2, 2, 2, 2): 'four in a ring', (1, 2, 2, 3): 'a triangle and one more', (2, 2, 3, 3): 'five', (3, 3, 3, 3): 'all six'}


def charts():
    R, A = range(-12, 13), chart(4)
    place = list(itertools.product(R, repeat=3))
    at = {p: chart_at(p) for p in place}
    key = lambda ch: tuple(sorted(ch.items()))
    of = {key(ch): p for p, ch in at.items()}
    assert len(of) == len(place) == 5 ** 6                                     # each chart has one place
    for c in range(-12, 12):                                                  # one step along an axis is one change
        a, b = option(c), option(c + 1)
        assert sum((x is None) != (y is None) or (x is not None and y is not None and sum(u != v for u, v in zip(x, y))) for x, y in zip(a, b)) == 1
    # charts that differ only by the names of the marks and by the signs of whole marks have the same groups: 384 changes of names and signs
    size, classes = {}, 0
    moves = [(p, s) for p in itertools.permutations(range(4)) for s in itertools.product((1, -1), repeat=4)]
    for p in place:
        if p in size:
            continue
        ch = at[p]
        gens = [contact(*e, *s) for e, s in ch.items()]
        el, inv, _ = orbit(A, gens) if gens else ([ONE], [ONE], None)
        L, G = len(el), len({action(A, x, xi) for x, xi in zip(el, inv)})
        classes += 1
        for q, s in moves:
            new = {}
            for (i, j), (u, v) in ch.items():
                a, b = (q[i], u * s[i]), (q[j], v * s[j])
                a, b = sorted((a, b))
                new[a[0], b[0]] = (a[1], b[1])
            size[of[key(new)]] = (L, G)
    why = {p: reason(at[p]) for p in place}
    assert all(size[p] == by_formula(at[p]) and (size[p][0] == 2 * size[p][1]) == (why[p] > 0) and size[p][0] in (size[p][1], 2 * size[p][1]) for p in place)
    sizes = sorted(set(size.values()))
    hidden = [p for p in place if why[p]]
    # the sieve: three times the pairs that share no mark, then equal signs at a shared mark
    left, steps = place, [len(place)]
    for k in range(3):
        left = [p for p in left if abs(p[k]) < 5]
        steps.append(len(left))
    clear = [p for p in left if not why[p]]
    steps.append(len(clear))
    assert len(clear) + len(hidden) == len(place) and all(why[p] == 2 for p in place if max(map(abs, p)) > 4)
    kinds = {}
    for p in place:
        ch = at[p]
        deg = tuple(sorted(d for d in (sum(v in e for e in ch) for v in range(4)) if d))
        k = kinds.setdefault(deg, dict(name=KINDS[deg], contacts=len(ch), graphs=set(), charts=0, clear=0, sizes=set()))
        k['graphs'].add(tuple(sorted(ch)))
        k['charts'] += 1
        k['clear'] += not why[p]
        k['sizes'].add(size[p])
    kinds = [dict(k, graphs=len(k['graphs']), sizes=sorted(k['sizes'])) for _, k in sorted(kinds.items(), key=lambda q: (q[1]['contacts'], q[0]))]
    C = math.comb
    marks = [[n, 5 ** C(n, 2), without_hidden_sign(n)] for n in range(2, 8)]
    assert all(m == 1 + 4 * C(n, 2) + 32 * C(n, 3) for n, _, m in marks) and marks[2][1:] == [steps[0], steps[-1]]
    # the drawing: the charts that hide no sign, between the four marks. A chart stands in the direction of its contacts, for the middle of the edge from mark 1 to mark 2 is where the axis
    # of contact 12 leaves the cube, and so on
    S = Spec('charts', 'The 153 sign charts on four marks that hide no sign')
    D, W, H = 8.0, 6.2, 44.0
    mark = [[-H, -H, -H], [-H, H, H], [H, -H, H], [H, H, -H]]
    for k, pair in enumerate(DISJOINT):
        for sgn, (i, j) in zip((-1, 1), pair):
            assert mul3(.5, add3(mark[i], mark[j])) == [sgn * H if m == k else 0 for m in range(3)]
    for p in clear:
        S.add('slab', 'white', 'a sign chart that hides no sign', [*mul3(D, p), W, W, W], .6, list(p))
    for i in range(4):
        S.ball('grey', 'a mark', mark[i], 3.2, i + 1)
    for i, j in itertools.combinations(range(4), 2):
        S.rod('hair', 'the place of a contact between two marks', mark[i], mark[j], .45, '%d%d' % (i + 1, j + 1))
    for k, pair in enumerate(DISJOINT):
        e = [0, 0, 0]
        e[k] = H
        S.rod('hair', 'axis: the two contacts that share no mark', mul3(-1, e), e, .45, ['%d%d' % (a + 1, b + 1) for a, b in pair])
    S.frame(-56, 56, -56, 56, -54)
    letter = {s: 'abcdefg'[i] for i, s in enumerate(sizes)}
    return dict(S.d, reach=12, near=4, pitch=D, block=W, half=H, signs=SIGNS, axes=[[[i + 1 for i in e] for e in pair] for pair in DISJOINT], marks=mark, cells=''.join(letter[size[p]] for p in place), sizes=[[*s, sum(v == s for v in size.values())] for s in sizes],
                hidden=len(hidden), classes=classes, totals=[sum(v[0] for v in size.values()), sum(v[1] for v in size.values())], steps=steps, kinds=kinds, any=marks)


# ------------------------------------------------------------------------------------------------ 7. the lap that the handoff names
TABLE8 = (22, 41, 73, 134, 97, 146, 148, 104)                             # who is other to whom among the residents 1, 2, 4, 8, 16, 32, 64 and 128: one bit each. The premises of record R23-12 name this table
STAR = (3, 35, 4, 68)                                                     # four parents, every two other: record R25-06
ROUND, ACTS = (7, 39, 103, 71), (32, 64, 32, 64)
HELD = [[(3, 35), (4, 68), 37], [(3, 35), (39, 103), 38], [(7, 39), (39, 103), 39], [(3, 35), (36, 100), 40], [(67, 99), (36, 100), 41]]      # the parents that hold the acts 32 and 64, and the line of the source
HELD_AT = 'e0c7d2751f906a07ff362965fd1d04007704363f:new/relational-origin/REPORT-62.md'
HELD_SAYS = ['Unique positive-closure star', 'Independent mixed, using the actual next endpoints if committed', 'Shared grade, four-independent test inapplicable', 'True silence, requires going beyond positive closure',
             'Competing star after changing the supplied witness']


def other8(x, y):
    """the comparison of two meanings by the real table: 1 for other, 0 for silent"""
    return sum(bin(TABLE8[i] & y).count('1') for i in range(8) if x >> i & 1) % 2


def operators():
    """the fifteen meanings that the four parents add up to, as products of Pauli matrices on two qubits: {meaning: (name, 4 x 4 matrix)}. Gaussian integers as Python complex numbers"""
    one, X, Y, Z = [[1, 0], [0, 1]], [[0, 1], [1, 0]], [[0, -1j], [1j, 0]], [[1, 0], [0, -1]]
    P = dict(I=one, X=X, Y=Y, Z=Z)
    full = {a + b: [[u * v for u in r for v in q] for r in P[a] for q in P[b]] for a in P for b in P}
    name = dict(zip(STAR, ('XI', 'YI', 'ZX', 'ZY')))                       # as in Terms.obl of the source: REPORT-62.md:49
    for r in (2, 3, 4):
        for c in itertools.combinations(STAR, r):
            M, g = full['II'], 0
            for x in c:
                M, g = mat(M, full[name[x]]), g ^ x
            name[g] = next(n for n, N in full.items() if any(M == scale(f, N) for f in (1, -1, 1j, -1j)))
    return {g: (n, full[n]) for g, n in name.items()}, full['II']


mat = lambda A, B: [[sum(a * b for a, b in zip(r, c)) for c in zip(*B)] for r in A]
scale = lambda s, A: [[s * a for a in r] for r in A]
plus = lambda A, B: [[a + b for a, b in zip(r, q)] for r, q in zip(A, B)]


def lap():
    op, one = operators()
    M = {g: m for g, (_, m) in op.items()}
    assert len(M) == 15 and len({n for n, _ in op.values()}) == 15 and all(mat(m, m) == one for m in M.values())
    assert all((mat(M[x], M[y]) == scale(-1, mat(M[y], M[x]))) == (other8(x, y) == 1) for x in M for y in M if x != y)         # other is: the two operators anticommute
    hit = lambda a, x: x ^ a if other8(a, x) else x                         # what the act of a resident does to a meaning
    way = [ROUND[0]]
    for a in ACTS:
        way.append(hit(a, way[-1]))
    assert way == [*ROUND, ROUND[0]] and functools.reduce(lambda a, b: a ^ b, ROUND) == 0
    assert [other8(ROUND[i], ROUND[(i + 1) % 4]) for i in range(4)] == [1] * 4 and not other8(7, 103) and not other8(39, 71) and not other8(32, 64) and all(other8(a, x) for a in (32, 64) for x in ROUND)
    held = []
    for (p, q, line), says in zip(HELD, HELD_SAYS):
        assert p[0] ^ p[1] == 32 and q[0] ^ q[1] == 64
        swap, left = set(), set()
        for s in itertools.product((1, -1), repeat=4):                     # every choice of the four signs
            U, V = plus(scale(s[0], M[p[0]]), scale(s[1], M[p[1]])), plus(scale(s[2], M[q[0]]), scale(s[3], M[q[1]]))         # times the root of 2
            UV, VU = mat(U, V), mat(V, U)
            swap.add(1 if UV == VU else -1 if UV == scale(-1, VU) else 0)
            W = mat(VU, VU)                                                # times 4: the acts 32, 64, 32, 64, the last one on the left
            assert mat(mat(V, scale(-1, U)), VU) == scale(-1, W)           # both parents of 32 turned at its second act: the lap turns its sign, and the mirror is the same
            left.add(next((g, 1 if f == 1 else -1 if f == -1 else 0) for g, N in [(0, one), *M.items()] for f in (1, -1, 1j, -1j) if W == scale(4 * f, N)))
            for a, L in ((32, U), (64, V)):                                # on the meanings each act is the same mirror, whoever holds it
                assert all(mat(mat(L, M[x]), L) in (scale(2, M[hit(a, x)]), scale(-2, M[hit(a, x)])) for x in M)
        g = {x for x, _ in left}
        assert len(swap) == 1 and len(g) == 1 and (g != {0} or len(left) == 1)
        cross = [other8(a, b) for a in p for b in q]
        held.append(dict(u=list(p), v=list(q), cross=cross, m=cross[0] | cross[1] << 1 | cross[2] << 2 | cross[3] << 3, swap=swap.pop(), word=min(g), sign=min(s for _, s in left) if g == {0} else 0, says=says, line=line))
    assert [(h['word'], h['sign']) for h in held] == [(0, -1), (32, 0), (96, 0), (0, 1), (0, -1)]
    # kept as words: the residents themselves. They commute, so one lap is the product of their two squares
    assert mat(M[32], M[64]) == mat(M[64], M[32])
    # the drawing. On the left the free chart of four marks, on the right the fifteen sums of the four parents: a corner for one parent, the middle of an edge for two, of a face for three, of the whole for four
    S = Spec('lap', 'The lap 7, 39, 103, 71 among the sums of four parents, beside the free chart')
    H, R0, c, left0, r0 = 34.0, 2.9, [40, 0, 0], [-62, 0, 0], 21.0
    corner = {3: (-1, 1, -1), 35: (1, 1, 1), 4: (-1, -1, 1), 68: (1, -1, -1)}
    at, made = {}, {}
    for r in (1, 2, 3, 4):
        for t in itertools.combinations(STAR, r):
            g = functools.reduce(lambda a, b: a ^ b, t)
            at[g], made[g] = add3(c, *[mul3(H / r, corner[x]) for x in t]), list(t)
    near = lambda a, b: math.dist(a, b) < 1e-9
    mirror = {32: (1, 0, 1), 64: (1, 0, -1)}                                # the normal of each mirror, not of length 1
    flip = lambda p, n: add3(p, mul3(-dot3(add3(p, mul3(-1, c)), n), n))    # n has the square 2
    assert all(near(flip(at[x], mirror[a]), at[hit(a, x)]) for a in (32, 64) for x in at)                                    # the act is the mirror, for all fifteen
    straight = [t for t in itertools.combinations(at, 3) if near(cross3(add3(at[t[1]], mul3(-1, at[t[0]])), add3(at[t[2]], mul3(-1, at[t[0]]))), [0, 0, 0])]
    zero = [t for t in itertools.combinations(at, 3) if t[0] ^ t[1] ^ t[2] == 0]
    assert len(zero) == 35 and len(straight) == 25 and set(straight) <= set(zero)          # three beads on a straight line always add up to zero
    free = [add3(left0, mul3(r0, v)) for v in corner.values()]
    for i in range(4):
        S.ball('grey', 'a mark of the free chart', free[i], R0, i + 1)
    for i, j in itertools.combinations(range(4), 2):
        S.rod('black', 'other: two marks of the free chart', free[i], free[j], .95, [i + 1, j + 1])
    what = lambda g: 'a mark of the lap' if g in ROUND else 'a resident that acts' if g in (32, 64) else 'a parent' if g in STAR else 'another sum of the parents'
    for g in [*ROUND, 32, 64, *STAR, *(x for x in at if x not in (*ROUND, 32, 64, *STAR))]:
        S.ball('grey', what(g), at[g], R0, g)
    for a, b in ((7, 103), (39, 71), (32, 64)):
        S.rod('hair', 'axis: two meanings that are silent, and their sum 96 between them', at[a], at[b], .3, [a, b])
    for i in range(4):
        a = -math.pi / 2 + i * math.pi / 2
        S.arc('grey', 'one act of the lap', c, [0, 0, 1], [1, 0, 0], H, .6, a, a + math.pi / 2, [ROUND[i], ACTS[i], ROUND[(i + 1) % 4]])
    for p, res in ((HELD[0][0], 32), (HELD[0][1], 64)):
        for x in p:
            S.rod('grey', 'this parent helps to hold the act', at[x], at[res], .8, [x, res])
    for a in HELD[0][0]:
        for b in HELD[0][1]:
            S.rod('black', 'other: a parent of one act and a parent of the other', at[a], at[b], .95, [a, b])
    S.coin('black', 'once round the lap: -1', c, [0, 1, 0], 8.0, 1.2, -1)
    S.frame(-90, -34, -30, 30, -47)
    S.frame(-6, 86, -46, 46, -47)
    return dict(S.d, table=TABLE8, parents=STAR, round=ROUND, acts=ACTS, held=held, held_at=HELD_AT, centre=c, half=H, left=[left0, r0], mirror={str(k): v for k, v in mirror.items()}, lines=[len(straight), len(zero)],
                points=[dict(v=g, at=[round(x, 3) for x in at[g]], sum=made[g], op=op[g][0], other=[y for y in at if other8(g, y)]) for g in at])


# ------------------------------------------------------------------------------------------------ 8. contacts that share no mark
def apart():
    """k contacts, no two with a common mark: each signed act is a set of contacts, so the signed acts are the corners of a cube. Every square of it costs -1"""
    def times(A, B):                                                       # the algebra of eight marks that square to one and anticommute: {set of marks as bits: whole number}
        out = {}
        for a, x in A.items():
            for b, y in B.items():
                s = sum(bin(a >> i + 1).count('1') for i in range(8) if b >> i & 1) % 2
                out[a ^ b] = out.get(a ^ b, 0) + (-x * y if s else x * y)
        return {m: v for m, v in out.items() if v}
    turn = lambda A: {m: -v for m, v in A.items()}
    K = 4
    for signs in itertools.product((1, -1), repeat=K):                     # contact i exchanges the marks 2i and 2i + 1, times the root of 2
        U = [{1 << 2 * i: 1, 2 << 2 * i: s} for i, s in enumerate(signs)]
        assert all(times(u, u) == {0: 2} for u in U) and all(times(u, v) == turn(times(v, u)) for u, v in itertools.combinations(U, 2))
    word = {0: {0: 1}}
    for s in range(1, 1 << K):                                             # the contacts of a set in rising order
        i = s.bit_length() - 1
        word[s] = times(word[s ^ 1 << i], U[i])
    sign = lambda s, i: -1 if bin(s >> i + 1).count('1') % 2 else 1        # the sign of: first the set s, then contact i, against the rising order
    for s in range(1 << K):
        for i in range(K):
            got = times(word[s], U[i])
            w = word[s ^ 1 << i]
            k = 2 if s >> i & 1 else 1
            assert got == {m: sign(s, i) * k * v for m, v in w.items()}
    for x in range(1 << K):                                                # the law of the source: u^x u^y = (-1)^(sum over i > j of x_i y_j) u^(x + y)
        for y in range(1 << K):
            e = sum((x >> i & 1) * (y >> j & 1) for i in range(K) for j in range(i)) % 2
            a, b = times(word[x], word[y]), word[x ^ y]
            r = {v // b[m] for m, v in a.items()}
            assert set(a) == set(b) and len(r) == 1 and (min(r) < 0) == (e == 1)
    # how many bars must cross. A bar holds the two literal acts of a signed act. Turn bars so that as few steps as possible lead from the outer bead to an inner one
    least, turned = [], []
    for k in range(1, K + 1):
        even, odd = [[s for s in range(1 << k) if bin(s).count('1') % 2 == p] for p in (0, 1)]
        best = None
        for c in itertools.product((1, -1), repeat=len(even) - 1):         # the even corners are free, each odd corner then takes the better side
            x = dict(zip(even, (1,) + c))
            pull = {t: sum(x[t ^ 1 << i] * sign(t & t ^ 1 << i, i) for i in range(k)) for t in odd}
            v = sum(map(abs, pull.values()))
            if best is None or v > best[0]:
                best = (v, sorted([s for s in even if x[s] < 0] + [t for t in odd if pull[t] < 0]))
        least.append((k * 2 ** (k - 1) - best[0]) // 2)
        turned.append(best[1])
    bound = []                                                             # the same numbers from the squares alone: the pulls have the parity of k, and their squares add up to k 2^(k-1)
    for k in range(1, 7):
        n, tot = 2 ** (k - 1), k * 2 ** (k - 1)
        reach = {0: 0}
        for _ in range(n):
            new = {}
            for q, v in reach.items():
                for p in range(k % 2, k + 1, 2):
                    if q + p * p <= tot and new.get(q + p * p, -1) < v + p:
                        new[q + p * p] = v + p
            reach = new
        bound.append((tot - reach[tot]) // 2)
    assert least == bound[:4] == [0, 1, 3, 8] and bound == [0, 1, 3, 8, 24, 60]
    # the drawing: three contacts are the three directions of space, the fourth leads from the outer cube to the inner one
    S = Spec('apart', 'Four contacts that share no mark: every square of the cube carries -1')
    R1, IN = 44.0, .44
    place = lambda s, k: [round((R1 if not (k > 3 and s >> 3 & 1) else R1 * IN) * ((1 if s >> i & 1 else -1) if i < k else 0), 3) for i in (0, 1, 2)]
    at = [[place(s, k) for s in range(1 << k)] for k in range(1, K + 1)]
    squares = []
    for k in range(1, K + 1):
        l = []
        for i, j in itertools.combinations(range(k), 2):
            for s in range(1 << k):
                if not s >> i & 1 and not s >> j & 1:
                    ring = [s, s | 1 << i, s | 1 << i | 1 << j, s | 1 << j]
                    p = [at[k - 1][t] for t in ring]
                    c = mul3(.25, add3(*p))
                    n = cross3(add3(p[1], mul3(-1, p[0])), add3(p[3], mul3(-1, p[0])))
                    cost = sign(s, i) * sign(s | 1 << i, j) * sign(s | 1 << j, i) * sign(s, j)
                    assert cost == -1
                    l.append(dict(ring=ring, pair=[i + 1, j + 1], c=[round(v, 3) for v in c], n=[round(v, 4) for v in unit3(n)], sign=cost))
        squares.append(l)
    for s in range(16):
        S.ball('grey', 'a signed act: the set of contacts that were done', at[3][s], 2.9, [i + 1 for i in range(4) if s >> i & 1])
    for s in range(16):
        for i in range(4):
            if not s >> i & 1:
                S.rod('grey', 'one more contact', at[3][s], at[3][s | 1 << i], .8, i + 1)
    for q in squares[3]:
        S.coin('black', 'once round this square: -1', q['c'], q['n'], 6.0 if not any(t & 8 for t in q['ring']) else 3.0 if all(t & 8 for t in q['ring']) else 3.8, 1.2, -1)
    S.frame(-56, 56, -56, 56, -58)
    return dict(S.d, k=K, at=at, squares=squares, least=least, turned=turned, bound=bound, radius=[R1, IN], dim=[2 ** (k // 2) for k in range(1, 7)], size=[[2 ** (k + 1), 2 ** k] for k in range(1, 7)])


def main():
    o = dict(cover=cover(), cross=cross(), turns=turns(), band=band(), ring=ring(), charts=charts(), lap=lap(), apart=apart())
    notes = jload(os.path.join(HERE, 'algebra_notes.json'))['exhibits']
    recs = {r['id'] for _, f in readers() for r in jsonl(f)}
    lost = sorted({c for n in notes.values() for c in n['cites'] if c not in recs})
    assert not lost, 'records not found: %s' % lost
    write_js('algebra.js', 'algebra', dict(exhibits=o, materials=MAT, notes=notes), 'The algebra exhibits: exact results, one geometry specification per object, and the texts.')
    c = o['cover']
    print('cover: all six contacts %d literal / %d signed / %d places; chain 12, 23, 34: %d / %d / %d, %d edges, %d faces, every face -1, least crossings 7; fewest contacts to each literal act %s' % (*c['size'], *c['chain'], len(c['edges']), len(c['faces']), c['fewest']))
    print('cross: two-call answer %s; first hidden sign %s; central inside the four parents for M = %s, not a scalar for M = %s' % (
        ' '.join({1: '+', -1: '-', 0: '.'}[r['two']] for r in o['cross']['rows']), {r['m']: r['first'][0] for r in o['cross']['rows'] if r['first']}, [r['m'] for r in o['cross']['rows'] if r['central4']], [r['m'] for r in o['cross']['rows'] if r['central4'] and not r['scalar4']]))
    print('turns: %d rules; %d dihedral, %d quaternion' % (len(o['turns']['rules']), sum(r['name'] == 'dihedral' for r in o['turns']['rules']), sum(r['name'] == 'quaternion' for r in o['turns']['rules'])))
    print('band: %s' % [(b['shared'], 'one lap %+d' % b['lap'], '%d literal over %d signed' % (b['literal'], b['signed']), 'uv+vu = %+d' % b['anti']) for b in o['band']['bands']])
    print('ring: %s' % o['ring']['check'])
    c = o['charts']
    print('charts: %d in all, %d hide a sign, %d do not; steps %s; totals %s; %d classes; any number of marks %s' % (len(c['cells']), c['hidden'], c['steps'][-1], c['steps'], c['totals'], c['classes'], c['any']))
    print('apart: fewest crossings %s, from the squares %s' % (o['apart']['least'], o['apart']['bound']))
    print('lap: %s' % [(h['u'], h['v'], h['sign'] or 'word %d' % h['word']) for h in o['lap']['held']])
    for k, x in o.items():
        print('  %-5s %4d parts, %s' % (k, sum(len(g['data']) for g in x['groups']), sorted({g['mat'] for g in x['groups']})))


if __name__ == '__main__':
    main()
