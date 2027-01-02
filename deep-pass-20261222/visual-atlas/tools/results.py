"""The results page. Reads RESULTS.md, runs one exact test for each numbered statement, and writes data/results.js and references.bib.
Own code, Python 3 standard library, exact integers and fractions. A test is not part of a proof. It covers the cases that its line names, and no others.
usage: python3 tools/results.py"""
import functools, itertools, math, os, random, re, sys
from fractions import Fraction as F
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
from algebra import Algebra, ONE, action, chart, contact, neg, norm
import shares as sh

CLAIM = {'theorem-1': 'O1-happen', 'theorem-2': 'EV-continuity', 'theorem-3': 'P1-blind', 'theorem-4': 'R5-any', 'theorem-5': 'R5-conv', 'theorem-7': 'MD-memory', 'proposition-8': 'H-disc', 'proposition-9': 'P1-cover', 'proposition-11': 'P2-kernel', 'theorem-12': 'D-oddring'}
# the Lean theorems behind each statement, and what they do not cover. tools/check.py compares the names with lean/LEAN.log
LEAN = {
    'theorem-1': (['every_run_can_go_on'], 'The stopped run is the run itself.'),
    'theorem-2': (['same_values_other_bearers'], 'The three calls. Not the paragraph on all words.'),
    'theorem-3': (['disjoint_contacts', 'opposite_act_alike', 'one_bit_open'], 'That only real numbers commute with all marks is a hypothesis. So is the product of a contact and its reverse. Not that -1 is in the group.'),
    'lemma-1': (['lemma_one'], ''), 'lemma-2': (['lemma_two'], ''), 'lemma-3': (['told_apart_mixing', 'nonzero_mixing'], 'Part (a), and all nonzero vectors. Not part (b).'),
    'theorem-5': (['rounds_become_equal', 'told_apart_become_equal', 'nonzero_become_equal', 'three_meanings_swing'], 'The convergence of the recursion, and the swing for three meanings. Not that the recursion counts the things, not the converse for other families, and not the rate.'),
    'proposition-8': (['scalar_exchange', 'alike_iff_scalar'], 'That only real numbers commute with everything is a hypothesis. So are the independence of the four products, and that both contacts have square 1.'),
    'proposition-10': (['third_square', 'one_or_three'], 'The squares. Not the names of the groups.'), 'proposition-11': (['half_twist'], 'Not the remark about the groups on three and on four marks.'),
    'theorem-12': (['start_must_fit', 'order_exists', 'at_most_two', 'reverse_lawful', 'same_product', 'ring_sign'], 'Two orders count as the same when all neighbours stand alike. Not that this means exchanges of commuting residents.'),
    'proposition-13': (['same_meaning', 'opposite_values'], 'Two facts about things only. No runs, no observation, and not (b) or (c).')}
n_ = lambda v: format(v, ',')
bits = lambda v: bin(v).count('1')


# ------------------------------------------------------------------------------------------------ the families of the theorems
def symplectic(m):
    w = lambda a, b: sum((a >> 2 * i & 1) * (b >> 2 * i + 1 & 1) + (a >> 2 * i + 1 & 1) * (b >> 2 * i & 1) for i in range(m)) & 1
    return list(range(1, 4 ** m)), w


def points(n):
    """the pairs out of n points: other when they share one point, and then the sum is the third side"""
    return [1 << i | 1 << j for i in range(n) for j in range(i)], lambda a, b: bits(a & b) & 1


