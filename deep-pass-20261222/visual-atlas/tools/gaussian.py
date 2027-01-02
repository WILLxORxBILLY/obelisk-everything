"""Exact tests for GAUSSIAN.md, and the page data. Own code, Python 3 standard library. Every number is a fraction, or a fraction plus i times a
fraction. Writes data/gaussian.js and references-gaussian.bib.

The tests are not part of the proofs. Each theorem is compared with the definition of Z by another route: sums over Pfaffians, and the contraction of
the state vector itself."""
import itertools, os, random, sys
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
import results as rs


# the Lean theorems behind each statement, and what they do not cover. tools/check.py compares the names with lean/LEAN.log
LEAN = {
    'theorem-2': (['ratio_formula', 'sym_dominates', 'det_of_dominated', 'one_party_mixed', 'one_party_mixed_zero'], 'Formula (1) from the first formula of Theorem 1, inequalities (2) and (3), the bound, and equality exactly if YᵀY is a projection and W is 0 on its range. Not the step from there to the blocks, and not the converse for every state.'),
    'theorem-3': (['tetrahedron_low', 'tetrahedron_zero', 'tetrahedron_high', 'tetrahedron_top'], 'Part (a) for the polynomials. Not that they belong to the states, and not part (b).'),
    'theorem-4': (['gap_identity', 'gap_bounds'], 'Identity (5) and the bounds for one common eigenvector, that is, for numbers. Not parts (a) and (b).')}


class G:
    """a number x + iy with rational x and y"""
    __slots__ = ('x', 'y')

    def __init__(self, x, y=0):
        self.x, self.y = F(x), F(y)
    of = staticmethod(lambda v: v if isinstance(v, G) else G(v))
    def __add__(self, o): o = G.of(o); return G(self.x + o.x, self.y + o.y)
    def __sub__(self, o): o = G.of(o); return G(self.x - o.x, self.y - o.y)
    def __mul__(self, o): o = G.of(o); return G(self.x * o.x - self.y * o.y, self.x * o.y + self.y * o.x)
    def __neg__(self): return G(-self.x, -self.y)
    def __truediv__(self, o): o = G.of(o); d = o.x * o.x + o.y * o.y; return self * G(o.x / d, -o.y / d)
    def __eq__(self, o): o = G.of(o); return self.x == o.x and self.y == o.y
    def __bool__(self): return bool(self.x or self.y)
    def conj(self): return G(self.x, -self.y)
    __radd__, __rmul__ = __add__, __mul__
    def __rsub__(self, o): return G.of(o) - self
    def __rtruediv__(self, o): return G.of(o) / self


cj = lambda v: v.conj() if isinstance(v, G) else v
T = lambda A: [list(c) for c in zip(*A)]
H = lambda A: [[cj(v) for v in c] for c in zip(*A)]
I = lambda n: [[F(int(i == j)) for j in range(n)] for i in range(n)]
add = lambda *M: [[sum(v[1:], v[0]) for v in zip(*r)] for r in zip(*M)]
sc = lambda k, A: [[k * v for v in r] for r in A]
block = lambda A, R, C: [[A[i][j] for j in C] for i in R]
kron = lambda A, B: [[a * b for a in r for b in q] for r in A for q in B]
fro = lambda A: sum(((v * cj(v)).x if isinstance(v, G) else v * v) for r in A for v in r)


def mul(A, *more):
    for B in more:
        C = T(B)
        A = [[sum((a * b for a, b in zip(r, c) if a and b), F(0)) for c in C] for r in A]
    return A


def det(A):
    A, d, n = [r[:] for r in A], F(1), len(A)
    for i in range(n):
        p = next((r for r in range(i, n) if A[r][i]), None)
        if p is None:
            return F(0)
        if p != i:
            A[i], A[p], d = A[p], A[i], -d
        d = d * A[i][i]
        for r in range(i + 1, n):
            if A[r][i]:
                f = A[r][i] / A[i][i]
                A[r] = [x - f * y for x, y in zip(A[r], A[i])]
    return d


