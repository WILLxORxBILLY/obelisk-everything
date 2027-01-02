"""Exact tests for GAUSSIAN.md, and the page data. Own code, Python 3 standard library. Every number is a fraction, or a fraction plus i times a
fraction, except in the construction of Theorem 8: it takes roots and eigenvectors, and runs in double precision. Writes data/gaussian.js and references-gaussian.bib.

The tests are not part of the proofs. Each theorem is compared with the definition of Z by another route: sums over Pfaffians, and the contraction of
the state vector itself."""
import itertools, math, os, random, sys
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
import results as rs


# the Lean theorems behind each statement, and what they do not cover. tools/check.py compares the names with lean/LEAN.log
LEAN = {
    'theorem-2': (['gaussian_sign', 'gaussian_sharp', 'gaussian_sharp_pure', 'gaussian_sign_zero', 'gaussian_sign_pure', 'gaussian_sharp_best', 'wielandt', 'fischer_above', 'gaussian_above', 'gaussian_above_pure'], 'Parts (a), (b) and (c), and formula (6a) of part (d), for real matrices of every size, as statements about the determinants in (1). Not that these belong to a state: that is Theorem 1. For part (c) Lean uses another family of states. Not the last step of part (d), the mean over the three parties: it needs Theorem 1 too.'),
    'theorem-3': (['gaussian_top', 'sector_top'], 'Part (a), for real matrices of every size, as a statement about the determinants in (1). Not that these belong to a state, and not part (b).'),
    'proposition-4': (['ratio_formula', 'sym_dominates', 'det_of_dominated', 'one_party_mixed', 'one_party_mixed_zero'], 'The ratio from the first formula of Theorem 1, the inequality in (12), and (13). Also that the ratio is 1 exactly if YᵀY is a projection and W is 0 on its range. Not part (b).'),
    'theorem-5': (['tetrahedron_low', 'tetrahedron_zero', 'tetrahedron_high', 'tetrahedron_top'], 'Part (a) for the polynomials. Not that they belong to the states, and not part (b).'),
    'theorem-6': (['gap_identity', 'gap_bounds'], 'Identity (15) and the bounds for one common eigenvector, that is, for numbers. Not parts (a), (b) and (c).')}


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


def rank(A):
    """by elimination"""
    A, r = [list(row) for row in A], 0
    for j in range(len(A[0])):
        i = next((i for i in range(r, len(A)) if A[i][j]), None)
        if i is None:
            continue
        A[r], A[i] = A[i], A[r]
        for k in range(r + 1, len(A)):
            c = A[k][j] / A[r][j]
            A[k] = [x - c * y for x, y in zip(A[k], A[r])]
        r += 1
    return r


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
    """a, b, c as positive matrices, and Z and the purities by Theorem 6"""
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


def contraction(M):
    """is 1 - M M^T positive definite? By leading principal minors, exactly"""
    n = len(M)
    P = add(I(n), sc(-1, mul(M, T(M))))
    return all(det(block(P, range(k), range(k))) > 0 for k in range(1, n + 1))


def built(pairs, sizes):
    """the covariance of a whole state that is built from pairs of Majorana operators, with random rational rotations inside each party"""
    a, b, c = sizes
    n = 2 * (a + b + c)
    M, O = ([[F(0)] * n for _ in range(n)] for _ in range(2))
    for i, j in pairs:
        M[i][j], M[j][i] = F(1), F(-1)
    for p in (range(2 * a), range(2 * a, 2 * (a + b)), range(2 * (a + b), n)):
        S = antisymmetric(len(p), 3)
        Q = mul(add(I(len(p)), S), inv(add(I(len(p)), sc(-1, S))))
        for i, x in enumerate(p):
            for j, y in enumerate(p):
                O[x][y] = Q[i][j]
    return mul(O, M, T(O))


def crossed(M, a, b):
    """the squares of the three norms in part (c), for the covariance of a whole state"""
    A, B, C = range(2 * a), range(2 * a, 2 * (a + b)), range(2 * (a + b), len(M))
    return [fro(mul(block(M, x, z), T(block(M, y, z)))) for x, y, z in ((A, B, C), (B, C, A), (A, C, B))]


def e_up(x):
    """a fraction that is at least e^x, and near it: e^u <= 1 / (1 - u) for a small u, and then squares, rounded up"""
    v = 1 / (1 - F(x) / 2 ** 40)
    for _ in range(40):
        v = F(math.ceil(v * v * 10 ** 40), 10 ** 40)
    return v


def e_low(x):
    """a fraction that is at most e^x for x >= 0, and near it: the series, cut off and rounded down"""
    x = F(math.floor(F(x) * 10 ** 40), 10 ** 40)
    s = t = F(1)
    for k in range(1, 60):
        t = F(math.floor(t * x / k * 10 ** 60), 10 ** 60)
        s += t
    return s


def psd(M):
    """is a symmetric or self-adjoint matrix positive semidefinite? Exactly if all its principal minors are at least 0"""
    return all(whole(det(block(M, k, k))) >= 0 for k in subsets(range(len(M))) if k)


def majorana(psi, n):
    """the covariance of a state of n modes from its amplitudes {bits: number}, by the definition -i <c_j c_k>"""
    def act(j, v):                                                        # a + a* for even j and -i (a - a*) for odd j, with the signs of Jordan and Wigner
        m, out = j // 2, defaultdict(lambda: G(0))
        for b, u in v.items():
            out[b[:m] + str(1 - int(b[m])) + b[m + 1:]] += u * (-1) ** b[:m].count('1') * (G(0, -1 if b[m] == '1' else 1) if j % 2 else 1)
        return out
    V = [act(j, psi) for j in range(2 * n)]
    dot = lambda u, v: sum((x.conj() * v[k] for k, x in u.items() if k in v), G(0))
    return [[F(0) if j == k else whole(G(0, -1) * dot(V[j], V[k])) for k in range(2 * n)] for j in range(2 * n)]


