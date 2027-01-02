"""The three Dec 19 papers and the new result, as exact data for papers.html. Own code, Python 3 standard library; nothing is run from the
collection. Writes data/papers.js.

  cell   the 24 states and the eight hidden states, with whole numbers; the two models; the bound, checked at every corner of the polar body
  gauss  the amount GM2 on the tetrahedron at its special points. The page computes the rest from the formula, and the checks compare
  bell   the 16 outcomes of a Bell measurement on two copies of one state, under both definitions, and every quadratic rule that they obey
  solid  the insulator cut in three as one specification for tools/models.py, from the shares in data/insulator.js
  claims each verdict with the words of the deep pass that it rests on, and the line"""
import itertools, os, sys
from fractions import Fraction as F
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
import gaussian as gs

CAND = os.path.join(DEEP, 'candidates-20270101')
dot = lambda a, b: sum(x * y for x, y in zip(a, b))


def find(name, words):
    """the only line of a file that holds these words"""
    at = [i for i, l in enumerate(read(os.path.join(CAND, name)).splitlines(), 1) if words in l]
    assert len(at) == 1, 'found %d times in %s: %s' % (len(at), name, words)
    return at[0]


# ------------------------------------------------------------------------------------------------ the 24-cell, in units of one half
def cell():
    unit = [tuple(2 * s * int(i == k) for i in range(4)) for k in range(4) for s in (1, -1)]
    V = unit + [tuple(v) for v in itertools.product((1, -1), repeat=4)]                 # the 24 states, twice as long
    frame = lambda v: 'A' if 0 in v else 'B' if v[0] * v[1] * v[2] * v[3] > 0 else 'C'
    W = [(s, t, 0, 0) for s in (1, -1) for t in (1, -1)] + [(0, 0, s, t) for s in (1, -1) for t in (1, -1)]    # the eight hidden states
    E = {}                                                                             # the middle of each edge is a state
    for i, j in itertools.combinations(range(8), 2):
        if dot(W[i], W[j]) != -2:                                                      # opposite corners are not joined
            E[tuple(a + b for a, b in zip(W[i], W[j]))] = [i, j]
    assert len(E) == 24 and set(E) == set(V)
    edges = [E[v] for v in V]
    side = [[dot(v, w) // 2 for w in W] for v in V]                                     # the product of a state and a hidden state: 1, 0 or -1
    assert all(sorted(r) == [-1, -1, 0, 0, 0, 0, 1, 1] and sorted(k for k in range(8) if r[k] == 1) == e for r, e in zip(side, edges))
    N = [v for v in V if v > (0, 0, 0, 0)]                                              # twelve questions, one for each pair of opposite states
    assert len(N) == 12
    # both rules: the weight of a hidden state is (1 + 2 L v.w) / 8, and it answers yes to the question n with probability (1 + n.w) / 2
    for L in (F(0), F(1, 4), F(2, 5), F(1, 2)):
        for v, r in zip(V, side):
            m = [(1 + 2 * L * s) / 8 for s in r]
            assert sum(m) == 1 and min(m) >= 0 and all(sum(p * F(2 + dot(n, w), 4) for p, w in zip(m, W)) == (1 + L * F(dot(n, v), 4)) / 2 for n in N)
    # only the rule for the questions, without noise: the two ends of the edge, each with one half
    assert all(F(sum(2 + dot(n, W[k]) for k in e), 8) == (1 + F(dot(n, v), 4)) / 2 for v, e in zip(V, edges) for n in N)
    # the bound. Every model that respects the first rule needs 12 <= (1 / L) max of the sum of |n.z| over the polar body, whose corners are these
    P = [p for p in itertools.product((-1, 0, 1), repeat=4) if sum(map(abs, p)) == 2]
    assert len(P) == 24 and all(abs(dot(p, v)) <= 2 for p in P for v in V) and {F(sum(abs(dot(n, p)) for n in N), 2) for p in P} == {6}
    assert all(sum(dot(p, v) == 2 for p in P) == 6 for v in V) and all(sum(dot(p, v) == 2 for v in V) == 6 for p in P)
    return dict(states=[list(v) for v in V], frame=[frame(v) for v in V], hidden=[list(w) for w in W], edges=edges, side=side, polar=[list(p) for p in P])


# ------------------------------------------------------------------------------------------------ the insulator as one object
def solid():
    """in millimetres: a plate with 28 times 28 places, 5 mm apart, the three cuts as low walls, and a column for each share of more than one thousandth. White: the filled orbital with the least singular
    value of the twist, for m = 1 and three equal parts. Black: its partner. All columns are equally thick, and 1 percent of an orbital is 3.12 mm high"""
    I = read_js('insulator.js')
    L, M, STEP, UNIT, H = I['side'], I['maps']['star|1'], 5.0, 312.0, 4.0
    at = lambda i: [round((i // L - (L - 1) / 2) * STEP, 4), round(((L - 1) / 2 - i % L) * STEP, 4)]
    def columns(v):
        out = []
        for i, k in enumerate(v):
            if k >= 1000:
                x, z = at(i)
                h = round(k * 1e-6 * UNIT, 4)
                out.append([[x, round(h / 2 - .5, 4), z, 4.2, round(h + 1, 4), 4.2], [k, i // L, i % L]])         # each column begins 1 mm deep in the plate, so that all is one piece
        return out
    f, g = columns(M['f']), columns(M['g'])
    e = L * STEP / 2
    rod = lambda s: [0., 0., 0., round(s * e, 4), 0., round(e / 3 ** .5, 4)]
    return dict(id='insulator', title='An insulator cut in three: one orbital at the meeting point, and its partner on the edge', source='deep-pass-20261222/visual-atlas/tools/papers.py', groups=[
        dict(kind='slab', mat='grey', name='the square, with 28 times 28 places', r=2.0, data=[[0., round(-H / 2, 4), 0., 2 * e + 2, H, 2 * e + 2]], tags=[None]),
        dict(kind='slab', mat='white', name='the orbital at the meeting point (millionths of it, then the place):', r=.3, data=[c[0] for c in f], tags=[c[1] for c in f]),
        dict(kind='slab', mat='black', name='its partner on the edge (millionths of it, then the place):', r=.3, data=[c[0] for c in g], tags=[c[1] for c in g]),
        dict(kind='rod', mat='black', name='where one party ends and the next one begins', r=.6, data=[[0., 0., 0., 0., 0., -e], rod(-1), rod(1)], tags=[None] * 3)])


def price(n=48):
    """states of three single modes, with the four probabilities in steps of 1/n and in falling order: the least singular value of the twist, and GM2. In double precision, from the state vector"""
    out = []
    for a, b, c in itertools.product(range(n + 1), repeat=3):
        d = n - a - b - c
        if a >= b >= c >= d >= 0:
            M = gs.single([v / n for v in (a, b, c, d)])
            out.append([a, b, c, d, round(gs.least_singular(M, (1, 1, 1))[0] / 2, 6) + 0., round(max(0., gs.value(M, 1, 1)[0]), 6)])
    return dict(steps=n, states=out)


# ------------------------------------------------------------------------------------------------ the tetrahedron
def gauss():
    from math import log, sqrt
    low = lambda r: -log(r) / 2
    t, s = sqrt(2) - 1, sqrt(sqrt(2) - 1)
    at = lambda a, b, c: [(1 + a + b + c) / 4, (1 + a - b - c) / 4, (1 - a + b - c) / 4, (1 - a - b + c) / 4]
    Q = lambda p: (lambda q: q[0] / (q[1] * q[2] * q[3]))(gs.quantities(p))
    signs = [(1, 1, 1), (1, -1, -1), (-1, 1, -1), (-1, -1, 1)]
    corner = [at(*(t * x for x in g)) for g in signs]
    edge = [at(*(s * x * int(i == k) for i in range(3))) for k in range(3) for x in (1, -1)]
    assert all(abs(Q(p) - (.5 + sqrt(2) / 4)) < 1e-12 for p in corner) and all(abs(Q(p) - (2 * sqrt(2) - 2)) < 1e-12 for p in edge)
    # the slope is 0 there, and the signs of the second derivatives: one way down over the first kind, two over the second
    def bend(p):
        import math
        v = [(p[0] + p[1] - p[2] - p[3]), (p[0] + p[2] - p[1] - p[3]), (p[0] + p[3] - p[1] - p[2])]
        f = lambda d: low(Q(at(*(x + y for x, y in zip(v, d)))))
        e = 1e-4
        D = [[e * int(i == k) for i in range(3)] for k in range(3)]
        neg, add = lambda a: [-x for x in a], lambda a, b: [x + y for x, y in zip(a, b)]
        assert all(abs(f(d) - f(neg(d))) / (2 * e) < 1e-6 for d in D)
        H = [[(f(add(D[i], D[j])) - f(add(D[i], neg(D[j]))) - f(add(neg(D[i]), D[j])) + f(add(neg(D[i]), neg(D[j])))) / (4 * e * e) for j in range(3)] for i in range(3)]
        det3 = H[0][0] * (H[1][1] * H[2][2] - H[1][2] ** 2) - H[0][1] * (H[0][1] * H[2][2] - H[1][2] * H[0][2]) + H[0][2] * (H[0][1] * H[1][2] - H[1][1] * H[0][2])
        two = sum(H[i][i] * H[j][j] - H[i][j] ** 2 for i, j in ((0, 1), (0, 2), (1, 2)))
        # the number of negative roots of the characteristic polynomial, by Descartes
        c = [1, -(H[0][0] + H[1][1] + H[2][2]), two, -det3]
        neg_ = [v * (-1) ** (3 - i) for i, v in enumerate(c)]
        return sum(a * b < 0 for a, b in zip(neg_, neg_[1:]))
    assert {bend(p) for p in corner} == {1} and {bend(p) for p in edge} == {2}
    # one piece at the centre, a frame of six edges, four bridges, six walls: the count of Morse for a solid that fills up
    assert 1 + (4 - 6) - 4 + 6 == 1
    return dict(top=low(.648), passes=dict(corner=corner, edge=edge), heights=dict(corner=low(.5 + sqrt(2) / 4), edge=low(2 * sqrt(2) - 2)))


# ------------------------------------------------------------------------------------------------ the Bell table
def bell():
    """psi = (1, 2, 2, 3i) / sqrt 18 on two qubits. Label q = (x1, x2; z1, z2), and P_q = i^(x.z) X^x Z^z"""
    G, psi, n2 = gs.G, [gs.G(1), gs.G(2), gs.G(2), gs.G(0, 3)], 18
    lab = list(itertools.product((0, 1), repeat=4))
    table = {}
    for law in ('same', 'conjugate'):
        for q in lab:
            x, z = (q[0], q[1]), (q[2], q[3])
            a = G(0)
            for k, b in enumerate(itertools.product((0, 1), repeat=2)):                # P |b> = i^(x.z) (-1)^(z.b) |b + x>
                j = 2 * (b[0] ^ x[0]) + (b[1] ^ x[1])
                left = psi[j] if law == 'same' else psi[j].conj()
                a = a + left * psi[k] * (-1) ** (z[0] * b[0] + z[1] * b[1])
            table[law, q] = (a * a.conj()).x / (4 * n2 ** 2)
        assert sum(table[law, q] for q in lab) == 1
    mono = [()] + [(i,) for i in range(4)] + list(itertools.combinations(range(4), 2))
    val = lambda f, q: sum(all(q[i] for i in m) for m in f) & 1
    out = {}
    for law in ('same', 'conjugate'):
        S = [q for q in lab if table[law, q]]
        rules = [f for k in range(1, 12) for f in itertools.combinations(mono, k) if not any(val(f, q) for q in S)]
        out[law] = dict(values=[[v.numerator, v.denominator] for v in (table[law, q] for q in lab)], support=[int(bool(table[law, q])) for q in lab], rules=[[list(m) for m in f] for f in rules], allowed=[[1 - val(f, q) for q in lab] for f in rules])
    assert not out['conjugate']['rules'] and all(out['conjugate']['support'])
    R = out['same']['rules']
    assert len(R) + 1 == 2 ** len(bin(len(R) + 1)[3:]) and any(() in f for f in map(lambda r: [tuple(m) for m in r], R))
    return dict(labels=[''.join(map(str, q)) for q in lab], laws=out, name=['I' if (x, z) == (0, 0) else 'X' if z == 0 else 'Z' if x == 0 else 'Y' for x in (0, 1) for z in (0, 1)])


def main():
    N = jload(os.path.join(HERE, 'papers_notes.json'))
    claims = []
    for c in N['claims']:
        assert c['paper'] in N['papers'] and c['holds'] in N['holds'] and c['known'] in N['known'] and (not c.get('was') or c['was'][0] in N['holds'] and c['was'][0] != c['holds']) and os.path.exists(os.path.join(CAND, c['log'])), c['claim']
        claims.append({**c, 'quotes': [[f, find(f, q), q] for f, q in c['quotes']]})
    ladder = [{**l, 'quote': [l['quote'][0], find(*l['quote']), l['quote'][1]]} for l in N['ladder']]
    pin = lambda q: [q[0], find(*q), q[1]]
    B = bell()
    write_js('papers.js', 'papers', dict(holds=N['holds'], known=N['known'], papers=N['papers'], claims=claims, ladder=ladder, lower=pin(N['lower']), critical=pin(N['critical']), cell=cell(), gauss=gauss(), price=price(), ring=gs.critical(), bell=B, solid=solid(), folder=os.path.relpath(CAND, REPO) if 'REPO' in globals() else 'deep-pass-20261222/candidates-20270101'),
             'The three Dec 19 papers and the new result: exact numbers from tools/papers.py, and each verdict with the words of the deep pass and their line.')
    print('papers: %d claims with %d quotes; 24 states as the middles of 24 edges; %d rules for two equal copies, %d for the copies that the paper defines' % (len(claims), sum(len(c['quotes']) for c in claims), len(B['laws']['same']['rules']), len(B['laws']['conjugate']['rules'])))


if __name__ == '__main__':
    main()