def inv(A):
    n = len(A)
    A = [r[:] + e for r, e in zip(A, I(n))]
    for i in range(n):
        p = next(r for r in range(i, n) if A[r][i])
        A[i], A[p] = A[p], A[i]
        f = A[i][i]
        A[i] = [x / f for x in A[i]]
        for r in range(n):
            if r != i and A[r][i]:
                f = A[r][i]
                A[r] = [x - f * y for x, y in zip(A[r], A[i])]
    return [r[n:] for r in A]


real = lambda v: v.x if isinstance(v, G) else v


def whole(v):
    """a number that must be real"""
    assert not isinstance(v, G) or not v.y
    return real(v)


# ------------------------------------------------------------------------------------------------ Z from the definition
def pfaffians(M):
    @lru_cache(None)
    def pf(J):
        if not J:
            return F(1)
        if len(J) % 2:
            return F(0)
        return sum(((-1) ** k * M[J[0]][j] * pf(J[1:k + 1] + J[k + 2:]) for k, j in enumerate(J[1:])), F(0))
    return pf


def subsets(R):
    R = list(R)
    return [s for k in range(len(R) + 1) for s in itertools.combinations(R, k)]


def by_pfaffians(M, a):
    """Z, E_A, E_B, E_C of a covariance M, with a modes in A, from the matrix C of Pfaffians"""
    n = len(M) // 2
    pf, SA, SB = pfaffians(M), subsets(range(2 * a)), subsets(range(2 * a, 2 * n))
    C = [[pf(s + t) for t in SB] for s in SA]
    Q = mul(C, T(C)) if len(SA) <= len(SB) else mul(T(C), C)
    return fro(Q) / F(4) ** n, sum(r[0] ** 2 for r in C) / F(2) ** a, sum(v * v for v in C[0]) / F(2) ** (n - a), fro(C) / F(2) ** n


def by_states(psi, a, b, c):
    """the same from a state vector: psi[(x, y, z)] with the contents of the parties as bit strings, by the definition of the realignment"""
    R, rA, rB, rC = (defaultdict(lambda: G(0)) for _ in range(4))
    for (x, y, z), u in psi.items():
        for (x2, y2, z2), v in psi.items():
            w = u * v.conj()
            if z == z2:
                R[(x, x2), (y, y2)] += w
                if y == y2:
                    rA[x, x2] += w
                if x == x2:
                    rB[y, y2] += w
            if x == x2 and y == y2:
                rC[z, z2] += w
    rows = defaultdict(dict)
    for (p, q), v in R.items():
        if v:
            rows[p][q] = v
    Z = F(0)
    for p in rows:
        for q in rows:
            s = sum((v * rows[q][k].conj() for k, v in rows[p].items() if k in rows[q]), G(0))
            Z += (s * s.conj()).x
    pure = lambda r: sum(((v * v.conj()).x for v in r.values()), F(0))
    return Z, pure(rA), pure(rB), pure(rC)


def slater(V, a, b, c):
    """the state vector of a Slater determinant with the orbitals in the columns of V. Modes in the order A, B, C, so that no sign is left over"""
    N, out = len(V[0]), {}
    for K in itertools.combinations(range(a + b + c), N):
        u = det([V[k] for k in K])
        if u:
            bits = ''.join('1' if k in K else '0' for k in range(a + b + c))
            out[bits[:a], bits[a:a + b], bits[a + b:]] = G.of(u)
    return out


# ------------------------------------------------------------------------------------------------ the formulas of the note
def formula(M, a):
    n, A, B = len(M) // 2, range(2 * a), range(2 * a, len(M))
    O = mul(add(I(2 * n), M), inv(add(I(2 * n), sc(-1, M))))
    assert mul(O, T(O)) == I(2 * n)
    half = lambda Q: det(sc(F(1, 2), add(I(len(Q)), mul(Q, T(Q)))))
    EC, da, db = det(add(I(2 * n), M)) / F(2) ** n, half(block(O, A, A)), half(block(O, B, B))
    assert da == db
    return EC ** 2 * da, det(add(I(2 * a), block(M, A, A))) / F(2) ** a, det(add(I(2 * (n - a)), block(M, B, B))) / F(2) ** (n - a), EC