def steps(W, a, b):
    """each step in the proof of Theorem 2, for the covariance W of a whole pure state. Returns the quotient (1) and the right side of (a)"""
    m, n = 2 * (a + b), len(W)
    A, B, R, C = range(2 * a), range(2 * a, m), range(m), range(m, n)
    assert mul(W, W) == sc(-1, I(n))
    g, K = block(W, R, R), block(W, R, C)
    y, J = add(I(m), sc(-1, g)), add(I(m), mul(T(g), g))
    N = inv(y)
    O = add(sc(2, N), sc(-1, I(m)))
    assert mul(T(y), y) == J == add(sc(2, I(m)), sc(-1, mul(K, T(K)))) and O == mul(add(I(m), g), N)
    half = lambda k: sc(F(1, 2), add(I(len(k)), mul(T(block(O, k, k)), block(O, k, k))))
    q = det(half(A))
    r = det(block(y, A, A)) * det(block(y, B, B)) / (q * det(y))
    Z, EA, EB, EC = formula(g, a)
    assert q == det(half(B)) and r == EA * EB * EC / Z
    rest = []
    for k, l in ((A, B), (B, A)):                                         # (3)
        S, X = mul(block(y, k, k), inv(block(J, k, k)), T(block(y, k, k))), mul(T(block(W, l, C)), block(O, l, k))
        assert psd(add(S, sc(-1, half(k)), sc(F(-1, 4), mul(T(X), X)))) and psd(add(I(len(S)), sc(-1, S)))
        assert det(S) / q >= e_up(fro(X) / 4)
        L = block(W, k, C)                                                # part (d): the difference exactly, and the first term from above
        assert add(S, sc(-1, half(k))) == sc(F(1, 2), mul(T(X), inv(add(sc(2, I(n - m)), sc(-1, mul(T(L), L)))), X)) and det(S) / q <= e_low(fro(X))
        rest.append(fro(X))
    third = fro(block(J, A, B))
    assert det(block(J, A, A)) * det(block(J, B, B)) / det(J) >= e_up(third / 4) and r ** 2 >= e_up((third + sum(rest)) / 4)      # (4) and (5)
    bend = lambda X: [[v * (-1 if j >= 2 * a else 1) - v * (-1 if i >= 2 * a else 1) for j, v in enumerate(q)] for i, q in enumerate(X)]          # [X, sigma]
    assert bend(O) == sc(2, mul(N, bend(g), N)) and 4 * sum(rest) == fro(mul(T(K), bend(O))) >= fro(mul(T(K), bend(g)))           # (6)
    squares = crossed(W, a, b)
    log98 = F(106, 900)                                                   # a little less than log(9/8) = 0.117783
    assert e_up(log98) < F(9, 8)
    JA, JB, JAB = block(J, A, A), block(J, B, B), block(J, A, B)           # part (d): P is at most 1/9, the third term, and the way back in (6)
    assert psd(add(sc(F(1, 9), JB), sc(-1, mul(T(JAB), inv(JA), JAB)))) and det(JA) * det(JB) / det(J) <= e_low(9 * log98 * third)
    assert fro(mul(T(K), bend(O))) <= 4 * fro(mul(T(K), bend(g))) and r ** 2 <= e_low(4 * squares[1] + 4 * squares[2] + 9 * log98 * squares[0]) and r ** 2 <= e_low((8 + 9 * log98) / 3 * sum(squares))         # (6a) and (d)
    assert squares[0] == third and 4 * (squares[1] + squares[2]) == fro(mul(T(K), bend(g))) and r ** 2 >= e_up(sum(squares) / 4)
    return r, sum(squares)


def corner(m):
    """the state of part (c) with rational amplitudes: x^2 + 3 y^2 = 1 with x = (m^2 - 3) / (m^2 + 3) and y = 2 m / (m^2 + 3)"""
    d = F(m * m + 3)
    return [(m * m - 3) / d] + [2 * m / d] * 3


def closed(p):
    """the sum of the three squares for three single modes, from the four probabilities"""
    return 32 * sum((p[i] - p[j]) ** 2 * math.prod(p[k] for k in range(4) if k not in (i, j)) for i in range(4) for j in range(i))


def theorem_2():
    p = 0
    for (a, b, c) in [(1, 1, 1)] * 24 + [(1, 2, 1)] * 5 + [(2, 1, 1)] * 5 + [(1, 1, 2)] * 5 + [(1, 1, 3)] * 3 + [(2, 2, 1)] * 2:
        n = 2 * (a + b + c)
        S = antisymmetric(n, rnd.choice((1, 3, 6)))
        Q = mul(add(I(n), S), inv(add(I(n), sc(-1, S))))
        J = [[F((j == i + 1 and i % 2 == 0) - (i == j + 1 and j % 2 == 0)) for j in range(n)] for i in range(n)]
        r, w = steps(mul(Q, J, T(Q)), a, b)
        assert 1 < r <= F(125, 81) ** min(a, b, c) and w > 0
        p += 1
    z = 0
    for (a, b, c), pairs in PAIRS:                                        # part (b): built from pairs
        assert steps(built(pairs, (a, b, c)), a, b) == (1, 0)
        z += 1
    # part (c), and states of three single modes from their amplitudes
    near, t = [], 0
    for m in (6, 10, 100, 1000, 10 ** 4):
        v = corner(m)
        r, w = steps(majorana({b: G(x) for b, x in zip(('000', '011', '101', '110'), v)}, 3), 1, 1)
        Z, EA, EB, EC = quantities([x * x for x in v])
        assert r == EA * EB * EC / Z
        al = v[0] ** 2 - v[1] ** 2                                         # the local parity p0 + p1 - p2 - p3
        assert w == closed([x * x for x in v]) == 6 * (al * (1 - al)) ** 2 and r - 1 == (al * (1 - al)) ** 2 * (3 + 2 * al + al ** 2) / (1 + 4 * al ** 3 + 3 * al ** 4)
        near.append(8 * (r - 1) / w)                                      # 16 GM2 = 8 log r is at most 8 (r - 1)
        assert near[-1] == F(4, 3) * (3 + 2 * al + al ** 2) / (1 + 4 * al ** 3 + 3 * al ** 4)
    assert 1 < near[-1] < 1 + F(1, 10 ** 6) and near == sorted(near, reverse=True)
    for v in [(1, 2, 2, 4), (1, 1, 1, 1), (2, 3, 6, 0), (1, 4, 8, 0), (2, 4, 5, 6), (1, 2, 8, 10), (1, 1, 3, 5), (4, 4, 7, 0), (2, 2, 4, 5)]:
        k = math.isqrt(sum(x * x for x in v))
        if k * k == sum(x * x for x in v):
            r, w = steps(majorana({b: G(F(x, k)) for b, x in zip(('000', '011', '101', '110'), v)}, 3), 1, 1)
            Z, EA, EB, EC = quantities([F(x * x, k * k) for x in v])
            assert r == EA * EB * EC / Z and (r == 1) == (w == 0) and w == closed([F(x * x, k * k) for x in v])
            t += 1
    return '%d random rational pure states with up to five modes, and %d states of three single modes from their amplitudes, with the closed form of the sum: formula (1), the order (3) by principal minors, (4), (5), (6), (6a), and the bounds (a) and (d), with fractions above and below the values of the exponential function; %d states that are built from pairs, in random rational frames: the quotient is exactly 1 and the three products are 0; five states of part (c): both closed forms, and for the small weight %s the quotient of the two sides is at most %s. The critical ring: in double precision with up to %d modes, and with three modes in fractions' % (p, t, z, '4/10^8', '1 + 1/10^6', 3 * critical()[-1][0])