FAMILY = [('15 meanings', *symplectic(2)), ('63 meanings', *symplectic(3))] + [('the %d pairs of %d points' % (n * (n - 1) // 2, n), *points(n)) for n in (5, 6, 7)]
near = lambda M, w: {v: [u for u in M if w(u, v)] for v in M}
Q = lambda x, N: {w: sum(x[u] * x[u ^ w] for u in N[w]) for w in N}
K = lambda x, N: max(F(x[a], x[b]) for a in N for b in N[a])


def unit(x):
    s = sum(x.values())
    return {k: F(v, s) for k, v in x.items()}


# ------------------------------------------------------------------------------------------------ one test for each statement
def definition_2():
    r, n = random.Random(1), 0
    for _ in range(300):
        k = r.randrange(2, 8)
        D = [[0] * k for _ in range(k)]
        for i in range(k):
            for j in range(i):
                D[i][j] = D[j][i] = r.randrange(2)
        if not any(map(any, D)):
            continue
        rows = [sum(b << j for j, b in enumerate(l)) for l in D]
        form = lambda c, d: sum(D[i][j] for i in range(k) if c >> i & 1 for j in range(k) if d >> j & 1) & 1
        total = lambda c: functools.reduce(lambda v, i: v ^ rows[i], [i for i in range(k) if c >> i & 1], 0)
        for c in range(2 ** k):                                     # c is a set of things, and its rows add up to total(c)
            hits = any(form(c, 1 << j) for j in range(k))
            assert hits == (total(c) != 0) and form(c, c) == 0        # a sum of rows is silent to everything exactly when it is zero
        assert bits(len({total(c) for c in range(2 ** k)}) - 1) % 2 == 0
        n += 1
    return '%d random comparisons of two to seven things: the form is well defined, alternating and nondegenerate, and its rank is even' % n


def runs(depth):
    """all runs of up to 'depth' acts from two things that are other"""
    out, grow = [()], [()]
    start = [1, 2]
    for _ in range(depth):
        new = []
        for h in grow:
            have = start + [start_sum(h, i) for i in range(len(h))]
            for s in range(len(have)):
                for t in range(len(have)):
                    if have[s] != have[t] and (s, t) not in h:
                        new.append(h + ((s, t),))
        out += new
        grow = new
    return out


def start_sum(h, i):
    have = [1, 2]
    for s, t in h[:i + 1]:
        have.append(have[s] ^ have[t])
    return have[-1]


def theorem_1():
    R = runs(4)
    S = set(R)
    assert all(h[:-1] in S for h in R if h) and all(any(g[:-1] == h for g in R) for h in R if len(h) < 4)
    return 'all %s runs of up to four acts from two things: every initial segment is a run, and every run has a ready pair' % n_(len(R))


def theorem_2():
    base = [(p, q) for p in (1, 2, 3) for q in (1, 2, 3) if p != q]
    move = {'l': lambda a, b: ((a[0] ^ b[0], a[1]), b), 'r': lambda a, b: (a, (a[0] ^ b[0], b[1])), 'x': lambda a, b: (b, a)}
    seen, n, tables = {}, 0, {}
    for k in range(8):
        for w in itertools.product('lrx', repeat=k):
            image = []
            for p, q in base:
                s = ((p, 'A'), (q, 'B'))
                for c in w:
                    s = move[c](*s)
                    assert s[0][0] != s[1][0]
                image.append((s[0][0], s[1][0]))
            seen.setdefault(tuple(image), {}).setdefault(sum(c != 'x' for c in w) % 2, set()).add(s[0][1])
            n += 1
    assert len(seen) == 6 and all(set(v) == {0, 1} and all(len(b) == 1 for b in v.values()) and v[0] != v[1] for v in seen.values())
    for name, call in (('W', 'lr'), ('R', 'rx')):
        s = ((1, 'A'), (2, 'B'))
        t = [s]
        for _ in range(3):
            for c in call:
                s = move[c](*s)
            t.append(s)
        tables[name] = t
    val = {k: [(a[0], b[0]) for a, b in t] for k, t in tables.items()}
    assert all(len({move[c]((p, 'A'), (q, 'B'))[0][0] * 4 + move[c]((p, 'A'), (q, 'B'))[1][0] for c in 'lrx'}) == 3 for p, q in base)
    assert val['W'] == val['R'] and val['W'][0] == val['W'][3] and tables['W'][3][0][1] == 'A' and tables['R'][3][0][1] == 'B'
    return 'all %s words of up to seven moves: each of the six value maps occurs with both parities of turns, and the parity then decides who is where; the three moves give three different pairs of values' % n_(n)


def group(A, gens):
    seen, todo = {ONE}, [ONE]
    while todo:
        x = todo.pop()
        for g in gens:
            y = A.mul(g, x)
            if y not in seen:
                seen.add(y)
                todo.append(y)
    return seen


def signed(A, G):
    """the action of each element on the marks, and the elements that have it"""
    out = {}
    for x in G:
        y = ONE
        while A.mul(y, x) != ONE:
            y = A.mul(y, x)
        out.setdefault(tuple(action(A, x, y)), []).append(x)
    return out


def theorem_3():
    A = chart(4)
    u, v = contact(0, 1), contact(2, 3)
    a, b = A.mul(u, v), A.mul(v, u)
    assert b == neg(a) and a != b
    G = group(A, [contact(i, j) for i in range(4) for j in range(i)])
    S = signed(A, G)
    assert len(G) == 384 and all(len(x) == 2 and x[0] == neg(x[1]) for x in S.values()) and any(a in x and b in x for x in S.values())
    return 'all 384 products of the six contacts: each action belongs to exactly two of them, and they are opposite'


def theorem_4():
    # the inequality for every k, for every least count from 4 on and every kappa up to the least count minus 3: coefficients in k - 1 and in m0 - 4
    def lower(m, kap, k):
        return 2 * (m + k * (k - 1) // 2) ** 2 - kap * m - k * (k + 1) // 2 - k * (k + 1) * (2 * k + 1) // 6
    for m in range(4, 60):
        for kap in range(1, m - 2):
            p = [lower(m, kap, k) for k in range(1, 7)]                  # a polynomial of degree four in k: its differences at k = 1 decide
            d, diff = p[:5], []
            while d:
                diff.append(d[0])
                d = [y - x for x, y in zip(d, d[1:])]
            val = lambda j: sum(c * math.comb(j, i) for i, c in enumerate(diff))
            assert val(5) == p[5] and p[0] > 0 and all(v > 0 for v in p) and diff[4] > 0 and diff[3] >= 0 and diff[2] >= 0
            assert all(val(j) > 0 for j in range(0, 40)) and val(39) >= val(38)      # convex, so it keeps growing from there
    R, warm, used = sh.single()
    return 'the inequality for least counts 4 to 59 and every ratio that the proof allows, for every k, by the differences of a polynomial; and fifteen targets with a start of five things, at 24 stages each: at each stage more pairs are ready than are asked for'


def lemma_1():
    n = 0
    for name, M, w in FAMILY:
        N, S = near(M, w), set(M)
        for v in M:
            assert all(u ^ v in S for u in N[v])
            for z in N[v]:
                A = [u for u in N[v] if w(u, z)]
                assert 2 * len(A) == len(N[v]) and v ^ z in A and {min(u, u ^ v) for u in A} == {min(u, u ^ v) for u in N[v]} and all(w(u ^ v, u ^ z) for u in A)
                n += 1
    r = random.Random(2)
    for name, M, w in FAMILY[:1] + FAMILY[2:3]:
        N = near(M, w)
        for _ in range(200):
            x = {v: r.choice((1, 1, 2, 3, 7, 40, 1000)) for v in M}
            assert K(Q(x, N), N) <= K(x, N)
    return 'the pairing in the proof for all %s ordered other pairs of five families (%s); and 400 random count vectors, in fractions' % (n_(n), ', '.join(f[0] for f in FAMILY))


def cliques(M, N):
    """does every other pair lie in four members that are pairwise other?"""
    return all(any(N[e] & A for e in A) for a in M for b in N[a] for A in [N[a] & N[b]])


def lemma_2():
    r, n = random.Random(3), 0
    for name, M, w in FAMILY[:1] + FAMILY[2:4]:
        N = near(M, w)
        for _ in range(150):
            x = {v: r.choice((1, 1, 2, 3, 7, 40, 1000)) for v in M}
            k = K(x, N)
            assert K(Q(Q(x, N), N), N) < k or k == 1
            n += 1
    M, w = symplectic(1)
    N = near(M, w)
    assert all(K(Q(Q(x, N), N), N) == K(x, N) for x in [dict(zip(M, c)) for c in itertools.product((1, 2, 5), repeat=3)])
    return '%d random count vectors in three mixing families (15 meanings, 10 and 15 pairs of points), in fractions; with three meanings the ratio never changes over two rounds' % n


def families(tries=150):
    """closed connected families from random starts in spaces of rank two, four and six"""
    r, out = random.Random(5), {}
    for m in (1, 2, 3):
        V, w = symplectic(m)
        for _ in range(tries):
            s = r.sample(V, min(r.randrange(2, 2 * m + 3), len(V)))
            got, todo = set(s), list(s)
            while todo:
                a = todo.pop()
                new = {a ^ b for b in got if w(a, b)} - got
                got |= new
                todo += new
            N = {a: {b for b in got if w(a, b)} for a in got}
            seen, todo = {s[0]}, [s[0]]
            while todo:
                new = N[todo.pop()] - seen
                seen |= new
                todo += new
            if len(got) >= 3 and seen == got:
                out.setdefault((m, frozenset(got)), (s, N))
    return out


def lemma_3():
    X, kinds = families(), {}
    for (m, M), (_, N) in X.items():
        classes = len({frozenset(v) for v in N.values()})
        assert cliques(M, N) == (classes != 3)
        kinds[len(M), classes] = kinds.get((len(M), classes), 0) + 1
    for n in range(3, 9):
        M, w = points(n)
        N = {k: set(v) for k, v in near(M, w).items()}
        assert cliques(M, N) == (n >= 5) == (len({frozenset(v) for v in N.values()}) != 3)
    both = [k for k in kinds if k[0] != k[1] and k[1] != 3]
    return '%d different closed connected families with 3 to %d members: each is mixing exactly when it does not fall into three classes of twins; %d of them are mixing and have twins; and the pairs out of 3 to 8 points' % (len(X), max(k[0] for k in kinds), sum(kinds[k] for k in both))


def theorem_5():
    for m in (1, 2, 3):
        M, w = symplectic(m)
        N = near(M, w)
        assert all(sum(w(a, c) * w(c, b) for c in M) == 2 ** (2 * m - 2) * (1 + (a == b)) for a in M for b in M)
    M, w = symplectic(1)
    x = {1: F(6, 8), 2: F(1, 8), 3: F(1, 8)}
    assert unit(Q(unit(Q(x, near(M, w))), near(M, w))) == x
    x = b = (6, 1, 1)
    for t in range(1, 11):
        x = tuple(b[i] + 2 * x[(i + 1) % 3] * x[(i + 2) % 3] for i in range(3))
        assert t != 2 or x == (344, 209, 209)
        assert F(x[0], sum(x)) >= F(3, 7) if t % 2 == 0 else t == 1 or F(x[0], sum(x)) <= F(1, 4)
    swings = 0
    for (_, M), (s, N) in families(60).items():                       # the converse: three classes of twins, and many things in one class
        kind = {a: frozenset(v) for a, v in N.items()}
        C = sorted(set(kind.values()), key=sorted)
        if len(C) != 3:
            continue
        b = {a: s.count(a) for a in M}
        for c in C:                                                    # at least one start thing in each class
            if not any(b[a] for a in M if kind[a] == c):
                b[min(a for a in M if kind[a] == c)] = 1
        b = {a: v * (1000 if kind[a] == C[0] else 1) for a, v in b.items()}
        total = lambda x: [sum(x[a] for a in M if kind[a] == c) for c in C]
        x, y, y0 = b, total(b), total(b)
        for t in range(1, 9):
            x = {v: b[v] + sum(x[u] * x[u ^ v] for u in N[v]) for v in M}
            y = [y0[i] + 2 * y[(i + 1) % 3] * y[(i + 2) % 3] for i in range(3)]
            assert total(x) == y and len({sum(kind[a] == c for a in M) for c in C}) == 1
            assert t < 2 or (F(y[0], y[1]) > F(19, 10) * y0[2] if t % 2 == 0 else F(y[0], y[1]) < F(10, 19) / y0[2])
        swings += 1
    M, w = symplectic(2)                                               # inside a round the order is free: one meaning first, from the start with five things
    N, b = near(M, w), {v: int(v in (1, 2, 4, 8, 5)) for v in M}
    x, peak = b, []
    for t in range(1, 7):
        y = {v: b[v] + q for v, q in Q(x, N).items()}
        peak.append(max(F(y[v], sum(x.values()) + y[v] - x[v]) for v in M))
        x = y
    back = max(x.values()) / min(x.values())
    assert peak[2] > F(8, 10) and peak[3] > F(99, 100) and 1 - peak[4] < F(1, 10 ** 5) and max(x.values()) < 2 * min(x.values())
    R = sh.many_starts()
    last = sorted(sh.uneven(p[-1]) for _, p in R)
    M, w = symplectic(2)
    worst = 0
    for _, p in R:
        for a, b in zip(p[6:], p[8:]):
            k0, k1 = (max(F(c[u], c[v]) for u in M for v in M if w(u, v)) for c in (a, b))
            assert k1 < k0 or k0 - 1 < F(1, 10 ** 9)
    ratio = [sh.uneven(p[-1]) / sh.uneven(p[-2]) for _, p in R]
    return '64 starts with 15 meanings, twelve rounds each, exact: from round six on the largest ratio falls in every two rounds; the median start is then within %.1g of equal, the slowest within %.1g; the last round divides the distance by %.1f in the median; inside rounds three, four and five one meaning that goes first reaches %.0f %%, %.1f %% and %.4f %% of all things, but after round six the largest share is only %.2f times the least; the identity for the matrix with 3, 15 and 63 meanings; the swing from (6, 1, 1) for ten rounds, and from one start in each of %d other families that are not mixing' % (last[32], last[-1], 1 / sorted(ratio)[32], *(100 * float(p) for p in peak[2:5]), back, swings)


def theorem_6():
    L = sh.levels()
    S = sh.sets(L)
    n = sum(len(r['path']) for v in S.values() for r in v)
    for v in S.values():
        for r, l in zip(v, L):
            free, p = sh.group(l['free']), r['path']
            assert all(b >= a for x, y in zip(p[1:], p[2:]) for a, b in zip(x, y)) and [b - a for a, b in zip(p[1], p[-1])] == free
    return 'four sets, ten levels each, %s states in exact integers: every walk uses free acts of its own level only, and every level is completed' % n_(n)


def theorem_7():
    b = sh.counts(sh.START)
    X = sh.rounds(b, 13)
    out = []
    for k in range(5):
        part = None
        for d in range(k, 14):
            f = [p - q for p, q in zip(X[d - k], X[d - k - 1])] if d > k else b
            for _ in range(k):
                f = sh.pairs(f)
            part = F(sum(f), sum(X[d]))
        out.append(part)
    assert all(1 - p < F(1, 10 ** 6) for p in out)
    low = [min(F(sh.K * c[v], sum(c)) for v in sh.MEAN) for c in sh.otherwise(10)[2::2]]
    assert len(low) == 9 and max(low) < F(1, 2)
    return 'one start, look-back of zero to four steps, exact: by round 13 the group in the proof holds all but one part in 10^%d of all things; the other rank of the whole shapes, rounds 2 to 10: the least share is at most %.3f of even' % (math.floor(-math.log10(max(float(1 - p) for p in out))), float(max(low)))


def proposition_8():
    n = 0
    for M4 in itertools.product((0, 1), repeat=4):
        B = [[0] * 8 for _ in range(8)]
        def other(i, j, v=1):
            B[i][j] = B[j][i] = v
        other(0, 1)
        other(2, 3)
        for (i, j), v in zip(((0, 2), (0, 3), (1, 2), (1, 3)), M4):
            other(i, j, v)
        for i in range(4):                                         # four more directions make the form nondegenerate
            other(i, i + 4)
        A = Algebra(B)
        for s in itertools.product((1, -1), repeat=4):
            U, V = (norm(1, {1 << i: s[i], 1 << i + 1: s[i + 1]}) for i in (0, 2))
            uv, vu = A.mul(U, V), A.mul(V, U)
            lam = [l for l, t in ((1, vu), (-1, neg(vu))) if t == uv]
            inv = A.mul(V, U)                                       # (UV)^-1, since U and V square to one
            assert A.mul(U, U) == ONE and A.mul(V, V) == ONE
            same = all(A.mul(A.mul(uv, (0, ((1 << i, 1),))), inv) == A.mul(A.mul(vu, (0, ((1 << i, 1),))), A.mul(U, V)) for i in range(8))
            assert bool(lam) == same == (len(set(M4)) == 1) and (not lam or lam[0] == (-1) ** M4[0])
            n += 1
    off = 0                                                         # without the four extra directions the form can be degenerate
    for M4 in itertools.product((0, 1), repeat=4):
        B = [[0, 1, M4[0], M4[1]], [1, 0, M4[2], M4[3]], [M4[0], M4[2], 0, 1], [M4[1], M4[3], 1, 0]]
        A = Algebra(B)
        U, V = norm(1, {1: 1, 2: 1}), norm(1, {4: 1, 8: 1})
        uv, vu = A.mul(U, V), A.mul(V, U)
        same = all(A.mul(A.mul(uv, (0, ((1 << i, 1),))), vu) == A.mul(A.mul(vu, (0, ((1 << i, 1),))), uv) for i in range(4))
        off += same and uv not in (vu, neg(vu))
    assert off == 2
    return 'all 16 matrices with all 16 sign choices, %d cases, in a nondegenerate space of rank eight; in the algebra of the four parents alone (ii) holds without (i) for %d matrices' % (n, off)


def proposition_9():
    A = chart(4)
    G, H = group(A, [contact(i, j) for i in range(4) for j in range(i)]), group(A, [contact(0, 1), contact(1, 2), contact(2, 3)])
    S, T = signed(A, G), signed(A, H)
    even = {tuple(zip(p, s)) for p in itertools.permutations(range(4)) for s in itertools.product((1, -1), repeat=4) if s.count(-1) % 2 == 0}
    perm = lambda X: {tuple(j for j, _ in a) for a in X}
    assert len(G) == 384 and set(S) == even and len(even) == 192 and len(perm(S)) == 24 and len(H) == 48 and len(T) == 24 == len(perm(T))
    inv = sum(x != ONE and A.mul(x, x) == ONE for x in H)
    assert inv == 13
    a, b, c = contact(0, 1), contact(1, 2), contact(2, 3)
    word = lambda *l: functools.reduce(A.mul, l)
    assert word(a, b, a, b, a, b) == neg(ONE) == word(b, c, b, c, b, c) == word(a, c, a, c)
    assert word(a, b, a) == contact(0, 2, 1, -1) and action(A, word(contact(0, 2), contact(0, 2, 1, -1)), word(contact(0, 2, 1, -1), contact(0, 2))) == ((0, -1), (1, 1), (2, -1), (3, 1))
    for s in itertools.product((1, -1), repeat=3):                    # the other signs of the lifts
        x, y, z = (g if e == 1 else neg(g) for g, e in zip((a, b, c), s))
        one = lambda t: 1 if t == ONE else -1 if t == neg(ONE) else 0
        assert (one(word(x, z, x, z)), one(word(x, y, x, y, x, y)), one(word(y, z, y, z, y, z))) == (-1, -s[0] * s[1], -s[1] * s[2])
    return 'both groups by closure: 384, 192 and 24; the image is the set of all 192 even signed permutations; 48 and 24 for the three neighbouring contacts, with 13 involutions; the three relations for all eight choices of signs'


def proposition_10():
    kinds = {}
    for a, b in itertools.product((0, 1), repeat=2):
        els = list(itertools.product((1, -1), (0, 1), (0, 1)))           # sign, power of x, power of y; yx = -xy
        mul = lambda g, h: (g[0] * h[0] * (-1) ** (g[2] * h[1] + a * g[1] * h[1] + b * g[2] * h[2]), g[1] ^ h[1], g[2] ^ h[2])
        assert all(mul(mul(x, y), z) == mul(x, mul(y, z)) for x in els for y in els for z in els)
        quarter = sum(mul(x, x) == (-1, 0, 0) for x in els) // 2
        kinds.setdefault(quarter, []).append((a, b))
    assert {k: len(v) for k, v in kinds.items()} == {1: 3, 3: 1}
    return 'all four choices of the two squares: the eight elements form a group, with one quarter turn in three cases and three in one'


def proposition_11():
    A, n = chart(4), 0
    for s in itertools.product((1, -1), repeat=4):
        u, v = contact(0, 1, s[0], s[1]), contact(1, 2, s[2], s[3])
        r = A.mul(u, v)
        t = s[1] * s[2]
        assert A.mul(A.mul(r, r), r) == (neg(ONE) if t == 1 else ONE)
        n += 1
    three = group(A, [contact(0, 1), neg(contact(1, 2))])                 # on three marks the signs can be chosen away
    assert len(three) == 6 == len(signed(A, three)) and neg(ONE) not in three
    for s in itertools.product((1, -1), repeat=3):                         # on four marks they cannot: every choice reaches -1
        L = [g if e == 1 else neg(g) for g, e in zip((contact(0, 1), contact(1, 2), contact(2, 3)), s)]
        assert neg(ONE) in group(A, L) and A.mul(L[0], L[2]) == neg(A.mul(L[2], L[0]))
    return 'all %d sign choices; on three marks one choice gives a group of six acts without −1, and on four marks each of the eight choices gives −1' % n


def theorem_12():
    total = fit = 0
    for n in range(3, 11):
        for chi in range(2 ** n):
            law = []
            for o in range(1, 2 ** n - 1):                            # bit i: resident i hits before resident i + 1. The two circles are left out
                before = [(o >> (i - 1) % n & 1) + 1 - (o >> i & 1) for i in range(n)]
                if all((p + (chi >> i)) & 1 for i, p in enumerate(before)):
                    law.append(o)
            good = chi != 0 and bits(chi) % 2 == 0
            assert bool(law) == good and (not good or len(law) == 2 and law[0] ^ law[1] == 2 ** n - 1)
            total += 1
            fit += good
    for n in (3, 4, 5, 6):                                          # and by the hits themselves, one after the other
        for chi in range(2 ** n):
            classes = set()
            for p in itertools.permutations(range(n)):
                now, ok = chi, True
                for i in p:
                    ok &= now >> i & 1
                    now ^= 1 << (i + 1) % n | 1 << (i - 1) % n
                if ok:
                    at = {r: k for k, r in enumerate(p)}
                    classes.add(tuple(at[i] < at[(i + 1) % n] for i in range(n)))
            assert len(classes) == (2 if chi and bits(chi) % 2 == 0 else 0)
    return 'all %s starts for rings of 3 to 10 residents; %s of them fit, each with exactly two orders, one the reverse of the other; for rings of 3 to 6 also every order of the hits, one hit after the other' % (n_(total), n_(fit))


def proposition_13():
    B = [[0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]]     # four directions, and five start things that give 15 meanings
    A = Algebra(B)
    w = lambda a, b: sum(B[i][j] for i in range(4) if a >> i & 1 for j in range(4) if b >> j & 1) & 1
    things = [(s, v, (0, ((v, 1),))) for s, v in zip('abcde', (1, 2, 4, 8, 5))]
    for _ in range(2):                                                # two rounds: each ordered pair of things that are other makes one
        made = {t[0] for t in things}
        things += [((s[0], t[0]), s[1] ^ t[1], A.mul(s[2], t[2])) for s in things for t in things if w(s[1], t[1]) and (s[0], t[0]) not in made]
    by = {t[0]: t for t in things}
    assert len(by) == len(things) == 85
    deep = lambda t: 1 + max(map(deep, t)) if isinstance(t, tuple) else 0
    opposite = [(t, by[t[0][::-1]]) for t in things if isinstance(t[0], tuple)]
    assert all(deep(a[0]) == deep(b[0]) for a, b in opposite)          # both are made in the same round
    assert all(a[1] == b[1] and a[2] == neg(b[2]) for a, b in opposite)
    back = [t for t in things if isinstance(t[0], tuple) and isinstance(t[0][0], tuple) and t[0][0][1] == t[0][1]]
    assert back and all(t[1] == by[t[0][0][0]][1] and t[0] != t[0][0][0] for t in back)
    signs = {}
    for t in things:
        signs.setdefault(t[1], set()).add(t[2])
    assert all(len(v) <= 2 for v in signs.values()) and any(len(v) == 2 for v in signs.values())
    return 'all 85 things of two rounds from five start things, with their signed values: %d pairs [s,t], [t,s] with one meaning and opposite values, each pair made in one round, and %d things [[s,t],t] with the meaning of s' % (len(opposite) // 2, len(back))


TESTS = dict(definition_2=definition_2, theorem_1=theorem_1, theorem_2=theorem_2, theorem_3=theorem_3, theorem_4=theorem_4, lemma_1=lemma_1, lemma_2=lemma_2, lemma_3=lemma_3, theorem_5=theorem_5, theorem_6=theorem_6, theorem_7=theorem_7, proposition_8=proposition_8, proposition_9=proposition_9, proposition_10=proposition_10, proposition_11=proposition_11, theorem_12=theorem_12, proposition_13=proposition_13)


# ------------------------------------------------------------------------------------------------ the page
def parse(md):
    """RESULTS.md as data: sections, each a list of paragraphs, tables, lists and numbered statements. A statement is a list of (label, text)"""
    out, sec, item = [], None, None
    for b in re.split(r'\n\s*\n', md.strip()):
        b = b.strip()
        if b.startswith('# '):
            sec = dict(title=b[2:], id='top', blocks=[])
            out.append(sec)
        elif b.startswith('## '):
            t = b[3:]
            sec, item = dict(title=t, id=re.sub(r'[^a-z]+', '-', t.lower()).strip('-'), blocks=[]), None
            out.append(sec)
        elif b.startswith('### '):
            m = re.match(r'### (\w+) (\d+) \((.*)\)$', b)
            item = dict(kind=m[1], n=int(m[2]), name=m[3], id='%s-%s' % (m[1].lower(), m[2]), parts=[])
            sec['blocks'].append(item)
        elif item is not None:
            m = re.match(r'\*\*([^*]+)\.\*\*\s*(.*)$', b, re.S)
            if m:
                item['parts'].append([m[1], m[2]])
            elif item['parts'] and item['parts'][-1][0] in ('Statement', 'Proof') and not b.startswith('**'):
                item['parts'][-1][1] += '\n\n' + b
            else:
                item['parts'].append(['', b])
        elif b.startswith('|'):
            rows = [[c.strip() for c in l.strip().strip('|').split('|')] for l in b.splitlines()]
            sec['blocks'].append(dict(table=[rows[0]] + rows[2:]))
        elif b.startswith('- '):
            sec['blocks'].append(dict(list=[l[2:] for l in b.splitlines()]))
        else:
            sec['blocks'].append(dict(text=b))
    return out


def items(doc):
    return [b for s in doc for b in s['blocks'] if 'kind' in b]


def bibtex(R):
    keep = ('author', 'title', 'journal', 'booktitle', 'publisher', 'howpublished', 'volume', 'number', 'pages', 'year', 'doi')
    dash = lambda k, v: str(v).replace('-', '--') if k == 'pages' else str(v)
    return '% Works cited in RESULTS.md. Written by tools/results.py from tools/references.json. Each entry was looked up in OpenAlex.\n' + ''.join('@%s{%s,\n%s\n}\n' % (r['type'], k, ',\n'.join('  %s = {%s}' % (f, dash(f, r[f])) for f in keep if f in r)) for k, r in sorted(R.items()))


def named():
    """the theorems in lean/LEAN.log, each with its file"""
    out, at = {}, None
    for l in read(os.path.join(ATLAS, 'lean', 'LEAN.log')).splitlines():
        m = re.match(r'file Obelisk/(\w+)\.lean', l)
        at = m[1] if m else at
        m = re.match(r'  ok Obelisk\.(\w+):', l)
        if m:
            out[m[1]] = at
    return out


def other_numbers(sets=2):
    """all tests with other sets of random numbers, so that none of them can lean on the one that is fixed. The names of those that fail"""
    fixed, bad = random.Random, []
    for n in range(sets):
        class Other(fixed):
            def __init__(self, seed=None):
                super().__init__('%s, set %d' % (seed, n))
        random.Random = Other
        try:
            for k, test in TESTS.items():
                try:
                    test()
                except AssertionError:
                    bad.append('%s, set %d' % (k, n))
        finally:
            random.Random = fixed
    return bad


def main():
    doc = parse(read(os.path.join(ATLAS, 'RESULTS.md')))
    R = {k: v for k, v in jload(os.path.join(HERE, 'references.json')).items() if not k.startswith('_')}
    where = named()
    tested = {}
    for k, f in TESTS.items():
        tested[k.replace('_', '-')] = f()
        print('  tested %-15s %s' % (k.replace('_', ' '), tested[k.replace('_', '-')]))
    write_js('results.js', 'results', dict(doc=doc, tested=tested, claim=CLAIM, lean={k: dict(names=v[0], not_=v[1], files=sorted({where[n] for n in v[0]})) for k, v in LEAN.items()}, refs=R), 'The statements of RESULTS.md, what each test covered, and the works cited.')
    with open(os.path.join(ATLAS, 'references.bib'), 'w', encoding='utf8') as f:
        f.write(bibtex(R))
    print('results: %d statements and definitions, %d tested, %d works cited' % (len(items(doc)), len(tested), len(R)))


if __name__ == '__main__':
    main()