def third(M, a):
    """4^-n det(J - 1 x M) with J = sigma_z x P_A + sigma_x x P_B"""
    n = len(M)
    A = [[F(int(i == j and i < 2 * a)) for j in range(n)] for i in range(n)]
    return det(add(kron(SZ, A), kron(SX, add(I(n), sc(-1, A))), sc(-1, kron(I(2), M)))) / F(2) ** n


SX, SY, SZ = [[F(0), F(1)], [F(1), F(0)]], [[F(0), G(0, -1)], [G(0, 1), F(0)]], [[F(1), F(0)], [F(0), F(-1)]]


def three(V, a, b, c):
    """a, b, c as positive matrices, and Z and the purities by Theorem 4"""
    P = [V[:a], V[a:a + b], V[a + b:]]
    N = len(V[0])
    M = [mul(H(p), p) if p else [[F(0)] * N for _ in range(N)] for p in P]
    assert add(*M) == I(N)
    D = det(add(*(kron(m, s) for m, s in zip(M, (SX, SY, SZ)))))
    purity = lambda m: whole(det(add(mul(m, m), mul(add(I(N), sc(-1, m)), add(I(N), sc(-1, m))))))
    return (whole(D) ** 2, *map(purity, M)), M


rnd = random.Random(20270102)
frac = lambda k=4, d=(9, 14): F(rnd.randint(-k, k), rnd.randint(*d))


def antisymmetric(n, size=None):
    """random and rational. With a size, each row has absolute values that add up to less than 1, so the norm is below 1: a covariance"""
    M = [[F(0)] * n for _ in range(n)]
    for i in range(n):
        for j in range(i):
            M[i][j] = frac() if size is None else F(rnd.randint(-size, size), size * n)
            M[j][i] = -M[i][j]
    return M


def unitary(n):
    """a unitary matrix with rational entries: the Cayley transform of an antihermitian one"""
    K = [[G(0)] * n for _ in range(n)]
    for i in range(n):
        K[i][i] = G(0, frac(3, (1, 3)))
        for j in range(i):
            K[i][j] = G(frac(3, (1, 3)), frac(3, (1, 3)))
            K[j][i] = -K[i][j].conj()
    U = mul(add(I(n), K), inv(add(I(n), sc(-1, K))))
    assert mul(H(U), U) == I(n)
    return U




def theorem_1():
    k = 0
    for a, b in [(1, 1)] * 8 + [(1, 2)] * 3 + [(2, 1)] * 3 + [(2, 2)]:
        M = antisymmetric(2 * (a + b))
        assert by_pfaffians(M, a) == formula(M, a)
        X, Y, W = (block(M, r, c) for r, c in ((range(2 * a), range(2 * a)), (range(2 * a), range(2 * a, len(M))), (range(2 * a, len(M)), range(2 * a, len(M)))))
        U = add(W, sc(-1, mul(T(Y), inv(add(I(2 * a), sc(-1, X))), Y)))
        Z, EA, EB, EC = formula(M, a)
        assert third(M, a) == Z
        assert Z / (EA * EB * EC) == det(add(I(2 * b), mul(U, T(U)))) / (det(add(I(2 * b), W)) * det(add(I(2 * b), sc(-1, U))))
        k += 1
    # the same against the contraction of state vectors: number-conserving states, whose covariance is i(2 G - 1) and its conjugate
    m = 0
    for (a, b, c), N in [((1, 1, 1), 1), ((1, 1, 1), 2), ((2, 1, 1), 2), ((1, 2, 1), 2), ((1, 1, 2), 2), ((2, 2, 1), 2), ((2, 1, 2), 3)]:
        V = [r[:N] for r in unitary(a + b + c)]
        P = mul(V[:a + b], H(V[:a + b]))
        h = add(sc(2, P), sc(-1, I(a + b)))
        M = [[F(0)] * (2 * (a + b)) for _ in range(2 * (a + b))]        # i h acts on C^(a+b); as a real matrix it is [[-im h, -re h], [re h, -im h]], mode by mode
        for i in range(a + b):
            for j in range(a + b):
                v = G.of(h[i][j])
                M[2 * i][2 * j], M[2 * i][2 * j + 1], M[2 * i + 1][2 * j], M[2 * i + 1][2 * j + 1] = -v.y, -v.x, v.x, -v.y
        assert M == sc(-1, T(M)) and by_states(slater(V, a, b, c), a, b, c) == formula(M, a)
        m += 1
    return '%d random rational antisymmetric matrices with up to two modes in each of A and B: the three forms of the determinant, and the form of the source, equal the sums over Pfaffians; %d random rational states with up to five modes: equal to the contraction of the state vector' % (k, m)