PAIRS = [((1, 1, 1), [(0, 2), (1, 4), (3, 5)]), ((2, 1, 1), [(0, 4), (1, 6), (2, 7), (3, 5)]), ((2, 2, 1), [(0, 4), (1, 5), (2, 8), (3, 6), (7, 9)]), ((1, 2, 1), [(0, 2), (1, 3), (4, 6), (5, 7)]), ((2, 2, 2), [(0, 4), (1, 5), (2, 8), (3, 9), (6, 10), (7, 11)])]


def picture():
    """the state of Figure 1: one particle-conserving state with one mode in A and two in B. h has three rational eigenvalues u, with weights p in A. The means are
    the blocks on A. The number q, the two quotients, and the two means of squares are compared with Theorem 1 and with the blocks on B"""
    R = [[F(2, 3), F(2, 3), F(1, 3)], [F(-2, 3), F(1, 3), F(2, 3)], [F(1, 3), F(-2, 3), F(2, 3)]]
    U, p = [F(0), F(20, 21), F(5, 12)], [v * v for v in R[0]]
    assert mul(R, T(R)) == I(3)
    mean = lambda f: sum((w * G.of(f(u)) for w, u in zip(p, U)), G(0))
    size = lambda z: (z * z.conj()).x
    y = lambda u: G(1, -u)
    m = dict(O=mean(lambda u: y(-u) / y(u)), y=mean(y), inverse=mean(lambda u: 1 / y(u)))
    sq = [mean(lambda u: size(y(u))).x, mean(lambda u: 1 / size(y(u))).x]
    low, second, third = (1 + size(m['O'])) / 2, size(m['y']) / sq[0], size(m['inverse']) / sq[1]
    h = mul(R, [[u if i == j else F(0) for j in range(3)] for i, u in enumerate(U)], T(R))
    M = [[F(0)] * 6 for _ in range(6)]
    for i in range(3):
        for j in range(3):
            M[2 * i][2 * j + 1], M[2 * i + 1][2 * j] = -h[i][j], h[i][j]
    Z, EA, EB, EC = formula(M, 1)
    B = range(2, 6)
    yB, JB = det(add(I(4), sc(-1, block(M, B, B)))), det(block(add(I(6), mul(T(M), M)), B, B))
    assert contraction(M) and Z / (EA * EB * EC) == low ** 2 / (size(m['y']) * size(m['inverse'])) and yB ** 2 / JB == third ** 2
    assert low < min(second, third) and sq[0] * sq[1] > 1
    q = lambda v: [v.numerator, v.denominator]
    return dict(points=[[q(v) for v in t] for t in zip(U, p)], means={k: [q(z.x), q(z.y)] for k, z in m.items()}, low=q(low), second=q(second), third=q(third), squares=[q(v) for v in sq])


def copies(k, extra):
    """the covariance of k copies of the state (|011> + |101> + |110>) / sqrt(3), and of further pairs of a B mode and a C mode, with random rational rotations inside
    each party. The one-particle matrix of a copy is 1 - 1/3 in every entry of a 3 by 3 block, so all entries are rational"""
    a, b, c = k, k + extra, k + extra
    n = 2 * (a + b + c)
    M, O = ([[F(0)] * n for _ in range(n)] for _ in range(2))
    for q in range(k):
        m = [q, a + q, a + b + q]
        for i in range(3):
            for j in range(3):
                h = F(1, 3) if i == j else F(-2, 3)                          # 2 (1 - J / 3) - 1, with J the matrix of ones
                M[2 * m[i]][2 * m[j] + 1], M[2 * m[i] + 1][2 * m[j]] = -h, h
    for q in range(extra):
        for d in range(2):
            i, j = 2 * (a + k + q) + d, 2 * (a + b + k + q) + d
            M[i][j], M[j][i] = F(1), F(-1)
    for p in (range(2 * a), range(2 * a, 2 * (a + b)), range(2 * (a + b), n)):
        S = antisymmetric(len(p), 3)
        Q = mul(add(I(len(p)), S), inv(add(I(len(p)), sc(-1, S))))
        for i, x in enumerate(p):
            for j, y in enumerate(p):
                O[x][y] = Q[i][j]
    assert mul(M, M) == sc(-1, I(n))
    return mul(O, M, T(O)), (a, b, c)