def theorem_2():
    k = z = 0
    for a, b in [(1, 1)] * 20 + [(1, 2)] * 12 + [(2, 1)] * 12 + [(2, 2)] * 6:
        n = 2 * (a + b)
        M = antisymmetric(n, 6)
        for i in range(2 * a):
            for j in range(2 * a):
                M[i][j] = F(0)
        Z, EA, EB, EC = formula(M, a)
        A, B = range(2 * a), range(2 * a, n)
        Y, W = block(M, A, B), block(M, B, B)
        N = mul(Y, inv(add(I(2 * b), sc(-1, W))), T(Y))
        r = Z / (EA * EB * EC)
        assert r == det(add(I(2 * a), mul(N, T(N)))) / det(add(I(2 * a), N)) and (r < 1) == any(v for q in Y for v in q)
        gap = add(sc(F(1, 2), add(N, T(N))), sc(-1, mul(N, T(N))))
        assert all(det(block(gap, s, s)) >= 0 for s in subsets(A) if s)    # a symmetric matrix is positive semidefinite exactly if all its principal minors are at least 0
        k += 1
    # states built from pairs: blocks on AB, AC and BC, with rational rotations inside each party, and odd shares too
    for (a, b, c), pairs in [((1, 1, 1), [(0, 2), (1, 4), (3, 5)]), ((2, 1, 1), [(0, 4), (1, 6), (2, 7), (3, 5)]), ((2, 2, 1), [(0, 4), (1, 5), (2, 8), (3, 6), (7, 9)]), ((1, 2, 1), [(0, 2), (1, 3), (4, 6), (5, 7)]), ((2, 2, 2), [(0, 4), (1, 5), (2, 8), (3, 9), (6, 10), (7, 11)])]:
        n = 2 * (a + b + c)
        M = [[F(0)] * n for _ in range(n)]
        for i, j in pairs:
            M[i][j], M[j][i] = F(1), F(-1)
        q = [range(2 * a), range(2 * a, 2 * (a + b)), range(2 * (a + b), n)]
        O = [[F(0)] * n for _ in range(n)]
        for p in q:
            S = antisymmetric(len(p), 3)
            Q = mul(add(I(len(p)), S), inv(add(I(len(p)), sc(-1, S))))
            for i, x in enumerate(p):
                for j, y in enumerate(p):
                    O[x][y] = Q[i][j]
        M = mul(O, M, T(O))
        R = range(2 * (a + b))
        Z, EA, EB, EC = formula(block(M, R, R), a)
        assert Z == EA * EB * EC
        z += 1
    return '%d random rational covariances with A maximally mixed: formula (1), inequality (2) by principal minors, and a ratio below 1 whenever A and B are correlated; %d states built from pairs, with random rational rotations in each party: ratio exactly 1' % (k, z)


# polynomials in four variables: {exponents: coefficient}
def pmul(a, b):
    r = defaultdict(int)
    for m, x in a.items():
        for n, y in b.items():
            r[tuple(i + j for i, j in zip(m, n))] += x * y
    return {m: v for m, v in r.items() if v}


def padd(*t):
    r = defaultdict(int)
    for a in t:
        for m, x in a.items():
            r[m] += x
    return {m: v for m, v in r.items() if v}


psc = lambda k, a: {m: k * v for m, v in a.items()}
lin = lambda *c: {tuple(int(k == i) for k in range(4)): v for i, v in enumerate(c) if v}


def quantities(p, mul_=lambda a, b: a * b, add_=lambda *t: sum(t), k=lambda c, a: c * a):
    sq = lambda a: mul_(a, a)
    E = [add_(sq(add_(p[0], p[i])), sq(add_(*[p[j] for j in (1, 2, 3) if j != i]))) for i in (1, 2, 3)]
    return add_(sq(add_(*map(sq, p))), k(16, mul_(mul_(p[0], p[1]), mul_(p[2], p[3])))), *E


def six():
    """both sides of the identity for the lower bound of Theorem 3, as polynomials in p0, p1, p2, p3"""
    p = [lin(*[int(i == k) for k in range(4)]) for i in range(4)]
    Z, EA, EB, EC = quantities(p, pmul, padd, psc)
    s, R = padd(*p), {}
    for i, l in itertools.combinations(range(4), 2):
        j, k = [v for v in range(4) if v not in (i, l)]
        a, b, c, d = p[i], p[l], p[j], p[k]
        K = padd(psc(3, pmul(a, a)), psc(4, pmul(a, b)), psc(3, pmul(b, b)), psc(3, pmul(padd(a, b), padd(c, d))), psc(2, pmul(c, d)))
        e = padd(a, psc(-1, b))
        R = padd(R, psc(4, pmul(pmul(pmul(c, d), pmul(e, e)), K)))
    return psc(3, padd(pmul(pmul(EA, EB), EC), psc(-1, pmul(Z, pmul(s, s))))), R


def charts():
    """the two polynomials of Theorem 3 in the ordered chart"""
    p = [lin(1, 1, 1, 1), lin(1, 1, 1, 0), lin(1, 1, 0, 0), lin(1, 0, 0, 0)]
    Z, EA, EB, EC = quantities(p, pmul, padd, psc)
    E, s = pmul(pmul(EA, EB), EC), padd(*p)
    Z = pmul(Z, pmul(s, s))
    return padd(E, psc(-1, Z)), padd(psc(125, Z), psc(-81, E))


def zero_faces(P):
    """the largest sets of variables that may be positive while the polynomial is 0. All coefficients are positive, so a monomial is 0 only if it holds a variable that is 0"""
    ok = [set(s) for s in subsets(range(4)) if not any(all(i in s for i, e in enumerate(m) if e) for m in P)]
    return sorted(''.join('xyzw'[i] for i in sorted(s)) for s in ok if s and not any(s < t for t in ok))