def theorem_3():
    top, k = F(125, 81), 0
    # the two displayed functions of (11), at 41 rational places. Both sides are quotients of polynomials of degree below 12, so this proves the identities
    for j in range(41):
        e = F(j, 42)
        s, d = 2 * e / (1 + 3 * e), 5 + 31 * e + 39 * e ** 2 + 9 * e ** 3
        l = s / (1 - e)
        D = F(10, 9) + F(7, 3) * l - F(5, 3) * s - s * s / 2
        assert (F(2, 3) - s + l) * (F(5, 3) + l) - (s * s / 4 + (l - s / 2) ** 2) == D and (F(2, 3) - s) * F(5, 3) - s * s / 2 == F(10, 9) - F(5, 3) * s - s * s / 2 >= F(11, 72)
        most = F(25, 36) * (F(7, 3) + 2 * l) / D
        assert most == 25 * (1 + 3 * e) * (7 + 26 * e - 21 * e * e) / (24 * d) and top - (1 + e * e) * most == 25 * (3 * e - 1) ** 2 * (189 * e ** 3 - 45 * e * e + 37 * e + 11) / (648 * d) >= 0
    # (8), (9), (10) and the bound, for random h with entries x + iy
    ip = lambda u, v: sum((G.of(x).conj() * y for x, y in zip(u, v)), G(0))
    for a, b in [(1, 1)] * 30 + [(1, 2)] * 20 + [(2, 1)] * 20 + [(2, 2)] * 12 + [(1, 3)] * 6:
        n, A = a + b, range(a)
        K = [[G(0)] * n for _ in range(n)]
        for i in range(n):
            K[i][i] = G(frac(6, (1, 3)))
            for j in range(i):
                K[i][j] = G(frac(6, (1, 3)), frac(6, (1, 3)))
                K[j][i] = K[i][j].conj()
        m = max(sum(abs(v.x) + abs(v.y) for v in r) for r in K)
        if not m:
            continue
        for t in (F(2), F(3, 2), F(5, 4), F(1)):                            # the largest of these factors that keeps 1 - h^2 positive
            h = sc(t / m, K)
            gap = add(I(n), sc(-1, mul(h, h)))
            if all(whole(det(block(gap, range(q), range(q)))) > 0 for q in range(1, n + 1)):
                break
        y = add(I(n), sc(G(0, -1), h))
        yi = inv(y)
        Tq = add(sc(2, block(yi, A, A)), sc(-1, I(a)))
        D = add(I(a), mul(Tq, H(Tq)))
        high, low = det(block(y, A, A)) * det(block(yi, A, A)), whole(det(sc(F(1, 2), D)))
        assert low ** 2 <= (high * high.conj()).x <= top ** a * low ** 2
        x = [[G(frac(6, (1, 3)), frac(6, (1, 3)))] for _ in A]
        size = sum((v[0] * v[0].conj()).x for v in x)
        if not size:
            continue
        g = mul(inv(D), x)
        t = mul(H(Tq), g)
        p, m = [u[0] + v[0] for u, v in zip(g, t)], [u[0] - v[0] for u, v in zip(g, t)]
        X, pp, mm = [v[0] for v in x], ip(p, p).x, ip(m, m).x
        eta = ip(X, [v[0] for v in mul(block(h, A, A), x)]).x / size         # the statements are homogeneous in x
        assert ip(X, [u + v for u, v in zip(p, m)]) == G(pp + mm) and (1 + eta ** 2) * pp <= top * size
        for z in (1, -1):
            w = ip(X, [u + G(0, z) * v for u, v in zip(p, m)])
            assert (w * w.conj()).x <= size * (1 - z * eta) * (pp + (G(1, z) * ip(p, m)).x)
        k += 1
    # when it is reached, and that a small change takes the state below it
    e = 0
    for q, extra in [(1, 0), (1, 1), (1, 1), (2, 0), (2, 1)]:
        M, (a, b, c) = copies(q, extra)
        R = range(2 * (a + b))
        Z, EA, EB, EC = formula(block(M, R, R), a)
        assert Z == EA * EB * EC / top ** q
        n = len(M)
        S = antisymmetric(n, 3)
        Q = mul(add(I(n), sc(F(1, 9), S)), inv(add(I(n), sc(F(-1, 9), S))))
        Z, EA, EB, EC = formula(block(mul(Q, M, T(Q)), R, R), a)
        assert EA * EB * EC / top ** q < Z
        e += 1
    return 'the two functions in (11) at 41 rational places, which proves the identities; %d random h with entries x + iy and up to four modes: (8), (9), (10) for both signs, and the bound; %d states with one or two copies of the extremal state, and with a pair of B and C beside them, in random rational frames: the bound is reached exactly, and after a small change of the state it is not' % (k, e)


def above(r, a):
    """is r at least (12 - 8 sqrt 2)^a? Without a root: (12 - 8 sqrt 2)^a = p - q sqrt 2, and p - r <= q sqrt 2 exactly if (p - r)^2 <= 2 q^2, for r below p"""
    p, q = 1, 0
    for _ in range(a):
        p, q = 12 * p + 16 * q, 8 * p + 12 * q
    return r >= p or (p - r) ** 2 <= 2 * q * q


def proposition_4():
    k = peer = 0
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
        assert above(r, a)
        P, R = mul(T(Y), Y), add(I(n), sc(-1, mul(T(M), M)))               # the three squares from the covariance of A and B alone: 1 - G^T G = K K^T with K between A, B and C
        t = sum(P[i][i] for i in range(2 * b)) - fro(P)
        sA = sum(x * y for p, q in zip(Y, mul(block(R, A, A), Y)) for x, y in zip(p, q))
        sB = sum(x * y for p, q in zip(Y, mul(Y, block(R, B, B))) for x, y in zip(p, q))
        assert sA == t == sB + fro(block(R, A, B))                         # so the sum is 2 Tr (P - P^2)
        if contraction(M):
            assert 1 / r >= e_up(F(3, 8) * t)                              # the bound of the coordinating lane: 16 GM2 >= 3 Tr (P - P^2)
            peer += 1
        k += 1
    assert peer > 20
    # part (b): a ratio r is at least (12 - 8 sqrt 2)^a. Near the state that reaches it, and at a rational point next to it
    near, top = 0, F(643594253, 10 ** 9)                                  # top^2 is close to sqrt 2 - 1
    for a, b in [(1, 1), (1, 2), (2, 2), (2, 3)]:
        n = 2 * (a + b)
        for noise in (None, 60, 60, 600, 600, 6000):
            M = antisymmetric(n, 6) if noise else [[F(0)] * n for _ in range(n)]
            M = [[x / noise if noise else x for x in row] for row in M]
            for i in range(2 * a):
                for j in range(2 * a):
                    M[i][j] = F(0)
                M[i][2 * a + i] += top
                M[2 * a + i][i] -= top
            for i in range(4 * a, n, 2) if noise is None else ():         # the other modes of B: each one pure, by itself
                M[i][i + 1], M[i + 1][i] = F(1), F(-1)
            Z, EA, EB, EC = formula(M, a)
            r = Z / (EA * EB * EC)
            assert above(r, a)
            if noise is None:
                assert float(r) - (2 / (1 + math.sqrt(2))) ** (2 * a) < 1e-15 and rank(add(I(n), mul(M, M))) == 4 * a        # 1 - Gamma^T Gamma = 1 + Gamma^2, so C needs 2a modes
            near += 1
    return '%d random rational covariances with A maximally mixed: both parts of (12), the second by principal minors, a ratio below 1 whenever A and B are correlated, the bound of (b), and that the sum of the three squares is 2 Tr(P - P^2). %d more at and near the state that reaches it: none passes the bound, and the four at it come within 1e-15' % (k, near)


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
    """both sides of the identity for the lower bound of Theorem 5, as polynomials in p0, p1, p2, p3"""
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
    """the two polynomials of Theorem 5 in the ordered chart"""
    p = [lin(1, 1, 1, 1), lin(1, 1, 1, 0), lin(1, 1, 0, 0), lin(1, 0, 0, 0)]
    Z, EA, EB, EC = quantities(p, pmul, padd, psc)
    E, s = pmul(pmul(EA, EB), EC), padd(*p)
    Z = pmul(Z, pmul(s, s))
    return padd(E, psc(-1, Z)), padd(psc(125, Z), psc(-81, E))


def zero_faces(P):
    """the largest sets of variables that may be positive while the polynomial is 0. All coefficients are positive, so a monomial is 0 only if it holds a variable that is 0"""
    ok = [set(s) for s in subsets(range(4)) if not any(all(i in s for i, e in enumerate(m) if e) for m in P)]
    return sorted(''.join('xyzw'[i] for i in sorted(s)) for s in ok if s and not any(s < t for t in ok))


def theorem_5():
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


# left multiplication by the quaternion units i, j, k on four real numbers: signed permutations of four copies
QUATERNIONS = [[[F(v) for v in r] for r in M] for M in (
    [[0, -1, 0, 0], [1, 0, 0, 0], [0, 0, 0, -1], [0, 0, 1, 0]], [[0, 0, -1, 0], [0, 0, 0, 1], [1, 0, 0, 0], [0, -1, 0, 0]], [[0, 0, 0, -1], [0, 0, -1, 0], [0, 1, 0, 0], [1, 0, 0, 0]])]


def theorem_6():
    k = below = 0
    for (a, b, c), N in [((1, 1, 1), 1), ((2, 1, 1), 1), ((1, 1, 1), 2), ((2, 1, 1), 2), ((1, 2, 1), 2), ((1, 1, 2), 3), ((2, 2, 1), 2), ((2, 1, 2), 3)]:
        V = [r[:N] for r in unitary(a + b + c)]
        f, M = three(V, a, b, c)
        assert by_states(slater(V, a, b, c), a, b, c) == f
        assert whole(det(add(*(kron(m, u) for m, u in zip(M, QUATERNIONS))))) == f[0]      # the determinant of [GL26] for three signed permutations of four copies
        k += 1
    for _ in range(60):                                                   # both inequalities of (14) on exact samples
        N = rnd.choice((2, 2, 3))
        a, b, c = (rnd.randint(1, N) for _ in range(3))
        if a + b + c < N:
            continue
        V = [r[:N] for r in unitary(a + b + c)]
        f, (x, y, z) = three(V, a, b, c)
        tau = whole(sum(sum(mul(u, v, w, v)[i][i] for i in range(N)) for u, v, w in ((x, y, z), (y, z, x), (z, x, y))))
        assert f[0] * e_up(4 * tau) <= f[1] * f[2] * f[3] <= F(125, 81) ** min(a, b, c, N) * f[0]      # the matrices have these ranks at most
        h = add(sc(2, mul(V, H(V))), sc(-1, I(a + b + c)))                 # the right side of Theorem 2 (a) for this state is 32 tau
        W = [[F(0)] * (2 * len(h)) for _ in range(2 * len(h))]
        for i, j in itertools.product(range(len(h)), repeat=2):
            v = G.of(h[i][j])
            W[2 * i][2 * j], W[2 * i][2 * j + 1], W[2 * i + 1][2 * j], W[2 * i + 1][2 * j + 1] = -v.y, -v.x, v.x, -v.y
        assert sum(crossed(W, a, b)) == 32 * tau
        below += 1
    # part (b): any pure Gaussian state. With the projection P onto the eigenvectors, the determinants of the small matrices are determinants of P X P + 1 - P
    pairing = 0
    for a, b, c in [(1, 1, 1)] * 6 + [(2, 1, 1), (1, 1, 2)]:
        n = 2 * (a + b + c)
        S = antisymmetric(n, 3)
        Q = mul(add(I(n), S), inv(add(I(n), sc(-1, S))))
        W = mul(Q, [[F((j == i + 1 and i % 2 == 0) - (i == j + 1 and j % 2 == 0)) for j in range(n)] for i in range(n)], T(Q))
        P = sc(F(1, 2), add(I(n), sc(G(0, -1), W)))
        assert mul(P, P) == P
        rest, on = add(I(n), sc(-1, P)), [[[F(int(i == j and i in k)) for j in range(n)] for i in range(n)] for k in (range(2 * a), range(2 * a, 2 * (a + b)), range(2 * (a + b), n))]
        small = [mul(P, k, P) for k in on]
        D = det(add(*(kron(m, s) for m, s in zip(small, (SX, SY, SZ))), kron(rest, I(2))))
        f = formula(block(W, range(2 * (a + b)), range(2 * (a + b))), a)
        assert (D * D.conj()).x == f[0] ** 2
        for m, e in zip(small, f[1:]):
            o = add(P, sc(-1, m))
            assert whole(det(add(mul(m, m), mul(o, o), rest))) == e ** 2
        pairing += 1
    g = 0
    for p, q in itertools.product(range(13), repeat=2):                   # identity (15)
        if p + q <= 12:
            a, b, c = F(p, 12), F(q, 12), F(12 - p - q, 12)
            s, t = a * a + b * b + c * c, a * b * c
            e = [x * x + (1 - x) ** 2 for x in (a, b, c)]
            assert e[0] * e[1] * e[2] == (s + 2 * t) ** 2 + 4 * t * t and 9 * t <= s and ((s + 2 * t) ** 2 + 4 * t * t) * 81 <= 125 * s * s
            g += 1
    # the first two sides of (14) are equal if a, b, c commute and abc = 0, and not if one of the two fails
    e = 0
    for d in [(0, 1, 2), (0, 0, 1, 2), (1, 2, 2), (0, 1, 1)]:
        N = len(d)
        U = unitary(N)
        D = [[[F(0)] * N for _ in range(N)] for _ in range(3)]
        for i, zero in enumerate(d):
            t = F(rnd.randint(1, 6), 7)
            for m, v in zip([m for m in range(3) if m != zero], (t, 1 - t)):
                D[m][i][i] = v
        for bend in (False, True):
            if bend:                                                      # one eigenvector now carries all three
                D[d[0]][0][0] = F(1, 9)
                for m in range(3):
                    D[m][0][0] *= F(9, 10)
            P = [mul(U, m, H(U)) for m in D]
            assert add(*P) == I(N)
            purity = lambda m: whole(det(add(mul(m, m), mul(add(I(N), sc(-1, m)), add(I(N), sc(-1, m))))))
            left, right = whole(det(add(*(kron(m, q) for m, q in zip(P, (SX, SY, SZ)))))) ** 2, purity(P[0]) * purity(P[1]) * purity(P[2])
            assert left < right if bend else left == right
        e += 1
    return '%d random rational Slater determinants with up to five modes: Z and the three purities equal the contraction of the state vector, and Z equals the determinant of Gass and Levin for the quaternion units; %d random rational pure states with pairing: part (b); both inequalities of (14) on %d exact samples with two or three particles, and there the right side of Theorem 2 (a) is 32 times the trace; %d commuting triples with abc = 0: equal sides, and strict as soon as abc is not 0; identity (15) at %d points' % (k, pairing, below, e, g)