def theorem_3():
    left, right = six()
    assert left == right
    low, high = charts()
    assert len(low) == 71 and len(high) == 81 and min(low.values()) > 0 and min(high.values()) > 0
    assert all(isinstance(v, int) for P in (low, high) for v in P.values())
    assert zero_faces(low) == ['x', 'zw'] and zero_faces(high) == ['y']
    k = 0
    for r in [(1, 2, 2, 4), (1, 1, 1, 1), (2, 3, 6, 0), (1, 4, 8, 0), (2, 4, 5, 6), (1, 2, 8, 10), (0, 3, 4, 0), (1, 1, 3, 5), (4, 4, 7, 0), (2, 2, 4, 5)]:
        n = sum(v * v for v in r)
        root = int(n ** .5 + .5)
        if root * root != n:
            continue
        psi = {t: G(F(v, root)) for t, v in zip((('0', '0', '0'), ('0', '1', '1'), ('1', '0', '1'), ('1', '1', '0')), r) if v}
        assert by_states(psi, 1, 1, 1) == quantities([F(v * v, n) for v in r])
        k += 1
    ratio = lambda p: (lambda q: q[0] / (q[1] * q[2] * q[3]))(quantities(p))
    t = F(1, 3)
    assert ratio([F(1, 4)] * 4) == 1 and ratio([0, t, t, t]) == F(81, 125) and ratio([F(2, 7), F(5, 7), 0, 0]) == 1
    # the passes, in numbers x + y sqrt(2): with a = b = c = sqrt(2) - 1, and with c^2 = sqrt(2) - 1
    R = lambda x, y=0: (F(x), F(y))
    m2 = lambda u, v: (u[0] * v[0] + 2 * u[1] * v[1], u[0] * v[1] + u[1] * v[0])
    a2 = lambda *u: (sum(v[0] for v in u), sum(v[1] for v in u))
    u = R(-1, 1)
    u2, one = m2(u, u), R(1)
    top = a2(one, m2(R(3), m2(u2, u2)), m2(R(4), m2(u2, u)))             # 8 Z = 1 + 3u^4 + 4u^3 and 2 E = 1 + u^2, in the local parities
    bot = m2(a2(one, u2), m2(a2(one, u2), a2(one, u2)))
    assert m2(bot, R(F(1, 2), F(1, 4))) == top
    assert a2(one, u2) == m2(R(-2, 2), a2(one, u))                       # (1 + c^4)/(1 + c^2) = 2 sqrt(2) - 2 for c^2 = sqrt(2) - 1
    # part (b): the polynomial g vanishes at t^3, its slope there is below 0, and 2000 points of the sphere inside the tetrahedron
    kk, t3, f2 = R(F(1, 2), F(1, 4)), m2(u2, u), lambda v: float(v[0]) + float(v[1]) * 2 ** .5
    slope = a2(m2(R(3), m2(u, a2(kk, R(2)))), R(-4))
    g0 = a2(m2(kk, a2(one, m2(R(3), u2))), R(-1), m2(R(-9), m2(u2, u2)))
    assert a2(m2(kk, m2(t3, t3)), m2(slope, t3), g0) == (0, 0) and f2(a2(m2(m2(R(2), kk), t3), slope)) < 0
    from math import log, sqrt
    lo, seen, rr = 9., 0, random.Random(3)
    while seen < 2000:
        v = [rr.gauss(0, 1) for _ in range(3)]
        q = sqrt(3) * (sqrt(2) - 1) / sqrt(sum(x * x for x in v))
        v = [q * x for x in v]
        p = [(1 + v[0] + v[1] + v[2]) / 4, (1 + v[0] - v[1] - v[2]) / 4, (1 - v[0] + v[1] - v[2]) / 4, (1 - v[0] - v[1] + v[2]) / 4]
        if min(p) >= 0:
            seen, lo = seen + 1, min(lo, -log(ratio(p)) / 2)
    assert lo >= log(4 - 2 * sqrt(2)) / 2 - 1e-12
    return 'the identity for the lower bound, expanded with integers: %d monomials on each side; the polynomial for the upper bound: %d monomials, every coefficient positive, the smallest %d, and it vanishes exactly in the centres of the faces; in the same chart the first polynomial has positive coefficients too, and it vanishes exactly on the edges and in the centre; %d states with rational amplitudes: Z and the purities equal the contraction of the state vector; the heights of the passes and of the other saddles, and the two facts about g, exactly in numbers x + y times the root of 2; on 2,000 points of the sphere of part (b) the least amount is not below the bound' % (len(left), len(high), min(high.values()), k)