def theorem_7():
    """normal y = r G* with rational entries: G is the Cayley transform of i K with a self-adjoint K of norm below the tangent of pi / 8, and r is a positive function of K"""
    tr = lambda M: sum((M[i][i] for i in range(len(M))), F(0))
    size = lambda z: (G.of(z) * G.of(z).conj()).x
    k = 0
    for a, b in [(1, 1)] * 16 + [(1, 2)] * 8 + [(2, 1)] * 8 + [(2, 2)] * 5:
        n, A, B = a + b, range(a), range(a, a + b)
        K = [[G(0)] * n for _ in range(n)]
        for i in range(n):
            K[i][i] = G(frac(6, (1, 3)))
            for j in range(i):
                K[i][j] = G(frac(6, (1, 3)), frac(6, (1, 3)))
                K[j][i] = K[i][j].conj()
        m = max(sum(abs(v.x) + abs(v.y) for v in r) for r in K)
        if not m:
            continue
        K = sc(F(29, 70) * rnd.choice((F(1), F(1), F(1, 2))) / m, K)       # 29/70 is below the tangent of pi/8, and near it
        g = mul(add(I(n), sc(G(0, 1), K)), inv(add(I(n), sc(G(0, -1), K))))
        z = add(K, sc(frac(6, (1, 3)), I(n)))
        r = add(mul(z, z), sc(F(1, rnd.randint(1, 40)), I(n)))
        y, O = mul(r, H(g)), mul(g, g)
        yi = inv(y)
        assert mul(g, H(g)) == I(n) and mul(y, H(y)) == mul(H(y), y) and O == mul(H(y), yi)
        OA = block(O, A, A)
        low, mid = whole(det(sc(F(1, 2), add(I(a), mul(OA, H(OA)))))), size(det(block(g, A, A)))
        high2 = size(det(block(y, A, A))) * size(det(block(yi, A, A)))
        assert 0 < low <= mid and mid ** 2 <= high2 and size(det(y)) * low ** 2 <= size(det(block(y, A, A))) * size(det(block(y, B, B)))
        # the trace on the left side, with the root of 2 squared away
        X = block(g, A, B)
        P = inv(add(I(a), sc(-1, mul(X, H(X)))))
        u, v = G.of(tr(mul(H(X), P, block(O, A, B)))).x, whole(tr(mul(H(X), P, X)))
        assert P == inv(mul(block(g, A, A), H(block(g, A, A)))) and u >= 0 and u * u >= 2 * v * v
        # the algebra on the right side, with r in place of its logarithm
        R, S, w = inv(block(y, A, A)), inv(block(yi, B, B)), block(r, A, B)
        left = mul(y, block(I(n), range(n), A), R)
        Q = [[left[i][j] if j < a else F(0) for j in range(n)] for i in range(n)]
        t = G.of(tr(mul(R, w, S, H(w))))
        assert mul(Q, Q) == Q and tr(mul(r, Q, r, add(I(n), sc(-1, Q)))) == t and t.x >= 0
        k += 1
    for c, s, ok in ((F(4, 5), F(3, 5), True), (F(3, 5), F(4, 5), False)):  # a rotation of the plane by less than 45 degrees, and by more
        y = [[c, -s], [s, c]]
        O = mul(T(y), inv(y))
        assert (abs(det(y)) * (1 + O[0][0] ** 2) / 2 <= abs(y[0][0] * y[1][1])) == ok
    return '%d random normal matrices with entries x + iy, rational x and y, of size up to four: (16), both steps of (17), the trace on the left side, and the algebra on the right side; the rotations of the plane with the cosines 4/5 and 3/5: (16) holds for the first and not for the second' % k


def eigen(M):
    """eigenvalues, and eigenvectors as columns, of a real symmetric matrix: Jacobi's rotations"""
    M, n = [[float(v) for v in r] for r in M], len(M)
    V = [[float(i == j) for j in range(n)] for i in range(n)]
    for _ in range(60):
        if sum(M[i][j] ** 2 for i in range(n) for j in range(i)) < 1e-30:
            break
        for i in range(n):
            for j in range(i):
                if abs(M[i][j]) > 1e-18:
                    t = (M[i][i] - M[j][j]) / (2 * M[i][j])
                    t = (1 if t >= 0 else -1) / (abs(t) + math.sqrt(t * t + 1))
                    c = 1 / math.sqrt(t * t + 1)
                    s = t * c
                    for k in range(n):
                        M[k][i], M[k][j] = c * M[k][i] + s * M[k][j], c * M[k][j] - s * M[k][i]
                    for k in range(n):
                        M[i][k], M[j][k] = c * M[i][k] + s * M[j][k], c * M[j][k] - s * M[i][k]
                        V[k][i], V[k][j] = c * V[k][i] + s * V[k][j], c * V[k][j] - s * V[k][i]
    return [M[i][i] for i in range(n)], V


def apply(f, M):
    """a function of a real symmetric matrix"""
    w, V = eigen(M)
    return [[sum(V[i][k] * f(w[k]) * V[j][k] for k in range(len(w))) for j in range(len(w))] for i in range(len(w))]


def construct(W, a, b, c):
    """the proof of Theorem 8 (a), step by step in double precision: from a pure state to one that is built from pairs. Every inequality of the proof is asserted"""
    n, tol = len(W), 1e-7                                                 # the square roots of numbers near 0 cost half of the digits
    P = [range(2 * a), range(2 * a, 2 * (a + b)), range(2 * (a + b), n)]
    two, four = (lambda M: math.sqrt(fro(M))), (lambda M: fro(mul(T(M), M)) ** .25)
    top = lambda M: math.sqrt(max(eigen(mul(T(M), M))[0]))
    minus = lambda X, Y: add(X, sc(-1, Y))
    com = lambda X, Y: minus(mul(X, Y), mul(Y, X))
    s = [two(mul(block(W, P[(i + 1) % 3], P[i]), block(W, P[i], P[(i + 2) % 3]))) for i in range(3)]
    cut, phi, theta = [], [], []
    for i in range(3):
        k, l = (i + 1) % 3, (i + 2) % 3
        g, x, y = block(W, P[i], P[i]), block(W, P[i], P[k]), block(W, P[i], P[l])
        root = lambda v: math.sqrt(max(v, 0))
        p, q = apply(root, mul(x, T(x))), apply(root, mul(y, T(y)))
        d = minus(p, q)
        r, eta = add(g, d), 2 * s[i] + math.sqrt(2) * (s[k] + s[l])
        assert abs(two(mul(p, q)) - s[i]) < tol and two(com(g, p)) <= math.sqrt(2) * s[l] + tol and two(com(g, q)) <= math.sqrt(2) * s[k] + tol         # (18)
        assert two(minus(mul(r, T(r)), I(len(r)))) <= eta + tol           # (19)
        if min(eigen(mul(T(r), r))[0]) < 1e-9:
            return None
        o = mul(r, apply(lambda v: 1 / math.sqrt(v), mul(T(r), r)))
        g1, d1 = sc(.5, minus(o, T(o))), sc(.5, add(o, T(o)))
        assert two(minus(r, o)) <= eta + tol and two(com(g1, d1)) < tol
        e = apply(lambda v: float(v > 0), d1)
        f = minus(I(len(e)), e)
        phi.append(two(minus(g, g1)))
        theta.append(two(minus(d, d1)))
        assert two(mul(f, apply(lambda v: max(v, 0), d))) <= theta[-1] + tol and two(mul(e, apply(lambda v: max(-v, 0), d))) <= theta[-1] + tol
        assert max(four(mul(f, x)), four(mul(e, y))) <= theta[-1] + math.sqrt(s[i]) + tol        # (20)
        cut.append((e, f))
    R = []
    for i in range(3):                                                    # the three projections
        j, Q = (i + 1) % 3, [[0.] * n for _ in range(n)]
        for k, M in ((i, cut[i][0]), (j, cut[j][1])):
            for u, x in enumerate(P[k]):
                for v, y in enumerate(P[k]):
                    Q[x][y] = float(M[u][v])
        R.append(Q)
    W2 = add(*[mul(Q, W, Q) for Q in R])
    Y = minus(W, W2)
    S, y4 = sum(v * v for v in s), four(Y)
    norm = lambda v: math.sqrt(sum(x * x for x in v))
    assert y4 <= norm(phi) + 2 ** 1.25 * norm(theta) + 2 ** 1.25 * math.sqrt(sum(s)) + tol and y4 <= 12.5 * S ** .5 + 3.14 * S ** .25 + tol      # (21)
    if top(Y) > 1 - 1e-4:
        return S, None
    W3 = mul(W2, apply(lambda v: 1 / math.sqrt(v), sc(-1, mul(W2, W2))))
    assert two(add(W3, T(W3))) < tol and two(add(mul(W3, W3), I(n))) < tol and max(two(com(Q, W3)) for Q in R) < tol                       # a pure state, built from pairs
    far = minus(W, W3)
    assert two(minus(W2, W3)) <= y4 ** 2 + tol and four(far) <= y4 + y4 ** 2 + tol
    return S, four(far)


def near_pairs(w, m):
    """m copies of one particle with the weights w = (x^2, y^2, z^2) in A, B and C, as a covariance: the modes of A first"""
    v = [math.sqrt(x) for x in w]
    H_ = [[(i == j) - 2 * v[i] * v[j] for j in range(3)] for i in range(3)]
    place = [(k, p, s) for p in range(3) for k in range(m) for s in (0, 1)]
    return [[0. if k != l or s == t_ else H_[p][q] * (1 if s < t_ else -1) for l, q, t_ in place] for k, p, s in place]


def lu(A):
    """log of the determinant of a real matrix whose symmetric part is positive, by elimination without a change of rows"""
    A, d = [r[:] for r in A], 0.
    for i in range(len(A)):
        d += math.log(A[i][i])
        for r in range(i + 1, len(A)):
            f = A[r][i] / A[i][i]
            if f:
                A[r][i:] = [x - f * y for x, y in zip(A[r][i:], A[i][i:])]
    return d


def value(M, a, b):
    """GM2 and the sum of the three squares in double precision, for large systems: the block of (1 - G)^-1 on A is the inverse of a Schur complement"""
    A, B, C = range(2 * a), range(2 * a, 2 * (a + b)), range(2 * (a + b), len(M))
    one = lambda n: [[float(i == j) for j in range(n)] for i in range(n)]
    prod = lambda X, Y: [[math.fsum(map(float.__mul__, r, c)) for c in zip(*Y)] for r in X]
    y = [[(i == j) - v for j, v in enumerate(r)] for i, r in enumerate(M)]
    yA, yB = block(y, A, A), block(y, B, B)
    def solve(P, Q):
        n, R = len(P), [p[:] + q[:] for p, q in zip(P, Q)]
        for i in range(n):
            f = R[i][i]
            R[i] = [x / f for x in R[i]]
            for r in range(n):
                f = R[r][i]
                if r != i and f:
                    R[r] = [x - f * z for x, z in zip(R[r], R[i])]
        return [r[n:] for r in R]
    S = [[p - q for p, q in zip(r, t_)] for r, t_ in zip(yA, prod(block(y, A, B), solve(yB, block(y, B, A))))]
    O = [[2 * v - (i == j) for j, v in enumerate(r)] for i, r in enumerate(solve(S, one(2 * a)))]
    q = lu([[((i == j) + v) / 2 for j, v in enumerate(r)] for i, r in enumerate(prod(O, [list(c) for c in zip(*O)]))])
    squares = sum(v * v for X, Y, Z_ in ((A, B, C), (B, C, A), (C, A, B)) for r in prod(block(M, X, Y), block(M, Y, Z_)) for v in r)
    return (lu(yA) - q - lu(S)) / 2, squares