def theorem_4():
    k = below = 0
    for (a, b, c), N in [((1, 1, 1), 1), ((2, 1, 1), 1), ((1, 1, 1), 2), ((2, 1, 1), 2), ((1, 2, 1), 2), ((1, 1, 2), 3), ((2, 2, 1), 2), ((2, 1, 2), 3)]:
        V = [r[:N] for r in unitary(a + b + c)]
        f, M = three(V, a, b, c)
        assert by_states(slater(V, a, b, c), a, b, c) == f
        k += 1
    for _ in range(60):                                                   # inequality (4) on exact samples
        N = rnd.choice((2, 2, 3))
        a, b, c = (rnd.randint(1, N) for _ in range(3))
        if a + b + c < N:
            continue
        f, M = three([r[:N] for r in unitary(a + b + c)], a, b, c)
        assert f[0] <= f[1] * f[2] * f[3]
        below += 1
    g = 0
    for p, q in itertools.product(range(13), repeat=2):                   # identity (5)
        if p + q <= 12:
            a, b, c = F(p, 12), F(q, 12), F(12 - p - q, 12)
            s, t = a * a + b * b + c * c, a * b * c
            e = [x * x + (1 - x) ** 2 for x in (a, b, c)]
            assert e[0] * e[1] * e[2] == (s + 2 * t) ** 2 + 4 * t * t and 9 * t <= s and ((s + 2 * t) ** 2 + 4 * t * t) * 81 <= 125 * s * s
            g += 1
    # covariances against Slater determinants: part (b)
    for _ in range(4):
        M = antisymmetric(4, 5)
        h = [[G(0, -v) for v in r] for r in M]
        u = mul(add(I(4), sc(G(0, 1), h)), inv(add(I(4), sc(G(0, -1), h))))
        half = lambda Q: whole(det(sc(F(1, 2), add(I(len(Q)), mul(Q, H(Q))))))
        sq = lambda Q: whole(det(sc(F(1, 2), add(I(len(Q)), mul(Q, Q)))))
        A, B = range(2), range(2, 4)
        mine = (sq(h) ** 2 * half(block(u, A, A)) ** 2, sq(block(h, A, A)), sq(block(h, B, B)), sq(h))
        assert mine == tuple(v * v for v in formula(M, 1))
    # the two ways that fail, with the matrices of the text
    a, b, c = sc(F(1, 6), [[4, 2], [2, 1]]), sc(F(1, 3), [[1, -1], [-1, 1]]), [[F(0), F(0)], [F(0), F(1, 2)]]
    assert add(a, b, c) == I(2)
    e = F(1)
    for m in (a, b, c):
        e *= det(add(mul(m, m), mul(add(I(2), sc(-1, m)), add(I(2), sc(-1, m)))))
    assert det(add(mul(a, a), mul(b, b), mul(c, c))) ** 2 == F(289, 1296) and e == F(260, 1296)
    h = sc(F(1, 4), [[0, 1, 1], [1, 0, 0], [1, 0, 0]])
    ih = [[G(0, v) for v in r] for r in h]
    Tq = block(mul(add(I(3), ih), inv(add(I(3), sc(-1, ih)))), range(2), range(2))
    Q = mul(add(I(2), Tq), add(I(2), sc(-1, block(ih, range(2), range(2)))))
    assert whole(det(add(sc(F(1, 2), add(Q, H(Q))), sc(-1, I(2)), sc(-1, mul(Tq, H(Tq)))))) == F(-1, 5184)
    return '%d random rational Slater determinants with up to five modes: Z and the three purities equal the contraction of the state vector; inequality (4) on %d exact samples with two or three particles; identity (5) at %d points; the squares of part (b) on four covariances; the two examples of ways that fail' % (k, below, g)


TESTS = dict(theorem_1=theorem_1, theorem_2=theorem_2, theorem_3=theorem_3, theorem_4=theorem_4)


def main():
    doc = rs.parse(read(os.path.join(ATLAS, 'GAUSSIAN.md')))
    R = {k: v for k, v in jload(os.path.join(HERE, 'references-gaussian.json')).items() if not k.startswith('_')}
    tested = {}
    for k, f in TESTS.items():
        tested[k.replace('_', '-')] = f()
        print('  tested %-10s %s' % (k.replace('_', ' '), tested[k.replace('_', '-')]))
    where = rs.named()
    write_js('gaussian.js', 'gaussian', dict(doc=doc, tested=tested, claim={}, lean={k: dict(names=v[0], not_=v[1], files=sorted({where[n] for n in v[0]})) for k, v in LEAN.items()}, refs=R, chart=sorted([*m, v] for m, v in charts()[1].items())), 'The statements of GAUSSIAN.md, what each test covered, the expansion behind the upper bound of Theorem 3, and the works cited.')
    with open(os.path.join(ATLAS, 'references-gaussian.bib'), 'w', encoding='utf8') as f:
        f.write(rs.bibtex(R).replace('RESULTS.md', 'GAUSSIAN.md').replace('tools/results.py', 'tools/gaussian.py').replace('tools/references.json', 'tools/references-gaussian.json'))
    print('gaussian: %d statements and definitions, %d tested, %d works cited' % (len(rs.items(doc)), len(tested), len(R)))


if __name__ == '__main__':
    main()