def critical():
    """the critical Majorana ring with 3m modes, cut into three equal intervals. Conformal field theory: GM2 tends to (c/4) log 2 with c = 1/2"""
    out = []
    for m in (1, 2, 4, 8, 16, 32, 64):
        M = [[0. if (j - k) % 2 == 0 else 1 / (3 * m * math.sin(math.pi * (j - k) / (6 * m))) for k in range(6 * m)] for j in range(6 * m)]
        assert max(abs(math.fsum(M[0][k] * M[j][k] for k in range(6 * m)) - (j == 0)) for j in range(6 * m)) < 1e-12          # the state is pure; the ring looks the same from each place
        g, s = value(M, m, m)
        assert s / 16 <= g <= (8 + 9 * math.log(9 / 8)) / 12 * s
        out.append([m, s, g])
    M = [[F(0) if (j - k) % 2 == 0 else (1 if j > k else -1) * {1: F(2, 3), 3: F(1, 3), 5: F(2, 3)}[abs(j - k)] for k in range(6)] for j in range(6)]          # m = 1 has rational entries
    r, w = steps(M, 1, 1)
    assert w == F(8, 27) and abs(out[0][1] - 8 / 27) < 1e-14 and abs(out[0][2] - .5 * math.log(r)) < 1e-14
    left = [math.log(2) / 8 - g for _, _, g in out]
    assert all(1.96 < p / q < 2 for p, q in zip(left[3:], left[4:])) and abs(2 * out[-1][2] - out[-2][2] - math.log(2) / 8) < 1.1e-5 and out[-1][1] - out[-2][1] < .001
    return out


def theorem_8():
    done = small = whole_ = 0
    worst = 0.
    for (a, b, c), pairs in PAIRS * 6:                                    # near states that are built from pairs, and far from them
        n = 2 * (a + b + c)
        S = antisymmetric(n, 3)
        size = F(1, rnd.choice((2, 6, 30, 200, 2000)))
        Q = mul(add(I(n), sc(size, S)), inv(add(I(n), sc(-size, S))))
        M = built(pairs, (a, b, c))
        W = mul(Q, M, T(Q))
        D = add(W, sc(-1, M))
        assert sum(crossed(W, a, b)) <= 2 * fro(D)                         # part (b), exactly
        whole_ += 1
        Z, EA, EB, EC = formula(block(W, range(2 * (a + b)), range(2 * (a + b))), a)
        W = [[float(v) for v in r] for r in W]
        out = construct(W, a, b, c)
        if out is None:
            continue
        x = (.5 * math.log1p(float(EA * EB * EC / Z - 1))) ** .25
        done += 1
        if 22 * x < 2:
            assert out[1] <= 22 * x + 1e-7
            small += 1
        if out[1] is not None and x > 1e-3:
            worst = max(worst, out[1] / x)
    assert small > 5 and done > 20
    # part (c), and what the theorem does not say: copies of one particle
    for m, eps in ((1, 1e-3), (3, 1e-4), (8, 1e-4)):
        W = near_pairs((1 - 2 * eps, eps, eps), m)
        g, s = value(W, m, m)
        assert abs(s - 32 * m * (1 - 2 * eps) * eps ** 2) < 1e-12 and 2 * m * eps ** 2 * .99 < g < 25 * m * eps ** 2
        if m < 8:                                                           # the state that the proof constructs is not nearer than the bound of (c)
            assert construct(W, m, m, m)[1] >= 2 * math.sqrt((1 - 2 * eps) * eps) - 1e-9
    for m in (4, 10):
        eps = 1 / m
        M, N = near_pairs(((1 - eps) / 2, (1 - eps) / 2, eps), m), near_pairs((.5, .5, 0.), m)
        D = [[p - q for p, q in zip(r, t_)] for r, t_ in zip(M, N)]
        DD = [[math.fsum(map(float.__mul__, r, c)) for c in zip(*D)] for r in zip(*D)]
        four = sum(v * v for r in DD for v in r) ** .25
        assert abs(four - (64 * eps) ** .25) < 1e-12 and value(M, m, m)[0] >= (1 - eps) ** 2 / 2 and (m > 4 or abs(max(eigen(DD)[0]) - 4 * eps) < 1e-12)
    return 'in double precision, on %d random states with up to six modes, near and far from states that are built from pairs: (18), (19), (20), (21) and every other inequality of the proof, and that it ends at a state that is built from pairs; for %d of them the number in (a) is less than 2. The largest distance was %.2f times the fourth root of GM2. Part (b), as Sigma <= 2 |Delta|^2, in fractions on %d states. Part (c) and the example of copies, with up to ten copies of one particle' % (done, small, worst, whole_)


TESTS = dict(theorem_1=theorem_1, theorem_2=theorem_2, theorem_3=theorem_3, proposition_4=proposition_4, theorem_5=theorem_5, theorem_6=theorem_6, theorem_7=theorem_7, theorem_8=theorem_8)


def main():
    doc = rs.parse(read(os.path.join(ATLAS, 'GAUSSIAN.md')))
    R = {k: v for k, v in jload(os.path.join(HERE, 'references-gaussian.json')).items() if not k.startswith('_')}
    tested = {}
    for k, f in TESTS.items():
        tested[k.replace('_', '-')] = f()
        print('  tested %-10s %s' % (k.replace('_', ' '), tested[k.replace('_', '-')]))
    where = rs.named()
    write_js('gaussian.js', 'gaussian', dict(doc=doc, tested=tested, claim={}, lean={k: dict(names=v[0], not_=v[1], files=sorted({where[n] for n in v[0]})) for k, v in LEAN.items()}, refs=R, chart=sorted([*m, v] for m, v in charts()[1].items()), picture=picture()), 'The statements of GAUSSIAN.md, what each test covered, the expansion behind the upper bound of Theorem 5, and the works cited.')
    with open(os.path.join(ATLAS, 'references-gaussian.bib'), 'w', encoding='utf8') as f:
        f.write(rs.bibtex(R).replace('RESULTS.md', 'GAUSSIAN.md').replace('tools/results.py', 'tools/gaussian.py').replace('tools/references.json', 'tools/references-gaussian.json'))
    print('gaussian: %d statements and definitions, %d tested, %d works cited' % (len(rs.items(doc)), len(tested), len(R)))


if __name__ == '__main__':
    main()
