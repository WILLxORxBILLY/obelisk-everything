"""Exact tests for GAUSSIAN.md, and the page data. Own code, Python 3 standard library. Every number is a fraction, or a fraction plus i times a
fraction, except in the construction of Theorem 8 and in Theorem 12: they take roots, eigenvectors or logarithms, and run in double precision. Writes data/gaussian.js and references-gaussian.bib.

The tests are not part of the proofs. Each theorem is compared with the definition of Z by another route: sums over Pfaffians, and the contraction of
the state vector itself."""
import decimal, functools, itertools, math, os, random, sys
from collections import defaultdict
from concurrent.futures import ProcessPoolExecutor
from fractions import Fraction as F
from functools import lru_cache
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
import results as rs


# the Lean theorems behind each statement, and what they do not cover. tools/check.py compares the names with lean/LEAN.log
LEAN = {
    'theorem-1': (['gaussian_real_det', 'gaussian_link', 'gaussian_copies', 'gaussian_link_copies'], 'Part (b), for real matrices of every size: that det 𝒩 is the square of the first formula for Z in part (a), and that the quotient in (1) is the square of the one in (6). Also how the matrices of Theorem 10 for three parties are made of copies of 𝒩. Not part (a), which is about states, and not part (c).'),
    'theorem-2': (['gaussian_real', 'gaussian_real_equal', 'fischer_parties', 'pairs_iff_products', 'gaussian_cloud_three', 'gaussian_sharp_again', 'gaussian_sign', 'gaussian_sharp', 'gaussian_sharp_pure', 'gaussian_sign_zero', 'gaussian_sign_pure', 'gaussian_sharp_best', 'wielandt', 'fischer_above', 'gaussian_above', 'gaussian_above_pure'], 'Parts (a) and (b), and that 16 is the best number, for real matrices of every size. First for det 𝒩, as on this page, but one party at a time in place of the integral. Then by an older and longer proof, for the determinants in (6). The number 16 by another family of states. Not that the determinants belong to a state: that is Theorem 1 (a). Not the bound (c). In place of (d) Lean has an older and weaker bound, about 0.755 times the sum for the mean over the three parties.'),
    'theorem-3': (['gaussian_top', 'sector_top'], 'Part (a), for the number of modes of the first party, for real matrices of every size, as a statement about the determinants in (6). Not that these belong to a state, not that each party may be the first one, which is on paper in Definition 2, and not part (b).'),
    'proposition-4': (['ratio_formula', 'sym_dominates', 'det_of_dominated', 'one_party_mixed', 'one_party_mixed_zero', 'gaussian_real_mixed', 'gaussian_real_mixed_exp', 'gaussian_real_mixed_sharp', 'gaussian_sharp_mixed', 'gaussian_mixed', 'gaussian_mixed_exp'], 'The ratio from the first formula of Theorem 1, the inequality in (12), and (13). Also that the ratio is 1 exactly if YᵀY is a projection and W is 0 on its range. Part (c): both lower bounds, for det 𝒩 and for the determinants in (6). Not part (b), and not that the number in (c) is the best one.'),
    'theorem-5': (['tetrahedron_low', 'tetrahedron_zero', 'tetrahedron_high', 'tetrahedron_top'], 'Part (a) for the polynomials. Not that they belong to the states, and not parts (b) and (c).'),
    'theorem-6': (['gap_identity', 'gap_bounds'], 'Identity (15) and the bounds for one common eigenvector, that is, for numbers. Not parts (a), (b) and (c).'),
    'theorem-10': (['gaussian_cloud', 'gaussian_cloud_equal', 'exists_anticommuting'], 'The lower bound in (b) for det ℳ, and when the two sides are equal, for every finite number of parties and all matrices γ that anticommute. Also that such matrices exist. Not that det ℳ belongs to the state, which is (27), and not the upper bound and part (d).'),
    'theorem-13': (['twist_count', 'twist_bound', 'twist_kernel', 'det_bound', 'graded_basis'], 'Part (a) for det 𝒩, for real matrices of every size, with the number of eigenvalues of 𝓛ᵀ𝓛 up to 4σ². Also (35), by another proof than on the page. Not that this determinant belongs to a state (Theorem 1), not that the bound is reached, and not parts (b) and (c).')}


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


class R3(G):
    """a number x + y sqrt(3) with rational x and y"""
    __slots__ = ()
    D = 3
    def up(self, o): return o if isinstance(o, R3) else type(self)(o)
    def __add__(self, o): o = self.up(o); return type(self)(self.x + o.x, self.y + o.y)
    def __sub__(self, o): o = self.up(o); return type(self)(self.x - o.x, self.y - o.y)
    def __mul__(self, o): o = self.up(o); return type(self)(self.x * o.x + self.D * self.y * o.y, self.x * o.y + self.y * o.x)
    def __neg__(self): return type(self)(-self.x, -self.y)
    def __truediv__(self, o): o = self.up(o); d = o.x * o.x - self.D * o.y * o.y; return self * type(self)(o.x / d, -o.y / d)
    def __eq__(self, o): o = self.up(o); return self.x == o.x and self.y == o.y
    def conj(self): return self
    __radd__, __rmul__ = __add__, __mul__
    def __rsub__(self, o): return self.up(o) - self
    def __rtruediv__(self, o): return self.up(o) / self


class R2(R3):
    """a number x + y sqrt(2) with rational x and y"""
    __slots__ = ()
    D = 2


class W3(R3):
    """a number x + y sqrt(-3) with rational x and y. The cube roots of 1 are of this kind"""
    __slots__ = ()
    D = -3
    def conj(self): return type(self)(self.x, -self.y)


OM = W3(F(-1, 2), F(1, 2))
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
    w = 0
    for (a, b, c), size in [((1, 1, 1), k) for k in (1, 3, 6, 9)] + [((1, 2, 1), 3), ((1, 1, 2), 3), ((2, 1, 1), 3), ((1, 1, 3), 6), ((3, 1, 1), 3), ((1, 2, 2), 1), ((2, 2, 2), 3)]:             # parts (b) and (c)
        symmetric(pure(a + b + c, size), a, b)
        w += 1
    return '%d random rational antisymmetric matrices with up to two modes in each of A and B: the three forms of the determinant, and the form of the source, equal the sums over Pfaffians; %d random rational states with up to five modes: equal to the contraction of the state vector. Parts (b) and (c) on %d random rational pure states with up to six modes: the blocks, the purities and Z from the determinants, the square for two pairs of numbers a and b, (2) at six rational places, and the two determinants with the root of 2 in numbers x + y times that root; and that the matrix is positive definite' % (k, m, w)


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


def positive(M, strict=True):
    """is a symmetric matrix of fractions positive definite? By elimination: exactly if all pivots are. Without strict: positive semidefinite, that is, no pivot is
    negative, and where a pivot is 0 the rest of its row is 0"""
    A = [r[:] for r in M]
    for i in range(len(A)):
        k = (A[i][i] > 0) - (A[i][i] < 0)
        if k < 0 or k == 0 and (strict or any(A[i][j] for j in range(i, len(A)))):
            return False
        for r in range(i + 1, len(A)) if k else ():
            if A[r][i]:
                f = A[r][i] / A[i][i]
                A[r] = [x - f * y for x, y in zip(A[r], A[i])]
    return True


tr = lambda A: sum((A[i][i] for i in range(len(A))), F(0))
parts = lambda a, b, n: (range(2 * a), range(2 * a, 2 * (a + b)), range(2 * (a + b), n))


def circle(W, a, b):
    """S, G and L of Theorem 1 (b) for the covariance W of a whole pure state: the blocks between the parties with the signs of the circle A, B, C; the diagonal blocks; and 3 G - W"""
    q = [0 if i < 2 * a else 1 if i < 2 * (a + b) else 2 for i in range(len(W))]
    S = [[(0, v, -v)[(q[j] - q[i]) % 3] for j, v in enumerate(r)] for i, r in enumerate(W)]
    G0 = [[v if q[i] == q[j] else F(0) for j, v in enumerate(r)] for i, r in enumerate(W)]
    return S, G0, add(sc(3, G0), sc(-1, W))


def symmetric(W, a, b):
    """each step in the proofs of Theorem 1 (b) and (c) for the covariance W of a whole pure state. Returns S^2, and Z, E_A, E_B, E_C"""
    n, m = len(W), 2 * (a + b)
    assert mul(W, W) == sc(-1, I(n))
    g, P = block(W, range(m), range(m)), parts(a, b, n)
    Z, *E = formula(g, a)
    S, G0, L = circle(W, a, b)
    K = mul(S, S)
    M = add(I(n), sc(F(-1, 2), K))
    assert S == T(S) and L == sc(-1, T(L)) and det(M) == Z ** 2 and positive(M)
    square = [mul(T(block(W, x, x)), block(W, x, x)) for x in P]
    for x, e, q in zip(P, E, square):
        assert block(M, x, x) == sc(F(1, 2), add(I(len(x)), q)) and det(block(M, x, x)) == e ** 2
    way = {(i, j): mul(block(W, P[i], P[3 - i - j]), block(W, P[3 - i - j], P[j])) for i, j in itertools.permutations(range(3), 2)}
    assert all(block(M, P[i], P[j]) == sc(F(-1, 2), v) for (i, j), v in way.items())
    for u, v in ((F(3), F(1)), (F(2, 3), F(5, 7))):                          # the square with two numbers a and b
        Q = add(sc(u, G0), sc(-v, W))
        Q = mul(T(Q), Q)
        assert all(block(Q, x, x) == add(sc(v * v, I(len(x))), sc(u * u - 2 * u * v, q)) for x, q in zip(P, square)) and all(block(Q, P[i], P[j]) == sc(-u * v, w) for (i, j), w in way.items())
    assert mul(T(L), L) == add(sc(6, M), sc(-2, I(n))) == add(sc(4, I(n)), sc(-3, K))
    turned = [[v * (1 if i < 2 * a else -1) * (1 if j < 2 * a else -1) for j, v in enumerate(r)] for i, r in enumerate(g)]
    right = lambda l: det(add(sc(1 + l * l, I(m)), sc(F(3, 2) * l, add(turned, sc(-1, g))), sc(-3, mul(g, turned))))
    for l in (F(0), F(1, 3), F(1), F(-2), F(5, 2), F(7)):                     # (2), with the power of 4 + l^2 on the side where it is whole
        assert det(add(sc(l, I(n)), L)) * (l * l + 4) ** (a + b) == (l * l + 4) ** (n // 2 - a - b) * right(l)
    r = R2(0, 1)
    assert det(add(sc(r, I(n)), L)) == 6 ** (n // 2) * Z and det(add(I(m), sc(1 / r, add(g, sc(-1, turned))), sc(-1, mul(g, turned)))) == 2 ** m * Z
    return K, (Z, *E)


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


def pure(n, size, near=1):
    """the covariance of a random rational pure state of n modes. A small number near: the modes are almost without correlations"""
    S = sc(near, antisymmetric(2 * n, size))
    Q = mul(add(I(2 * n), S), inv(add(I(2 * n), sc(-1, S))))
    J = [[F((j == i + 1 and i % 2 == 0) - (i == j + 1 and j % 2 == 0)) for j in range(2 * n)] for i in range(2 * n)]
    return mul(Q, J, T(Q))


UPPER = F(2701, 10 ** 4)                                                     # the number in Theorem 2 (d)
BEST = float(UPPER)


def integral(W, a, b):
    """each step in the proof of Theorem 2, for the covariance W of a whole pure state. Returns the square of E_A E_B E_C / Z, and the sum of the three squares"""
    n = len(W)
    K, (Z, EA, EB, EC) = symmetric(W, a, b)
    P, (S, G0, _) = parts(a, b, n), circle(W, a, b)
    own = {k: i for i, p in enumerate(P) for k in p}
    M = add(I(n), sc(F(-1, 2), K))
    D = [[v if own[i] == own[j] else F(0) for j, v in enumerate(r)] for i, r in enumerate(M)]
    X = add(M, sc(-1, D))
    squares = crossed(W, a, b)
    s = sum(squares)
    assert 2 * fro(X) == s and [4 * fro(block(X, P[i], P[j])) for i, j in ((0, 1), (1, 2), (0, 2))] == squares
    for t in (F(1, 7), F(1, 2), F(1)):                                       # the trace under the integral (3), on the way from D to N
        V = mul(inv(add(D, sc(t, X))), X)
        assert tr(mul(V, V)) >= s / 2
    assert not tr(mul(inv(D), X)) and positive(add(I(n), sc(-1, M)), False)
    for u in (F(3, 4), F(5, 2)):                                             # part (d): the square with b = 1
        Q = add(sc(u, G0), sc(-1, W))
        assert mul(T(Q), Q) == add(I(n), sc(u * u - 2 * u, add(sc(2, D), sc(-1, I(n)))), sc(2 * u, X))
    one_to_the_other(D, X, W, G0)
    larger(D, X, float(s), 2 * math.log(EA * EB * EC / Z))
    assert tr(mul(block(W, P[0], P[1]), block(W, P[1], P[2]), block(W, P[2], P[0]))) == 0                     # the whole trace of the three products, as in the remark on insulators
    r2 = (EA * EB * EC / Z) ** 2
    assert r2 >= e_up(s / 4) and r2 <= e_low(4 * UPPER * s)                  # (a) and (d): 4 GM2 is the logarithm of r2
    # (c): twice the square of the largest norm, a fraction that is a little too large
    top = max(max(eigen([[float(v) for v in r] for r in mul(B, T(B))])[0]) for B in (block(W, x, y) for x, y in itertools.combinations(P, 2)))
    h2 = F(math.ceil(top * 10 ** 9) + 1, 10 ** 9)
    assert all(positive(add(sc(h2, I(len(x))), sc(-1, mul(block(W, x, y), T(block(W, x, y))))), False) for x, y in itertools.combinations(P, 2))
    assert positive(add(sc(4 * h2, I(n)), sc(-1, K)), False)
    weak = 2 * h2 < 1
    assert not weak or r2 <= e_low(s / 4 / (1 - 2 * h2) ** 2)
    return r2, s, weak


ROOT = 2 ** .5 - 1
psi = lambda v: v - math.log1p(v)
xi = lambda g: 2 * g * (1 - g) / (1 + g * g)                                 # also for negative numbers, for the positive eigenvalues


def above_(x):
    """the function y in the proof of Theorem 2 (d): the largest positive eigenvalue of E that the eigenvalue x of Delta allows"""
    g = ((1 + 4 * x) ** .5 - 1) / 2
    return 2 * x / (1 + g * g)


def one_to_the_other(D, X, W, G0):
    """the identity in the proof of Theorem 2 (d) that leads from the eigenvalues of E to those of Delta, with exact numbers. G0: the diagonal blocks of W"""
    n = len(D)
    for g in (F(1, 7), F(2, 5), F(-1, 3), F(-4, 5)):
        Q = add(sc(1 / g, G0), sc(-1, W))
        left = sc((1 + g * g) * (1 - 2 * g), add(X, sc(2 * g * (1 - g) / (1 + g * g), D)))
        assert left == add(sc(1 - 2 * g - g * g, add(X, sc(g - g * g, I(n)))), sc(g ** 3 * (1 - g), mul(T(Q), Q)))
        assert (1 + g * g) * (1 - 2 * g) > 0 and 1 - 2 * g - g * g > 0


def larger(D, X, s, value4):
    """the steps with eigenvalues in the proof of Theorem 2 (d), in double precision. D, X: the diagonal blocks and the rest. s: the sum. value4: four times GM2"""
    fl, tol = (lambda A: [[float(v) for v in r] for r in A]), 1e-9
    root = apply(lambda v: v ** -.5, fl(D))
    e, d = (sorted(eigen(M)[0]) for M in (mul(root, fl(X), root), fl(X)))
    m, p, m1, p1 = [-x for x in e if x < -1e-7], [x for x in e[::-1] if x > 1e-7], [-x for x in d if x < -1e-7], [x for x in d[::-1] if x > 1e-7]
    assert len(m) == len(m1) and len(p) == len(p1) and abs(sum(e)) < tol and abs(sum(d)) < tol
    assert abs(sum(map(psi, e)) - value4) < tol * (1 + value4) and abs(sum(x * x for x in d) - s / 2) < tol * (1 + s)                                            # (4)
    total = 0.
    for x, y in zip(m, m1):
        assert x <= ROOT + 1e-7
        lo, hi = 0., ROOT                                                   # the number g with xi(g) = x
        for _ in range(60):
            lo, hi = ((lo + hi) / 2, hi) if xi((lo + hi) / 2) < x else (lo, (lo + hi) / 2)
        assert y >= lo - lo * lo - 1e-7
        part = psi(-x) + 2 * psi(above_(y / 2)) - 12 * BEST * y * y
        assert part <= 1e-9
        total += part
    assert all(x <= above_(y) + 1e-7 and y <= .5 + tol for x, y in zip(p, p1))
    low, high = [-x for x in d if x < 0], [x for x in d[::-1] if x > 0]     # all of them: to leave out the smallest ones would be an error of their size
    assert all(sum(high[:2 * l]) >= sum(low[:l]) - tol for l in range(1, len(low) + 1))
    assert value4 - 4 * BEST * s <= total + 1e-7


def quotient(parts_=20000):
    """(4a): the largest quotient over equal parts from 0.05 on, with 40 digits, so that no rounding can matter; a bound for the rest; and the largest value that was met.
    The function H is convex: the slope of y falls from 2"""
    num, mu = (lambda g: psi(-xi(g)) + 2 * psi(above_((g - g * g) / 2))), (lambda g: 12 * (g - g * g) ** 2)
    with decimal.localcontext() as c:
        c.prec = 40
        Dec = decimal.Decimal
        ln = lambda v: v - (1 + v).ln()                                     # psi
        up = lambda x: 2 * x / (1 + (((1 + 4 * x).sqrt() - 1) / 2) ** 2)     # the function y
        a, b = Dec(1) / 20, Dec(2).sqrt() - 1
        at = [a + (b - a) * k / parts_ for k in range(parts_ + 1)]
        N, M = [ln(-2 * g * (1 - g) / (1 + g * g)) + 2 * ln(up((g - g * g) / 2)) for g in at], [12 * (g - g * g) ** 2 for g in at]
        assert all(x < y for x, y in zip(N, N[1:])) and all(x < y for x, y in zip(M, M[1:])) and abs(float(N[9]) - num(float(at[9]))) < 1e-12
        worst, met = max(y / x for x, y in zip(M, N[1:])), max(y / x for x, y in zip(M, N))
        assert Dec('0.27005') < worst < Dec('0.27006') < Dec(UPPER.numerator) / UPPER.denominator
    worst, met, small = float(worst), float(met), (1 + 2 / (1 - xi(.05))) / 12
    assert small < .2675 and all(num(g) / mu(g) < small for g in (k / 1000 for k in range(1, 51)))
    slope = [(above_(x + 1e-6) - above_(x)) / 1e-6 for x in (k / 400 for k in range(201))]
    assert slope[0] < 2 and all(x >= y - 1e-8 for x, y in zip(slope, slope[1:])) and 16 * UPPER > 4
    return worst, met


def family():
    """the states in the proof of (c), with alpha = 1 - 4 epsilon: where the steps of the proof of (d) up to (4a) are equalities, and the largest quotient"""
    fl = lambda A: [[float(v) for v in r] for r in A]
    for m, tight in ((F(354, 100), True), (F(449, 100), True), (F(43, 5), False)):
        v = corner(m)
        al = float(v[0] ** 2 - v[1] ** 2)
        K, _ = symmetric(majorana({b: G(x) for b, x in zip(('000', '011', '101', '110'), v)}, 3), 1, 1)
        M = fl(add(I(6), sc(F(-1, 2), K)))
        D = [[x if i // 2 == j // 2 else 0. for j, x in enumerate(r)] for i, r in enumerate(M)]
        X = [[x - y for x, y in zip(r, q)] for r, q in zip(M, D)]
        root = apply(lambda x: x ** -.5, D)
        e, d = sorted(eigen(mul(root, X, root))[0]), sorted(eigen(X)[0])
        assert abs(e[0] + xi(al)) < 1e-9 and abs(d[0] + al - al * al) < 1e-9 and all(abs(x - (al - al * al) / 2) < 1e-9 for x in d if x > 1e-9)            # the positive ones are as even as they can be
        g = al if al <= ROOT else (1 - al) / (1 + al)                     # the smaller one of the two numbers with the same xi
        assert abs(xi(g) - xi(al)) < 1e-12 and (abs(-d[0] - (g - g * g)) < 1e-9) == tight == (al <= ROOT)
    f = lambda a: .5 * math.log((1 + a * a) ** 3 / (1 + 4 * a ** 3 + 3 * a ** 4)) / (6 * a * a * (1 - a) ** 2)
    assert f(.169) > .2660205 and round(f(.169), 7) == .2660205 and .2660206 < max(f(k / 10 ** 5) for k in range(10 ** 4, 3 * 10 ** 4)) < .2660207
    assert all(f(x / 1000) < f((x + 1) / 1000) for x in range(1, 169))                                                            # it grows from 1/16 on


def quadrature(W, a, b, steps_=64):
    """both sides of (3) in double precision: the integral by Simpson's rule"""
    K, (Z, EA, EB, EC) = symmetric(W, a, b)
    n = len(W)
    own = {k: i for i, p in enumerate(parts(a, b, n)) for k in p}
    M = [[float(v) for v in r] for r in add(I(n), sc(F(-1, 2), K))]
    X = [[0. if own[i] == own[j] else v for j, v in enumerate(r)] for i, r in enumerate(M)]
    def under(t):
        V = mul(inv([[v - (1 - t) * x for v, x in zip(r, q)] for r, q in zip(M, X)]), X)
        return (1 - t) * sum(V[i][j] * V[j][i] for i in range(n) for j in range(n))
    simpson = lambda f: sum((1 if k in (0, steps_) else 4 if k % 2 else 2) * f(k / steps_) for k in range(steps_ + 1)) / 3 / steps_
    return 2 * math.log(EA * EB * EC / Z), simpson(under)


def steps(W, a, b):
    """each step in the older proof of Theorem 2 (a) and (b), the one in Lean, with its numbers (1) to (6a): lean/README.md. W: the covariance of a whole pure
    state. Returns E_A E_B E_C / Z and the right side of (a)"""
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
    """a state in the proof of part (c), with rational amplitudes: x^2 + 3 y^2 = 1 with x = (m^2 - 3) / (m^2 + 3) and y = 2 m / (m^2 + 3)"""
    d = F(m * m + 3)
    return [(m * m - 3) / d] + [2 * m / d] * 3


def closed(p):
    """the sum of the three squares for three single modes, from the four probabilities"""
    return 32 * sum((p[i] - p[j]) ** 2 * math.prod(p[k] for k in range(4) if k not in (i, j)) for i in range(4) for j in range(i))


def theorem_2():
    p = weak = 0
    for (a, b, c), size, near in [((1, 1, 1), k, F(1)) for k in (1, 3, 6, 9)] + [((1, 1, 1), 3, F(1, k)) for k in (3, 20, 400)] + [((1, 2, 1), 3, F(1)), ((2, 1, 1), 1, F(1, 9)), ((1, 1, 2), 6, F(1)), ((1, 3, 1), 3, F(1)), ((2, 2, 2), 3, F(1)), ((2, 1, 3), 3, F(1, 5))]:
        W = pure(a + b + c, size, near)
        r2, w, k = integral(W, a, b)
        assert 1 < r2 <= F(125, 81) ** (2 * min(a, b, c)) and w > 0
        p, weak = p + 1, weak + k
        if p in (2, 5):
            x, y = quadrature(W, a, b)
            assert abs(x - y) < 1e-7 * (1 + x)
    assert weak > 2
    worst, met = quotient()
    family()
    old = 0                                                               # the older proof, the one in Lean
    for (a, b, c) in [(1, 1, 1)] * 12 + [(1, 2, 1)] * 3 + [(2, 1, 1)] * 3 + [(1, 1, 2)] * 3 + [(1, 1, 3)] * 2 + [(2, 2, 1)]:
        r, w = steps(pure(a + b + c, rnd.choice((1, 3, 6))), a, b)
        assert 1 < r <= F(125, 81) ** min(a, b, c) and w > 0
        old += 1
    z = 0
    for (a, b, c), pairs in PAIRS:                                        # part (b): built from pairs
        M = built(pairs, (a, b, c))
        assert steps(M, a, b) == (1, 0) and (a + b + c > 4 or integral(M, a, b)[:2] == (1, 0))
        z += 1
    # part (c), and states of three single modes from their amplitudes
    near, t = [], 0
    for m in (6, 10, 100, 1000, 10 ** 4):
        v = corner(m)
        r, w = steps(majorana({b: G(x) for b, x in zip(('000', '011', '101', '110'), v)}, 3), 1, 1)
        Z, EA, EB, EC = quantities([x * x for x in v])
        assert r == EA * EB * EC / Z
        al = v[0] ** 2 - v[1] ** 2                                         # the local parity p0 + p1 - p2 - p3
        assert r == (1 + al ** 2) ** 3 / (1 + 4 * al ** 3 + 3 * al ** 4)
        assert w == closed([x * x for x in v]) == 6 * (al * (1 - al)) ** 2 and r - 1 == (al * (1 - al)) ** 2 * (3 + 2 * al + al ** 2) / (1 + 4 * al ** 3 + 3 * al ** 4)
        near.append(8 * (r - 1) / w)                                      # 16 GM2 = 8 log r is at most 8 (r - 1)
        assert near[-1] == F(4, 3) * (3 + 2 * al + al ** 2) / (1 + 4 * al ** 3 + 3 * al ** 4)
    assert 1 < near[-1] < 1 + F(1, 10 ** 6) and near == sorted(near, reverse=True)
    Z, *E = by_states({('0', '1', '01'): G(1), ('1', '0', '10'): G(2)}, 1, 1, 2)     # the second warning: not Gaussian. The square of the norm is 5
    assert F(Z, 5 ** 4) == F(1 + 256, 625) and [F(e, 25) for e in E] == [F(17, 25)] * 3 and math.prod(E) / Z * F(5 ** 4, 5 ** 6) == F(4913, 6425)
    for v in [(1, 2, 2, 4), (1, 1, 1, 1), (2, 3, 6, 0), (1, 4, 8, 0), (2, 4, 5, 6), (1, 2, 8, 10), (1, 1, 3, 5), (4, 4, 7, 0), (2, 2, 4, 5)]:
        k = math.isqrt(sum(x * x for x in v))
        if k * k == sum(x * x for x in v):
            r, w = steps(majorana({b: G(F(x, k)) for b, x in zip(('000', '011', '101', '110'), v)}, 3), 1, 1)
            Z, EA, EB, EC = quantities([F(x * x, k * k) for x in v])
            assert r == EA * EB * EC / Z and (r == 1) == (w == 0) and w == closed([F(x * x, k * k) for x in v])
            t += 1
    return 'the proof on the page, on %d random rational pure states with up to six modes, %d of them with weak correlations: the blocks beside the diagonal, the sum as the trace of the square, the square in the proof of (d) and the identity that leads from one list of eigenvalues to the other, the trace under the integral at three places, and the bounds (a), (c) and (d), with fractions above and below the values of the exponential function; that the whole trace of the three products is 0; in double precision the steps of (d) with eigenvalues, and the quotient (4a) with 40 digits: at most %.7f over 20,000 parts, and %.5f is its largest value; the family of (c), where the steps up to (4a) are equalities; for two states both sides of (3). The older proof, the one in Lean: every step, on %d random rational pure states with up to five modes. %d states that are built from pairs, in random rational frames: the quotient is exactly 1 and the three products are 0. %d states of three single modes from their amplitudes, with the closed form of the sum. Five states of part (c): for the small weight %s the quotient of the two sides is at most %s. The critical ring: in double precision with up to %d modes, and with three modes in fractions' % (p, weak, worst, met, old, z, t, '4/10^8', '1 + 1/10^6', 3 * critical()[-1][0])


PAIRS = [((1, 1, 1), [(0, 2), (1, 4), (3, 5)]), ((2, 1, 1), [(0, 4), (1, 6), (2, 7), (3, 5)]), ((2, 2, 1), [(0, 4), (1, 5), (2, 8), (3, 6), (7, 9)]), ((1, 2, 1), [(0, 2), (1, 3), (4, 6), (5, 7)]), ((2, 2, 2), [(0, 4), (1, 5), (2, 8), (3, 9), (6, 10), (7, 11)])]


def picture():
    """the three states of Figure 1: the four probabilities, the square of the quotient of the two volumes, which is Z / (E_A E_B E_C), and the three purities, in exact fractions"""
    q = lambda v: [v.numerator, v.denominator]
    out = []
    for p in ([F(1, 2), F(1, 2), F(0), F(0)], [F(1, 2), F(1, 4), F(3, 16), F(1, 16)], [F(0), F(1, 3), F(1, 3), F(1, 3)]):
        Z, *E = quantities(p)
        out.append(dict(p=[q(v) for v in p], ratio=q(Z / math.prod(E)), E=[q(e) for e in E]))
    return out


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
            assert 1 / r >= e_up(t / 2)                                    # part (c): 4 GM2 >= Tr (P - P^2), and the quotient is e to the power 2 GM2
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
    least = 9.
    for (a, b, c), size, close in [((1, 1, 1), 3, 1), ((1, 1, 1), 6, 1), ((1, 1, 1), 3, F(1, 50)), ((1, 2, 1), 3, 1), ((1, 1, 2), 6, 1), ((1, 2, 1), 6, F(1, 20)), ((2, 1, 1), 3, 1), ((1, 1, 2), 3, 1), ((2, 2, 2), 3, 1), ((1, 3, 2), 3, F(1, 9))]:             # part (c)
        W = mixed(a, b, c, size, close)
        t = sharp(W, a, b)
        Z, *E = formula(block(W, range(2 * (a + b)), range(2 * (a + b))), a)
        if t:
            least = min(least, math.log1p(float(math.prod(E) / Z - 1)) / 2 / float(t))
    p = F(10 ** 6 - 1, 10 ** 6)                                           # for W = 0 and an eigenvalue p of P near 1 the two sides agree: 1/4 is the best number
    assert all(min(v, 1 - v) ** 2 <= F(4, 3) * (v ** 2 - v ** 4) for v in (F(i, 60) for i in range(61)))                          # the remark in section 6
    assert least >= .25 and 1 < math.log1p(float((1 + p) / (1 + p * p) - 1)) / 2 / float((p - p * p) / 4) < 1 + 1e-5
    return '%d random rational covariances with A maximally mixed: both parts of (12), the second by principal minors, a ratio below 1 whenever A and B are correlated, the bound of (b), and that the sum of the three squares is 2 Tr(P - P^2). %d more at and near the state that reaches it: none passes the bound, and the four at it come within 1e-15. Part (c): the bound for %d of these, and each step of the proof on ten random rational pure states with up to six modes, near and far from a projector P; the least quotient of GM2 and the trace was %.4f' % (k, near, peer, least)


# polynomials in four variables: {exponents: coefficient}
def mixed(a, b, c, size=3, near=1):
    """the covariance of a random rational pure state in which party A is maximally mixed: pairs that join each operator of A with one of B or C, then a rotation of B and C together"""
    k, m = 2 * a, 2 * (b + c)
    order = rnd.sample(range(m), m)
    W = [[F(0)] * (k + m) for _ in range(k + m)]
    for i, j in [(i, k + order[i]) for i in range(k)] + [(k + order[i], k + order[i + 1]) for i in range(k, m, 2)]:
        W[i][j], W[j][i] = F(1), F(-1)
    S = sc(near, antisymmetric(m, size))
    Q = mul(add(I(m), S), inv(add(I(m), sc(-1, S))))
    O = [[Q[i - k][j - k] if min(i, j) >= k else F(int(i == j)) for j in range(k + m)] for i in range(k + m)]
    return mul(O, W, T(O))


def sharp(W, a, b):
    """each step in the proof of Proposition 4 (c). Returns the trace of P - P^2"""
    n, half = len(W), F(1, 2)
    K, (Z, *E) = symmetric(W, a, b)
    A, B, C = parts(a, b, n)
    R, one = [*B, *C], I(2 * a)
    M, Y, S = add(I(n), sc(-half, K)), block(W, A, B), block(W, A, C)
    P = mul(Y, T(Y))
    x = add(P, sc(-1, mul(P, P)))
    assert not any(v for r in block(W, A, A) for v in r) and block(M, A, A) == sc(half, one) and mul(S, T(S)) == add(one, sc(-1, P))
    f, g = mul(S, block(W, C, B)), mul(Y, block(W, B, C))
    row = [p + q for p, q in zip(f, g)]
    assert f == sc(-1, mul(Y, block(W, B, B))) and block(M, A, R) == sc(-half, row) and mul(row, T(row)) == x
    v = T(Y) + sc(-1, T(S))                                                # a column with two parts
    noise = [[F(0)] * len(R) for _ in R]
    for k, q in ((0, block(W, B, C)), (len(B), block(W, C, B))):
        for i, r in enumerate(mul(q, T(q))):
            for j, u in enumerate(r):
                noise[k + i][k + j] = half * u
    assert mul(T(v), v) == one and add(block(M, R, R), noise) == add(I(len(R)), sc(-half, mul(v, T(v))))
    d = lambda k: det(block(M, k, k))
    plus, minus = (det(add(one, sc(F(e, 2), x))) for e in (1, -1))
    assert det(add(one, sc(-half, P))) * det(add(one, P)) == plus and d(A) * d(R) / det(M) >= 1 / minus and d(B) * d(C) / d(R) >= plus         # I_1 and I_2
    r4 = (math.prod(E) / Z) ** 2                                           # 4 GM2 is the logarithm of r4
    assert r4 >= plus / minus >= e_up(tr(x)) and 2 * tr(x) == sum(crossed(W, a, b))
    return tr(x)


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


def ellipsoid(r):
    """Theorem 5 (c) for rational amplitudes r: the squares of C_AB, C_BC, C_CA, their product, and the same with u and v exchanged"""
    p = [x * x for x in r]
    E = quantities(p)[1:]
    u, v = ([r[j] * r[k] + e * r[0] * r[i] for i, j, k in ((1, 2, 3), (2, 1, 3), (3, 1, 2))] for e in (-1, 1))
    out = []
    for x, y in ((u, v), (v, u)):
        out.append(([4 * x[i] ** 2 * y[j] ** 2 / (E[i] * E[j]) for i, j in ((0, 1), (1, 2), (2, 0))], 8 * math.prod(x) * math.prod(y) / math.prod(E)))
    return E, out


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
    # part (c): both sides as polynomials in the roots r0, r1, r2, r3, and the bound for the purities
    R4 = [lin(*[int(i == k) for k in range(4)]) for i in range(4)]
    P4 = [pmul(x, x) for x in R4]
    Z, *E = quantities(P4, pmul, padd, psc)
    u, v = ([padd(pmul(R4[j], R4[k_]), psc(e, pmul(R4[0], R4[i]))) for i, j, k_ in ((1, 2, 3), (2, 1, 3), (3, 1, 2))] for e in (-1, 1))
    sq = lambda a: pmul(a, a)
    many = lambda *a: a[0] if len(a) == 1 else pmul(a[0], many(*a[1:]))
    s4 = padd(*P4)
    assert padd(many(*E), *[psc(-4, many(sq(u[i]), sq(v[j]), E[l])) for i, j, l in ((0, 1, 2), (1, 2, 0), (2, 0, 1))], psc(16, many(*u, *v))) == many(s4, s4, Z)
    assert all(e == padd(*map(sq, P4), sq(a), sq(b)) for e, a, b in zip(E, u, v)) and all(padd(sq(a), sq(b)) == psc(2, padd(pmul(P4[0], P4[i]), pmul(P4[j], P4[l]))) for a, b, (i, j, l) in zip(u, v, ((1, 2, 3), (2, 1, 3), (3, 1, 2))))
    clouds = 0
    for r in [(1, 2, 2, 4), (2, 3, 6, 0), (1, 4, 8, 0), (2, 4, 5, 6), (1, 1, 3, 5), (1, 1, 1, 1), (0, 3, 4, 0)]:
        root = math.isqrt(sum(x * x for x in r))
        assert root ** 2 == sum(x * x for x in r)
        r = [F(x, root) for x in r]
        W = majorana({b: G(x) for b, x in zip(('000', '011', '101', '110'), r)}, 3)
        K, (Z, *E) = symmetric(W, 1, 1)
        e, two = ellipsoid(r)
        assert list(e) == E and all(1 - sum(c) + 2 * m == Z / math.prod(E) and max(c) < 1 for c, m in two)
        M = add(I(6), sc(F(-1, 2), K))                                     # two triples: the operators of even and of odd number
        assert not any(M[i][j] for i in range(6) for j in range(6) if (i - j) % 2) and [M[i][i] for i in range(6)] == [e[i // 2] for i in range(6)]
        found = []
        for k_ in (0, 1):
            x, y, z = M[k_][2 + k_], M[2 + k_][4 + k_], M[4 + k_][k_]
            found.append(([x * x / (e[0] * e[1]), y * y / (e[1] * e[2]), z * z / (e[2] * e[0])], x * y * z / math.prod(e)))
        assert found in (two, two[::-1])
        clouds += 1
    return 'the identity for the lower bound, expanded with integers: %d monomials on each side; the polynomial for the upper bound: %d monomials, every coefficient positive, the smallest %d, and it vanishes exactly in the centres of the faces; in the same chart the first polynomial has positive coefficients too, and it vanishes exactly on the edges and in the centre; %d states with rational amplitudes: Z and the purities equal the contraction of the state vector; the heights of the passes and of the other saddles, and the two facts about g, exactly in numbers x + y times the root of 2; on 2,000 points of the sphere of part (b) the least amount is not below the bound; part (c): both sides of the identity as polynomials in the four roots, and for %d states with rational amplitudes that the six random numbers of Theorem 1 (c) fall into two triples with the two matrices of the text, up to the signs of the numbers' % (len(left), len(high), min(high.values()), k, clouds)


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
        near = F(70, 169)                                                # just below the tangent of pi/8, which is the root of 2 minus 1
        assert (1 + near) ** 2 < 2 < (1 + near + F(1, 10 ** 4)) ** 2
        K = sc(near * rnd.choice((F(1), F(1), F(1, 2))) / m, K)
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


def pairs_apart(W, M, a, b):
    """the inequality in the proof of Theorem 8 (b) for the product through each of the three parties. W: a pure state, M: one that is built from pairs. In double precision"""
    P, fl = parts(a, b, len(W)), (lambda A: [[float(v) for v in r] for r in A])
    W, M = fl(W), fl(M)
    D = add(W, sc(-1, M))
    onto = lambda x, y: apply(lambda v: float(v > 1e-9), mul(block(M, x, y), T(block(M, x, y))))
    rest = lambda Q: add(I(len(Q)), sc(-1, Q))
    for m in range(3):
        A, B, C = P[m], P[(m + 1) % 3], P[(m + 2) % 3]
        left, right = block(D, B, A), block(D, A, C)
        bound = fro(mul(rest(onto(B, A)), left)) + fro(mul(right, rest(onto(C, A)))) + 2 * fro(mul(onto(B, A), left, rest(onto(A, B)))) + 2 * fro(mul(onto(A, B), right, onto(C, A)))
        assert fro(mul(block(W, B, A), block(W, A, C))) <= bound + 1e-9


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


def logdet(A):
    """log |det A| in double precision, by elimination with a change of rows"""
    A, d, n = [r[:] for r in A], 0., len(A)
    for i in range(n):
        p = max(range(i, n), key=lambda r: abs(A[r][i]))
        A[i], A[p] = A[p], A[i]
        d += math.log(abs(A[i][i]))
        for r in range(i + 1, n):
            f = A[r][i] / A[i][i]
            if f:
                A[r][i:] = [x - f * y for x, y in zip(A[r][i:], A[i][i:])]
    return d


def three_copies(M, a, b):
    """two ninths of the left side of (23) in double precision: the upper bound of GM2 from three copies"""
    P, t = parts(a, b, len(M)), math.sqrt(3)
    one = lambda k, sgn: [[(i == j) - t * sgn(i) * M[i][j] for j in k] for i in k]
    left = sum(logdet(one(k, lambda i: 1)) for k in P) - len(M) * math.log(2) - 2 * (logdet(one(range(2 * (a + b)), lambda i: 1 if i < 2 * a else -1)) - 2 * (a + b) * math.log(2))
    return 2 / 9 * left


def critical():
    """the critical Majorana ring with 3m modes, cut into three equal intervals. Conformal field theory: GM2 tends to (c/4) log 2 with c = 1/2"""
    out = []
    for m in (1, 2, 4, 8, 16, 32, 64):
        M = [[0. if (j - k) % 2 == 0 else 1 / (3 * m * math.sin(math.pi * (j - k) / (6 * m))) for k in range(6 * m)] for j in range(6 * m)]
        assert max(abs(math.fsum(M[0][k] * M[j][k] for k in range(6 * m)) - (j == 0)) for j in range(6 * m)) < 1e-12          # the state is pure; the ring looks the same from each place
        g, s = value(M, m, m)
        assert s / 16 <= g <= BEST * s
        out.append([m, s, g])
        assert m not in THREE or abs(three_copies(M, m, m) - THREE[m]) < 5e-4
    M = [[F(0) if (j - k) % 2 == 0 else (1 if j > k else -1) * {1: F(2, 3), 3: F(1, 3), 5: F(2, 3)}[abs(j - k)] for k in range(6)] for j in range(6)]          # m = 1 has rational entries
    r, w = steps(M, 1, 1)
    assert w == F(8, 27) and abs(out[0][1] - 8 / 27) < 1e-14 and abs(out[0][2] - .5 * math.log(r)) < 1e-14
    left = [math.log(2) / 8 - g for _, _, g in out]
    assert all(1.96 < p / q < 2 for p, q in zip(left[3:], left[4:])) and abs(2 * out[-1][2] - out[-2][2] - math.log(2) / 8) < 1.1e-5 and out[-1][1] - out[-2][1] < .001
    limit = 36 * sum(k ** -3 for k in range(1, 10 ** 5)) / math.pi ** 4       # 36 zeta(3) / pi^4
    gap = [limit - s for _, s, _ in out]
    assert gap == sorted(gap, reverse=True) and 0 < gap[-1] < 4e-4 and abs(limit - .44425) < 1e-5 and abs(math.log(2) / 8 / limit - .1950) < 1e-4
    return out


THREE = {1: .0766, 8: .3194, 64: .6131}                                    # the numbers in the remark after Theorem 9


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
        assert 2 * sum(crossed(W, a, b)) <= 3 * fro(D)                     # part (b), exactly
        pairs_apart(W, M, a, b)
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
        assert abs(s - 32 * m * (1 - 2 * eps) * eps ** 2) < 1e-12 and abs(g / (2 * m * eps ** 2) - 1) < 8 * eps and abs(2 * math.sqrt((1 - 2 * eps) * eps) / (g / m) ** .25 - 2 ** .75) < 4 * eps
        if m < 8:                                                           # the state that the proof constructs is not nearer than the bound of (c)
            assert construct(W, m, m, m)[1] >= 2 * math.sqrt((1 - 2 * eps) * eps) * (4 * m) ** .25 - 1e-9
    for m in (4, 10):
        eps = 1 / m
        M, N = near_pairs(((1 - eps) / 2, (1 - eps) / 2, eps), m), near_pairs((.5, .5, 0.), m)
        D = [[p - q for p, q in zip(r, t_)] for r, t_ in zip(M, N)]
        DD = [[math.fsum(map(float.__mul__, r, c)) for c in zip(*D)] for r in zip(*D)]
        four = sum(v * v for r in DD for v in r) ** .25
        assert abs(four - (64 * eps) ** .25) < 1e-12 and value(M, m, m)[0] >= (1 - eps) ** 2 / 2 and (m > 4 or abs(max(eigen(DD)[0]) - 4 * eps) < 1e-12)
    return 'in double precision, on %d random states with up to six modes, near and far from states that are built from pairs: (18), (19), (20), (21) and every other inequality of the proof, and that it ends at a state that is built from pairs; for %d of them the number in (a) is less than 2. The largest distance was %.2f times the fourth root of GM2. Part (b), as Sigma <= 3/2 |Delta|^2 and as the inequality for the product through each party, on %d states. Part (c) and the example of copies, with up to ten copies of one particle' % (done, small, worst, whole_)


def third_moment(psi, n, b):
    """Tr of the third power of the fermionic partial transpose, by the definition: the reduced state as a sum of products of Majorana operators of the first n
    modes, and a factor i for each operator of the last b of them. psi: {bits of all modes: number}"""
    def act(j, v):
        m, out = j // 2, defaultdict(lambda: G(0))
        for k, u in v.items():
            out[k[:m] + str(1 - int(k[m])) + k[m + 1:]] += u * (-1) ** k[:m].count('1') * (G(0, -1 if k[m] == '1' else 1) if j % 2 else 1)
        return out
    R, unit = {}, [G(1), G(0, 1), G(-1), G(0, -1)]
    for K in subsets(range(2 * n)):
        if len(K) % 2 == 0:
            v = psi
            for j in reversed(K):
                v = act(j, v)
            m = sum((x.conj() * v[k] for k, x in psi.items() if k in v), G(0))                                             # the mean of c_K
            if m:
                R[K] = m.conj() * unit[sum(j >= 2 * (n - b) for j in K) % 4]
    swap = lambda K, L: (-1) ** sum(k > l for k in K for l in L)
    total = G(0)
    for K, x in R.items():
        for L, y in R.items():
            M = tuple(sorted(set(K) ^ set(L)))
            if M in R:
                total += x * y * R[M] * (swap(K, L) * swap(M, M))
    return whole(total) / F(4) ** n


def cubes(psi, sizes):
    """Tr of the third power of the reduced state of each party, and of the ordinary partial transpose of A and B. psi[(x, y, z)]: the contents of the parties"""
    def power(rho):
        rows = defaultdict(dict)
        for (i, j), v in rho.items():
            if v:
                rows[i][j] = v
        return whole(sum((v * w * rho.get((k, i), G(0)) for i in rows for j, v in rows[i].items() for k, w in rows.get(j, {}).items()), G(0)))
    r = [defaultdict(lambda: G(0)) for _ in range(4)]
    for (x, y, z), u in psi.items():
        for (x2, y2, z2), v in psi.items():
            w = u * v.conj()
            if (y, z) == (y2, z2):
                r[0][x, x2] += w
            if (x, z) == (x2, z2):
                r[1][y, y2] += w
            if (x, y) == (x2, y2):
                r[2][z, z2] += w
            if z == z2:
                r[3][(x, y2), (x2, y)] += w
    return list(map(power, r))


def moment(W, a, b):
    """p3 from the determinant with the root of 3 in the proof of Theorem 9 (a), and the product of the three traces by (24). Checks (22) with its sign, (23) and the first
    brackets of (25) for the covariance W of a whole pure state. Returns p3, the product, and the sum of the three squares"""
    n, m = len(W), 2 * (a + b)
    A, B, C = parts(a, b, n)
    root, rational = R3(0, 1), lambda v: v if not isinstance(v, R3) else v.x if not v.y else 1 / F(0)
    tau = [[(1 if i < 2 * a else -1) * v for v in r] for i, r in enumerate(block(W, range(m), range(m)))]
    p3 = rational(det(add(I(m), sc(-root, tau)))) / F(2) ** m
    cube = [rational(det(add(I(len(k)), sc(-root, block(W, k, k))))) / F(2) ** len(k) for k in (A, B, C)]
    K, (Z, *E) = symmetric(W, a, b)
    N, half = add(I(n), sc(F(-3, 4), K)), sc(F(1, 2), circle(W, a, b)[2])
    assert det(half) == p3 ** 2 and det(N) == p3 ** 4 and all(det(block(N, k, k)) == c ** 2 for k, c in zip((A, B, C), cube))                # (22), and (24) for the parties
    parity, whole_ = (pfaffians(X)(tuple(range(n))) for X in (W, half))
    assert abs(parity) == 1 and parity * whole_ == p3
    product, squares = math.prod(cube), sum(crossed(W, a, b))
    assert p3 ** 2 <= product and (product ** 4 * Z ** 9 >= p3 ** 8 * math.prod(E) ** 9)                                # (b), and (23): 9/2 GM2 = 9/4 log(E_A E_B E_C / Z)
    Q, own = K, [block(K, k, k) for k in (A, B, C)]
    R = own
    for k in (2, 3, 4):                                                     # the brackets of (25)
        Q, R = mul(Q, K), [mul(x, y) for x, y in zip(R, own)]
        bracket = tr(Q) - sum(map(tr, R))
        assert bracket >= 0 and (k > 2 or bracket == 2 * squares)
    return p3, product, squares


def theorem_9():
    k = 0
    for (a, b, c), N in [((1, 1, 1), 1), ((1, 1, 1), 2), ((2, 1, 1), 2), ((1, 2, 1), 2), ((1, 1, 2), 1), ((1, 2, 1), 3)]:                # from the definition: Slater determinants
        psi = slater([r[:N] for r in unitary(a + b + c)], a, b, c)
        flat = {x + y + z: v for (x, y, z), v in psi.items()}
        W = majorana(flat, a + b + c)
        p3, product, _ = moment(W, a, b)
        assert third_moment(flat, a + b, b) == p3 and math.prod(cubes(psi, (a, b, c))[:3]) == product
        k += 1
    t = 0
    for r in [(1, 2, 2, 4), (2, 3, 6, 0), (2, 4, 5, 6), (1, 1, 3, 5), (1, 1, 1, 1), (0, 3, 4, 0), (4, 4, 7, 0)]:                         # part (c): three single modes
        root = math.isqrt(sum(x * x for x in r))
        r = [F(x, root) for x in r]
        psi = {b: G(x) for b, x in zip(('000', '011', '101', '110'), r) if x}
        p3, product, w = moment(majorana(psi, 3), 1, 1)
        assert third_moment(psi, 2, 1) == p3 == (3 * sum(x ** 4 for x in r) - 1) / 2 and (p3 ** 2 == product) == (w == 0)
        t += 1
    z = 0
    for (a, b, c), pairs in PAIRS:                                        # equality
        if a + b + c < 5:
            p3, product, w = moment(built(pairs, (a, b, c)), a, b)
            assert p3 ** 2 == product and w == 0
            z += 1
    g = 0
    for (a, b, c), size, near in [((1, 1, 1), 3, F(1)), ((1, 1, 1), 6, F(1)), ((1, 1, 1), 3, F(1, 400)), ((1, 2, 1), 3, F(1)), ((2, 1, 1), 6, F(1)), ((1, 1, 2), 3, F(1)), ((1, 1, 3), 3, F(1)), ((2, 2, 1), 3, F(1))]:
        W = pure(a + b + c, size, near)
        p3, product, w = moment(W, a, b)
        assert w > 0 and product > p3 ** 2
        if near < 1:                                                        # the numbers 9/2 and 9/32 are the best ones: for weak correlations all three parts are equal
            assert 1 < float((product / p3 ** 2 - 1) / w) * 32 / 9 < 1 + 1e-3
        g += 1
    w3 = {('0', '1', '1'): G(1), ('1', '0', '1'): G(1), ('1', '1', '0'): G(1)}                                           # three times the norm of the state of Theorem 3 (b)
    *own, spins = [v / 27 for v in cubes(w3, (1, 1, 1))]
    assert spins == F(2, 9) and own == [F(1, 3)] * 3 and spins ** 2 > math.prod(own) and third_moment({''.join(x): v for x, v in w3.items()}, 2, 1) == 0
    return 'from the definition, with the state vector: the third moment and the three traces for %d random rational Slater determinants with up to four modes, and for %d states of three single modes with the closed form of part (c); on these, on %d random rational pure states and on %d states that are built from pairs: the three formulas in (22), the first one with its sign, (24) for the parties, the inequality (23) in whole powers, and the first three brackets of (25); equality exactly where the three products are 0. That for spins the third moment is 2/9 in the state of Theorem 3 (b)' % (k, t, g, z)



def signed_copies(q):
    """the matrices J_X on the N = 2^(q-1) copies, as maps copy -> (copy, sign), and the matrices gamma_X = g J_X"""
    N, J = 2 ** (q - 1), []
    for i in range(q - 1):
        J.append([(S ^ (1 << i), (-1) ** bin(S & ((1 << i) - 1)).count('1') * (-1 if S >> i & 1 else 1)) for S in range(N)])
    J.append([(S, 1) for S in range(N)])
    gamma = []
    for m in J:
        M = [[F(0)] * N for _ in range(N)]
        for S, (t, s) in enumerate(m):
            M[t][S] = F(s * (-1) ** bin(t).count('1'))
        gamma.append(M)
    for x in range(q):
        assert gamma[x] == T(gamma[x]) and mul(gamma[x], gamma[x]) == I(N) and all(add(mul(gamma[x], gamma[y]), mul(gamma[y], gamma[x])) == [[F(0)] * N] * N for y in range(x))
    return J, gamma


def by_copies(psi, q, party=None, signs=True):
    """Z_q by its definition: the sum over all choices of a basis state in each copy, with the sign that the new order of the creation operators gives. psi: {bits: number}.
    party: the party of each mode, 0 to q - 1; without it, one mode in each party. signs=False: the contraction of spins"""
    party = party or tuple(range(q))
    J, _ = signed_copies(q)
    N, total = 2 ** (q - 1), G(0)
    ket = [(b, v) for b, v in psi.items() if v]
    for choice in itertools.product(range(len(ket)), repeat=N):
        new, sign, seq = [[0] * len(party) for _ in range(N)], 1, []
        for S, k in enumerate(choice):
            for m, x in enumerate(party):
                if ket[k][0][m] == '1':
                    t, s = J[x][S]
                    new[t][m] = 1
                    sign *= s
                    seq.append(len(party) * t + m)
        bra = [psi.get(''.join(map(str, r))) for r in new]
        if all(bra):
            sign = sign * (-1) ** sum(a > b for a, b in itertools.combinations(seq, 2)) if signs else 1
            total += math.prod([ket[k][1] for k in choice], start=G(sign)) * math.prod([v.conj() for v in bra], start=G(1))
    return whole(total)


def many(W, sizes, least):
    """each step in the proof of Theorem 10 for the covariance W of a whole pure state. least: a fraction a little less than the number in the upper bound. Returns |Z_q|^8, the purities, and B"""
    q, n = len(sizes), len(W)
    copies, gamma = signed_copies(q)
    N, own = len(gamma[0]), [x for x, k in enumerate(sizes) for _ in range(2 * k)]
    J = [[gamma[own[i]][u][v] if i == j else F(0) for v in range(N) for j in range(n)] for u in range(N) for i in range(n)]
    half = lambda e: [[(gamma[own[i]][u][v] + e * gamma[own[j]][u][v]) / 2 * W[i][j] for v in range(N) for j in range(n)] for u in range(N) for i in range(n)]
    K, H_ = half(1), half(-1)
    M = mul(T(K), K)
    assert K == sc(-1, T(K)) and H_ == T(H_) and M == add(I(N * n), sc(-1, mul(H_, H_)))                                                 # (26)
    P = [[i for i in range(n) if own[i] == x] for x in range(q)]
    big = [[u * n + i for u in range(N) for i in p] for p in P]
    E = [det(add(I(len(p)), block(W, p, p))) / F(2) ** (len(p) // 2) for p in P]
    assert all(block(M, b, b) == kron(I(N), sc(F(1, 2), add(I(len(p)), mul(T(block(W, p, p)), block(W, p, p))))) for p, b in zip(P, big))
    B = F(0)
    for x, y in itertools.combinations(range(q), 2):
        ways = [mul(block(W, P[x], P[w]), block(W, P[w], P[y])) for w in range(q) if w not in (x, y)]
        b = sum(map(fro, ways)) + fro(add(*ways))
        assert fro(block(M, big[x], big[y])) == F(N, 8) * b
        B += b
    Z8 = det(K) ** 2
    # the overlap in the proof: the covariance of the state after U, and that the mean of the two covariances is g J K g
    U = [[F(0)] * (N * n) for _ in range(N * n)]
    for x, p in enumerate(P):
        for S, (t, s) in enumerate(copies[x]):
            for i in p:
                U[t * n + i][S * n + i] = F(s)
    one, g = kron(I(N), W), kron(gamma[-1], I(n))
    assert mul(U, T(U)) == I(N * n) and U == mul(g, J) and sc(F(1, 2), add(one, mul(U, one, T(U)))) == mul(U, K, g)
    assert math.log(1 / Z8) / (4 * N) <= q * math.log(q) / (q - 1) * math.log(1 / math.prod(E)) / 2 + 1e-12                              # part (e)
    ratio = math.prod(E) ** (2 * N) / Z8                                    # its logarithm is 4 N times the difference in (b)
    assert ratio >= e_up(F(N, 8) * B) and ratio <= e_low(4 * N * least * B)
    assert positive(add(M, sc(F(-1, q), I(N * n))), False)
    return Z8, E, B


def four_parties(W, sizes):
    """Z_4 squared without copies, for the covariance W of a pure state of four parties: a determinant with one unit of the quaternions for each party"""
    n, own = len(W), [x for x, k in enumerate(sizes) for _ in range(2 * k)]
    unit = [sc(G(0, 1), m) for m in (SX, SY, SZ)] + [I(2)]
    X = [[G.of(unit[own[i]][u][v] - unit[own[j]][u][v]) / 2 * W[i][j] for v in range(2) for j in range(n)] for u in range(2) for i in range(n)]
    return whole(det(add(I(2 * n), sc(-1, mul(X, H(X))))))


def theorem_10():
    upper = lambda q: F(math.floor((math.log(q / 2) - (1 - 2 / q)) / (4 * (1 - 2 / q) ** 2) * 10 ** 6), 10 ** 6)
    k = z = c = 0
    for sizes, size in [((1, 1, 1), 3), ((1, 2, 1), 3), ((1, 1, 1, 1), 3), ((1, 1, 1, 1), 1)]:
        W = pure(sum(sizes), size)
        Z8, E, B = many(W, sizes, upper(len(sizes)))
        assert B > 0 and (len(sizes) == 3 or four_parties(W, sizes) ** 4 == Z8)
        if len(sizes) == 3:                                                # three parties: the Z of Definition 2, and B is twice the sum
            _, (Z, *E3) = symmetric(W, sizes[0], sizes[1])
            assert Z8 == Z ** 8 and E3 == E and B == 2 * sum(crossed(W, sizes[0], sizes[1]))
            _, (x, y, z_) = signed_copies(3)
            Om = add(mul(x, y), mul(y, z_), mul(z_, x))
            R = sc(F(1, 2), add(I(4), sc(-1, Om)))
            assert mul(Om, Om) == sc(-3, I(4)) and mul(R, T(R)) == I(4) and mul(R, R, R) == sc(-1, I(4))
            V, S, n = (I(4), sc(-1, T(R)), sc(-1, R)), circle(W, sizes[0], sizes[1])[0], len(W)
            own = [i for i, k_ in enumerate(sizes) for _ in range(2 * k_)]
            V = [[V[own[i]][u][v] if i == j else F(0) for v in range(4) for j in range(n)] for u in range(4) for i in range(n)]
            Nn = add(I(n), sc(F(-1, 2), mul(S, S)))
            J = [[(x, y, z_)[own[i]][u][v] if i == j else F(0) for v in range(4) for j in range(n)] for u in range(4) for i in range(n)]
            K = sc(F(1, 2), add(mul(J, kron(I(4), W)), mul(kron(I(4), W), J)))
            assert mul(T(V), kron(I(4), Nn), V) == mul(T(K), K)
        k += 1
    for sizes, pairs in [((1, 1, 1, 1), [(0, 2), (1, 4), (3, 6), (5, 7)]), ((1, 1, 1, 1), [(0, 2), (3, 4), (5, 6), (7, 1)])]:             # built from pairs, across more than two parties in all
        M, O = ([[F(0)] * 8 for _ in range(8)] for _ in range(2))
        for i, j in pairs:
            M[i][j], M[j][i] = F(1), F(-1)
        for x in range(4):
            t = frac(3, (4, 7))
            u, v = (1 - t * t) / (1 + t * t), 2 * t / (1 + t * t)
            O[2 * x][2 * x], O[2 * x][2 * x + 1], O[2 * x + 1][2 * x], O[2 * x + 1][2 * x + 1] = u, -v, v, u
        Z8, E, B = many(mul(O, M, T(O)), sizes, upper(4))
        assert B == 0 and Z8 == math.prod(E) ** 16
        z += 1
    # by the definition: four copies for three parties, with pairing, and eight copies for four parties
    for v in [(1, 2, 2, 4), (2, 3, 6, 0), (1, 1, 3, 5)]:
        r = math.isqrt(sum(x * x for x in v))
        p = [F(x * x, r * r) for x in v]
        assert by_copies({b: G(F(x, r)) for b, x in zip(('000', '011', '101', '110'), v)}, 3) == quantities(p)[0]
        c += 1
    for flip in (False, True):                                             # one particle, and one hole
        phi = [v[0] for v in unitary(4)]
        a = [(v * v.conj()).x for v in phi]
        psi = {''.join('1' if (i == j) != flip else '0' for i in range(4)): v for j, v in enumerate(phi)}
        Z = by_copies(psi, 4)
        Z8, E, B = many(majorana(psi, 4), (1, 1, 1, 1), upper(4))
        assert Z == sum(x * x for x in a) ** 4 and Z8 == Z ** 8 and E == [x * x + (1 - x) ** 2 for x in a]
        c += 1
    # the signs: for three parties try all of them. Exactly those with the squares -1 are left, and they are the ones of Definition 3 up to signs of whole copies
    moves = [[S ^ 1 for S in range(4)], [S ^ 2 for S in range(4)]]
    square = lambda m: [(m[m[S][0]][0], m[S][1] * m[m[S][0]][1]) for S in range(4)]
    after = lambda a, b: [(a[b[S][0]][0], b[S][1] * a[b[S][0]][1]) for S in range(4)]
    minus, found = [(S, -1) for S in range(4)], []
    for s in itertools.product((1, -1), repeat=8):
        a, b = (list(zip(m, v)) for m, v in zip(moves, (s[:4], s[4:])))
        if square(a) == square(b) == minus and square(after(a, b)) == minus:               # a and b are their own inverses up to the sign
            found.append((a, b))
    ours, _ = signed_copies(3)
    signs = [[[(t, v * f[S] * f[t]) for S, (t, v) in enumerate(m)] for m in ours[:2]] for f in itertools.product((1, -1), repeat=4)]
    assert len(found) == 8 and all([a, b] in signs for a, b in found)
    # all parties are alike: the same number in every order of the parties
    some = {'0000': G(3), '1100': G(1, 2), '0011': G(2), '1111': G(-1), '1010': G(1)}
    small = {k: some[k] for k in ('0000', '1100', '0011', '1010')}
    assert len({by_copies(small, 4, w) for w in ((0, 1, 2, 3), (3, 0, 2, 1), (1, 3, 0, 2))}) == 1
    # why signs. Not divided by the norms. All purities are 1/2, so 2 log 2 is Z = 2^-8, and a larger Z is a smaller multi-entropy
    even = {b for b in map(''.join, itertools.product('01', repeat=4)) if b.count('1') % 2 == 0}
    flat = {b: sum((-1) ** sum(x == y == '1' for x, y in zip(b, e)) for e in even) for b in map(''.join, itertools.product('01', repeat=4))}
    assert {b for b, v in flat.items() if v} == {'0000', '1111'} and flat['0000'] == flat['1111'] == 8                                  # a GHZ state in another basis, which the contraction of spins does not see
    ghz = {'0000': G(1), '1111': G(1)}
    assert by_copies(ghz, 4, signs=False) / 2 ** 8 == F(1, 2 ** 7)
    both = {'0000': G(1), '1010': G(1), '0101': G(1), '1111': G(-1)}       # a pair of A and C and a pair of B and D, in the order A, B, C, D. |1111> comes with a sign
    side = {'0000': G(1), '1100': G(1), '0011': G(1), '1111': G(1)}        # the same state in the order A, C, B, D
    assert [by_copies(*s, signs=t) / 4 ** 8 for s in ((both, 4), (side, 4, (0, 2, 1, 3))) for t in (False, True)] == [F(1, 2 ** 9), F(1, 2 ** 8), F(1, 2 ** 8), F(1, 2 ** 8)]
    return 'each step of the proof on %d random rational pure states of three and four parties: (26), the blocks, the sum of their squares, that the matrix is at least 1/q, and both bounds, with fractions above and below the values of the exponential function; for three parties that it gives the Z of Definition 2, and the rotation that turns four copies of the matrix of Theorem 1 into the one here. %d states of four parties that are built from pairs: the two sides are equal. From the definition, as a sum over all basis states of all copies with their signs: %d states, three of them with four copies and pairing, and one particle and one hole in four parties with eight copies, 65,536 terms each. The same sum without signs, for the two states that show why the signs are needed. For four parties the determinant without copies. For three parties all 256 choices of signs: the eight with the right squares are those of Definition 3 up to signs of whole copies. The order of four parties. Part (e) in double precision' % (k, z, c)


def word_on(state, ks):
    """a product of Majorana operators on a state {bits: number}, the last factor first. The operators 2m and 2m + 1 belong to mode m"""
    for k in reversed(ks):
        m, second = divmod(k, 2)
        out = {}
        for b, v in state.items():
            s = -1 if b[:m].count('1') % 2 else 1
            c = b[:m] + ('0' if b[m] == '1' else '1') + b[m + 1:]
            out[c] = out.get(c, G(0)) + (G(0, s if b[m] == '0' else -s) if second else G(s)) * v
        state = out
    return state


def spectrum(psi, party, x, y):
    """what merging the parties x and y does, by (31): the matrix in the proof of Proposition 11, whose trace is Z for one party less and whose square has the trace Z. For three
    parties the operator sigma is the state of x and y, for four it lies on two copies. Returns the matrix, times a number that is returned too"""
    q, n = max(party) + 1, len(party)
    copies = 2 ** (q - 3)
    phi = {'': G(1)}
    for _ in range(copies):
        phi = {a + b: u * v for a, u in phi.items() for b, v in psi.items()}
    left, two = phi, 1
    if q == 4:                                                             # the operator a of the proof: V for one of the two other parties, on the two copies
        p = next(i for i in range(4) if i not in (x, y))
        two = 2 ** party.count(p)
        for m in (m for m in range(n) if party[m] == p):
            for k in (2 * m, 2 * m + 1):
                w = word_on(left, (k, k + 2 * n))
                left = {b: left.get(b, G(0)) - w.get(b, G(0)) for b in {**left, **w}}
    own = lambda z: [2 * (m + n * c) + s for c in range(copies) for m in range(n) if party[m] == z for s in (0, 1)]
    X, Y = own(x), own(y)
    dot = lambda a, b: sum((a[k].conj() * v for k, v in b.items() if k in a), G(0))
    t = [[dot(word_on(phi, tuple(K) + tuple(M)), left) if (len(K) + len(M)) % 2 == 0 else G(0) for M in subsets(Y)] for K in subsets(X)]
    return [[sum((a * b.conj() for a, b in zip(r, s)), G(0)) for s in t] for r in t], 2 ** ((len(X) + len(Y)) // 2) * two ** 2


def proposition_11():
    """merging two parties, for pure states of fixed parity that are not Gaussian"""
    # (29) with matrices, for one mode and for two: all Majorana products
    X, Y, Z_ = [[G(0), G(1)], [G(1), G(0)]], [[G(0), G(0, -1)], [G(0, 1), G(0)]], [[G(1), G(0)], [G(0), G(-1)]]
    for modes in (1, 2):
        m = 2 * modes                                                      # the modes of both copies
        c = [kron(kron(functools.reduce(kron, [Z_] * k, [[G(1)]]), s), I(2 ** (m - 1 - k))) for k in range(m) for s in (X, Y)]
        a, b, r = c[:2 * modes], c[2 * modes:], 2 * modes
        one = I(2 ** m)
        V = functools.reduce(mul, [add(one, sc(-1, mul(u, v))) for u, v in zip(a, b)], one)                                              # times 2^(r/2)
        assert all(mul(V, u) == mul(v, V) and mul(V, v) == mul(sc(-1, u), V) for u, v in zip(a, b)) and V[0][0] == 2 ** modes and not any(r_[0] for r_ in V[1:])
        word = lambda l, K: functools.reduce(mul, [l[k] for k in K], one)
        sets = subsets(range(r))
        for K in sets:
            VK = mul(V, word(a, K))
            for L in sets:
                q = H(word(b, L))
                assert sum((VK[i][j] * q[j][i] for i in range(len(one)) for j in range(len(one)) if VK[i][j] and q[j][i]), G(0)) == (2 ** r if K == L else 0)
    k = pairs = free = third = exact = 0
    for psi, party in [({'0000': G(2), '1100': G(1), '0011': G(1, 1), '1111': G(3)}, (0, 1, 2, 3)), ({'1000': G(1), '0100': G(2), '1110': G(0, 1), '1101': G(-1)}, (0, 1, 2, 3)), ({'0110': G(1), '1001': G(1), '1111': G(2, -1)}, (0, 1, 2, 3)),
                       ({'00000': G(1), '11000': G(2), '00110': G(0, 1), '10111': G(1), '01111': G(-3), '01010': G(1, 1)}, (0, 0, 1, 1, 2)), ({'10000': G(1), '01000': G(1), '00111': G(2), '11100': G(1, -1), '11111': G(1)}, (0, 1, 1, 2, 2))]:
        q = max(party) + 1
        assert len({b.count('1') % 2 for b in psi}) == 1                    # a fixed parity
        free += psi.get('0000', G(0)) * psi.get('1111', G(0)) != psi.get('1100', G(0)) * psi.get('0011', G(0)) if q == 4 else 0
        todo = [(party, q, by_copies(psi, q, party))]
        while todo:
            w, q, Z = todo.pop()
            assert Z > 0
            if q == 3 and list(w) == sorted(w):                            # three parties side by side: the Z of Definition 2
                n = [w.count(x) for x in range(3)]
                assert Z == by_states({(b[:n[0]], b[n[0]:n[0] + n[1]], b[n[0] + n[1]:]): v for b, v in psi.items()}, *n)[0]
                third += 1
            k += 1
            if q == 2:
                continue
            for x, y in itertools.combinations(range(q), 2):               # y joins x, and the last party takes the free number
                v = tuple(x if s == y else s for s in w)
                v = tuple(y if s == q - 1 and y != q - 1 else s for s in v)
                Z1 = by_copies(psi, q - 1, v)
                n = min(w.count(x), w.count(y))
                assert Z <= Z1 ** 2 <= Z * 2 ** (n * 2 ** (q - 2))             # (b)
                if q > 2 and q == max(w) + 1:
                    A, d = spectrum(psi, w, x, y)                          # (30), (31)
                    assert F(whole(sum((A[i][i] for i in range(len(A))), G(0))), d) == Z1 and F(whole(sum((a * a.conj() for r in A for a in r), G(0))), d * d) == Z
                    exact += 1
                pairs += 1
                todo.append((v, q - 1, Z1))
    assert free >= 1 and third >= 1
    # the signs give the ordinary entropy if only two parties share something: for four parties the fourth power of the purity of one of them
    two = {'00': G(2), '11': G(1, 1)}
    some = {b + '00': v for b, v in two.items()}
    for w in ((0, 1, 2, 3), (2, 0, 1, 3), (3, 1, 0, 2)):
        assert by_copies(some, 4, w) == sum(((v * v.conj()).x) ** 2 for v in two.values()) ** 4
    # both bounds in (b) are reached: a pair of two entangled modes, merged, and a party that shares nothing
    bell = {'0000': G(1), '1100': G(1)}
    Z4, same, other = by_copies(bell, 4), by_copies(bell, 3, (0, 0, 1, 2)), by_copies(bell, 3, (0, 1, 2, 2))
    assert same == 2 ** 4 and Z4 * 16 == same ** 2 and Z4 == other ** 2       # 2^4 is the norm with four copies, that is the value 1
    A, d = spectrum(bell, (0, 1, 2, 3), 0, 1)                              # the second bound: sixteen equal numbers. The first one: only one that is not 0
    assert len(A) == 16 and all(v == (A[0][0] if i == j else G(0)) for i, r in enumerate(A) for j, v in enumerate(r))
    A, d = spectrum(bell, (0, 1, 2, 3), 1, 2)
    assert sum(any(r) for r in A) >= 1 and all(A[i][i] * A[j][j] == A[i][j] * A[j][i] for i in range(16) for j in range(16))
    assert exact >= 20
    # without a fixed parity (a) is false: one mode in the sum of its two states, held by the first, the second or the third party. The norm is 2^4
    assert [by_copies({'0': G(1), '1': G(1)}, 3, (p,)) for p in range(3)] == [4, 0, 16]
    return '(29) with matrices, for all products of two and of four Majorana operators. Five pure states of fixed parity that are not Gaussian, with four and five modes, from the definition and in exact numbers: that Z is positive for %d ways to share them, and both sides of (31) in %d mergers of two parties, down to two parties; for three parties side by side, %d times, that it is the Z of Definition 2. The exact formula (31) in %d mergers, from the operator in the proof. That both bounds are reached, and by which matrices. That the signs give the ordinary entropy if only two parties share something, for three choices of the two. A state without a fixed parity for which (a) fails' % (k, pairs, third, exact)


def contour(M, sizes):
    """Definition 4 in double precision: for each party the matrix (log N_XX - (log N)_XX) / 4"""
    n, P = len(M), parts(sizes[0], sizes[1], len(M))
    own = {k: i for i, p in enumerate(P) for k in p}
    S = [[sum(M[i][k] * M[k][j] for k in range(n) if own[k] not in (own[i], own[j])) for j in range(n)] for i in range(n)]
    N = [[((1 + sum(M[i][k] ** 2 for k in P[own[i]])) / 2 if i == j else sum(M[i][k] * M[j][k] for k in P[own[i]]) / 2) if own[i] == own[j] else -S[i][j] / 2 for j in range(n)] for i in range(n)]
    L = apply(math.log, N)
    return P, [[[(x - y) / 4 for x, y in zip(r, q)] for r, q in zip(apply(math.log, block(N, p, p)), block(L, p, p))] for p in P], N


def theorem_12():
    done = 0
    for sizes, size, near in [((1, 1, 1), 3, 1), ((1, 2, 1), 3, 1), ((2, 1, 2), 4, 1), ((2, 2, 2), 2, 1), ((1, 1, 2), 3, F(1, 20)), ((1, 3, 2), 3, 1)]:
        M = [[float(v) for v in r] for r in pure(sum(sizes), size, near)]
        P, C, N = contour(M, sizes)
        low = [min(eigen(c)[0]) for c in C]                                  # (a): g(v) is the form of this matrix, so its least eigenvalue is the least g
        assert min(low) > -1e-12 and abs(sum(c[i][i] for c in C for i in range(len(c))) - value(M, sizes[0], sizes[1])[0]) < 1e-9 and min(eigen(N)[0]) > 1 / 3 - 1e-12
        x, xi_, n = [rnd.uniform(0, 4) for _ in M], rnd.choice((.5, 1., 2.)), len(M)
        g = [c[i][i] for c in C for i in range(len(c))]
        bounds(M, P, g, x, xi_)
        done += 1
    zero = 0
    for (a, b, c), pairs in PAIRS:
        P, C, _ = contour([[float(v) for v in r] for r in built(pairs, (a, b, c))], (a, b, c))
        assert all(abs(v) < 1e-12 for m in C for r in m for v in r)
        zero += 1
    # a chain of 18 modes with a gap: two short parties at the ends and a long one between them, so that no small ball meets all three
    n, sizes = 36, (4, 10, 4)
    h = [[0.] * n for _ in range(n)]
    for k in range(n - 1):
        h[k][k + 1] = (1. if k % 2 == 0 else .2) * rnd.uniform(.9, 1.1)
        h[k + 1][k] = -h[k][k + 1]
    R = apply(lambda v: v ** -.5, [[sum(h[k][i] * h[k][j] for k in range(n)) for j in range(n)] for i in range(n)])
    M = [[sum(h[i][k] * R[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
    assert all(abs(sum(M[i][k] * M[j][k] for k in range(n)) - (i == j)) < 1e-9 and abs(M[i][j] + M[j][i]) < 1e-9 for i in range(n) for j in range(n))
    P, C, _ = contour(M, sizes)
    g = [c[i][i] for c in C for i in range(len(c))]
    b = bounds(M, P, g, [k // 2 for k in range(n)], 1 / 1.4)
    assert min(g) > -1e-12 and sum(g) < 1e-9 and b < .2
    return 'Definition 4 in double precision, for %d random states with up to six modes: that no contour is below zero, for every direction in a party, and that the sum is GM₂. The same for %d states that are built from pairs: every contour is 0. Both bounds, (b) and (c), for these states with random places on a line, and for a chain of 18 modes with a gap and a long party in the middle, where (b) says at most %.2f and GM₂ is below 10⁻⁹' % (done, zero, b)


def bounds(M, P, g, x, xi_):
    """(b) and (c) for operators at the places x on a line, with the least K for this length"""
    n, d = len(M), lambda i, j: abs(x[i] - x[j])
    K = max(abs(M[i][j]) * math.exp(d(i, j) / xi_) for i in range(n) for j in range(n))
    top = max(sum(math.exp(-d(i, j) / 2 / xi_) for j in range(n)) for i in range(n))
    r = [max(min(d(i, j) for j in q) for q in P if i not in q) for i in range(n)]
    b = BEST * K ** 4 * top ** 3 * sum(math.exp(-v / xi_) for v in r)
    eta = 1 / (4 * xi_ * K ** 2 * top ** 2)
    assert K * K * top >= 1 - 1e-9 and sum(g) <= b and all(v <= K ** 4 * top ** 4 * math.exp(-2 * eta * w) / 2 for v, w in zip(g, r))
    return b


def twisted(p, own):
    """for a projection p onto filled orbitals, with the party of each orbital: N, D and w, in exact numbers"""
    n, w = len(p), [(W3(1), OM, OM * OM)[k] for k in own]
    sub = lambda keep: [[p[i][j] if keep(own[i], own[j]) else W3(0) for j in range(n)] for i in range(n)]
    d, off = sub(lambda a, b: a == b), sub(lambda a, b: a != b)
    D = add(I(n), sc(-2, d), sc(2, mul(d, d)))
    N = [[D[i][j] if own[i] == own[j] else 2 * v for j, v in enumerate(r)] for i, r in enumerate(mul(off, off))]
    return N, D, w


def theorem_13():
    done = vectors = kernels = 0
    for sizes, filled in [((1, 1, 1), 1), ((2, 1, 1), 2), ((1, 2, 2), 2), ((2, 2, 1), 3), ((2, 2, 2), 3), ((2, 2, 2), 2)]:
        n, own = sum(sizes), [k for k, v in enumerate(sizes) for _ in range(v)]
        V = [[W3(rnd.randint(-3, 3), rnd.randint(-2, 2)) for _ in range(filled)] for _ in range(n)]
        p = mul(V, inv(mul(H(V), V)), H(V))
        N, D, w = twisted(p, own)
        assert mul(p, p) == p
        turn = lambda m, a: [[a(w[i]) * v * cj(a(w[j])) for j, v in enumerate(r)] for i, r in enumerate(m)]
        R = add(turn(p, lambda v: v), turn(p, cj), sc(-1, I(n)))
        assert N == sc(F(1, 3), add(I(n), sc(2, mul(R, R))))                 # (36)
        t = mul(p, [[w[i] * v for v in r] for i, r in enumerate(p)])         # the twist, as a matrix on all orbitals: 0 on the empty ones
        k = lambda m: det(sc(F(1, 3), add(I(n), sc(2, m))))
        both = k(mul(H(t), t)) * 3 ** (n - filled)                          # the empty orbitals give a factor 1/3 each, which is taken out again
        e = add(I(n), sc(-1, p))
        rest = mul(e, [[w[i] * v for v in r] for i, r in enumerate(e)])     # the twist of the empty orbitals
        rest = k(mul(H(rest), rest)) * 3 ** filled
        assert det(N) == both * rest and W3(0).up(both).y == 0 and W3(0).up(both).x > 0                             # the two determinants in the proof of (b)
        done += 1
    for (a, b, c), N_ in [((1, 1, 1), 1), ((1, 1, 1), 2), ((2, 1, 1), 2), ((1, 2, 1), 2), ((1, 1, 2), 3)]:                                     # (a) from the definition, with the state vector
        S = antisymmetric(a + b + c, 3)
        V = [r[:N_] for r in mul(add(I(len(S)), S), inv(add(I(len(S)), sc(-1, S))))]
        w = [W3(1)] * a + [OM] * b + [OM * OM] * c
        t = mul(T(V), [[z * v for v in r] for z, r in zip(w, V)])
        d = det(sc(F(1, 3), add(I(N_), sc(2, mul(H(t), t)))))
        assert d * d == by_states(slater(V, a, b, c), a, b, c)[0]
        vectors += 1
    for sizes, extra in [((1, 1, 1), 0), ((2, 2, 2), 1), ((2, 2, 2), 2), ((2, 3, 2), 2), ((1, 2, 3), 2), ((3, 2, 3), 4)]:
        n, own = sum(sizes), [k for k, v in enumerate(sizes) for _ in range(v)]
        first = [own.index(k) for k in range(3)]
        f = [[W3(int(i in first))] for i in range(n)]                        # one third in each party; 3 is the square of its length
        wf = [[(W3(1), OM, OM * OM)[own[i]] * f[i][0]] for i in range(n)]
        V = [[W3(rnd.randint(-3, 3), rnd.randint(-2, 2)) for _ in range(extra)] for _ in range(n)]
        for z in (f, wf):                                                    # the other filled orbitals are orthogonal to f and to w f. So the twist sends f to 0
            V = add(V, sc(F(-1, 3), mul(z, mul(H(z), V)))) if extra else V
        p = sc(F(1, 3), mul(f, H(f)))
        p = add(p, mul(V, inv(mul(H(V), V)), H(V))) if extra else p
        N, D, w = twisted(p, own)
        assert mul(p, p) == p and not any(v for r in mul(p, wf) for v in r)
        z = [[cj(w[i]) * f[i][0]] for i in range(n)]
        assert mul(N, z) == sc(F(1, 3), z) and mul(H(z), D, z)[0][0] == 3 * F(5, 9)                                  # the eigenvector, and both forms in (34)
        t = mul(p, [[w[i] * v for v in r] for i, r in enumerate(p)])
        k = 2 * (1 + extra - rank(t))                                       # the two kernels on the filled orbitals have the same dimension
        q = det(D) / det(N)                                                 # the logarithm of this number is 2 GM2
        q = W3(0).up(q)
        assert k >= 2 and q.y == 0 and q.x >= F(125, 108) ** k
        kernels += 1
    real = 0
    for sizes, size in [((1, 1, 1), 3), ((1, 2, 1), 3), ((2, 1, 1), 2), ((2, 2, 1), 3)]:                                 # L = 3G - Gamma and both identities in (34), for covariances of whole states with fractions
        W = pure(sum(sizes), size)
        own = [q for q, v in enumerate(sizes) for _ in range(2 * v)]
        G_ = [[v if own[i] == own[j] else F(0) for j, v in enumerate(r)] for i, r in enumerate(W)]
        L = add(sc(3, G_), sc(-1, W))
        N = add(I(len(W)), sc(F(-1, 2), symmetric(W, sizes[0], sizes[1])[0]))
        D = [[v if own[i] == own[j] else F(0) for j, v in enumerate(r)] for i, r in enumerate(N)]
        assert add(sc(6, N), sc(-2, I(len(W)))) == mul(T(L), L) and sc(2, D) == add(I(len(W)), mul(T(G_), G_)) and sc(3, G_) == add(W, L) and mul(T(W), W) == I(len(W))
        real += 1
    f = lambda a: .5 * math.log((1 + a * a) ** 3 / (1 + 4 * a ** 3 + 3 * a ** 4))
    a = F(1, 3)
    assert (1 + a * a) ** 3 / (1 + 4 * a ** 3 + 3 * a ** 4) == F(125, 108) and f(0) == 0
    near, tight, most = 0, 9., 0
    for n in range(160):                                                      # (a) in double precision, for each small singular value with its count: states near those that reach it, alone, with one more mode, or two of them
        a = [rnd.uniform(.02, .33) for _ in range(2)]
        sizes = ((1, 1, 1), (1, 1, 2), (2, 2, 2))[n % 3]
        M = beside(a) if n % 3 == 2 else single(chances(a[0]))
        if n % 3 == 1:
            M = [r + [0., 0.] for r in M] + [[0.] * 7 + [1.], [0.] * 6 + [-1., 0.]]
        M = shaken(M, rnd.choice((.005, .03, .08)))
        v, l = value(M, sizes[0], sizes[1])[0], least_singular(M, sizes)
        for t in l:                                                           # t is 2 sigma
            m = sum(u <= t + 1e-9 for u in l)
            if t < 1:
                assert v >= m / 2 * f((1 - t) / 3) - 1e-12
                near, tight, most = near + 1, min(tight, v / max(1e-9, m / 2 * f((1 - t) / 3))), max(most, m)
    for a in (.02, .1, .2, 1 / 3):                                            # the states that reach it
        M = single(chances(a))
        l = least_singular(M, (1, 1, 1))
        assert abs(l[0] - (1 - 3 * a)) < 1e-7 and abs(l[1] - l[0]) < 1e-7 and l[2] > l[0] + .01 and abs(value(M, 1, 1)[0] - f(a)) < 1e-12
    assert near > 200 and most >= 4
    M = single([F(2, 3), F(1, 6), F(1, 6), 0])                                # no singular value of the twist is below 1/2, and GM2 is not 0
    assert abs(least_singular(M, (1, 1, 1))[0] - 1) < 1e-7 and round(value(M, 1, 1)[0], 4) == .0738
    return '(36), and det 𝒩 by the twist, for %d random Slater determinants with up to six orbitals, in exact numbers with √−3. Part (b) with Z from the definition, with the state vector, for %d more. For %d random states whose twist has a kernel: the eigenvector, its two forms, and the inequality (a) for the kernel, all exact. Both identities behind (34) for %d random covariances, in fractions. The inequality (a) in double precision for %d small singular values of random states, with their count up to %d, where the least quotient of the two sides was %.3f, and that four states of the family reach it. One state with the least singular value ½ of the twist and a GM₂ that is not 0. Not tested: part (c), which is about infinitely many modes. The tool insulator.py looks at it in numbers' % (done, vectors, kernels, real, near, most, tight)


def single(p):
    """the covariance of sqrt(p0)|000> + sqrt(p1)|011> + sqrt(p2)|101> + sqrt(p3)|110>, in double precision, from the state vector"""
    psi = {b: math.sqrt(v) for b, v in zip(('000', '011', '101', '110'), p)}
    def act(j, v):                                                            # the Majorana operator j on a vector with complex entries
        out = {}
        for b, x in v.items():
            m = j // 2
            sign = (-1) ** b[:m].count('1')
            c = b[:m] + ('0' if b[m] == '1' else '1') + b[m + 1:]
            out[c] = out.get(c, 0) + x * sign * (1 if j % 2 == 0 else (1j if b[m] == '0' else -1j))
        return out
    M = [[0.] * 6 for _ in range(6)]
    for j in range(6):
        for k in range(6):
            if j != k:
                w = act(j, act(k, psi))
                M[j][k] = (-1j * sum(psi.get(b, 0) * x for b, x in w.items())).real
    assert all(abs(sum(M[i][k] * M[j][k] for k in range(6)) - (i == j)) < 1e-12 for i in range(6) for j in range(6))
    return M


def least_singular(M, sizes):
    """the singular values of L = 3G - Gamma, the smallest first"""
    own = [q for q, v in enumerate(sizes) for _ in range(2 * v)]
    L = [[(2. if own[i] == own[j] else -1.) * v for j, v in enumerate(r)] for i, r in enumerate(M)]
    K = [[math.fsum(x * y for x, y in zip(r, q)) for q in zip(*L)] for r in zip(*L)]
    return sorted(math.sqrt(max(0., v)) for v in eigen(K)[0])


def chances(a):
    """the four probabilities of the state with this alpha in the family of Theorem 2 (d)"""
    return [(1 + 3 * a) / 4] + [(1 - a) / 4] * 3


def beside(al):
    """two states of this family side by side: two modes for each party"""
    two = [single(chances(a)) for a in al]
    return [[two[i // 2 % 2][i // 4 * 2 + i % 2][j // 4 * 2 + j % 2] if i // 2 % 2 == j // 2 % 2 else 0. for j in range(12)] for i in range(12)]


def shaken(M, size):
    """the covariance M after a random rotation that mixes the parties. It is near 1 if size is small"""
    m = len(M)
    K = [[0.] * m for _ in range(m)]
    for x in range(m):
        for y in range(x):
            K[x][y] = rnd.gauss(0, 1) * size
            K[y][x] = -K[x][y]
    I_ = [[float(x == y) for y in range(m)] for x in range(m)]
    R = mul(add(I_, K), inv(add(I_, sc(-1, K))))
    return mul(R, M, T(R))


def proposition_14():
    """(a) in double precision, with each step of its proof, for states near direct sums of two states that reach it; the sums themselves; and the function in the proof. (b): the matrix at the end of the proof"""
    f = lambda a: math.log((1 + a * a) ** 3 / (1 + 4 * a ** 3 + 3 * a ** 4))
    phi = lambda r: 3 * math.log(r) - 2 * math.log((3 * r - 1) / 2) if r > 1 else 0.
    top = 1 + 1 / math.sqrt(2)
    grid = [1 + (top - 1) * k / 400 for k in range(401)]
    y = [phi(r) for r in grid]
    assert all(y[k] <= y[k + 1] and y[k - 1] + y[k + 1] - 2 * y[k] > -1e-15 for k in range(1, 400))                    # it grows and is convex where it is needed
    assert max((9 + (1 + t / 500) ** 2) / (6 + 3 * (t / 500) ** 2) for t in range(501)) <= top + 1e-12
    states, more, least, slack = 0, 0, 9., [9.] * 3
    for n in range(110):
        al = [rnd.uniform(.03, .33) for _ in range(2)]
        M = beside(al)
        if n % 5:
            M = shaken(M, rnd.choice((.003, .01, .03)))
        own = [i // 4 for i in range(12)]
        G_ = [[v if own[i] == own[j] else 0. for j, v in enumerate(r)] for i, r in enumerate(M)]
        L = add(sc(3., G_), sc(-1., M))
        e, V = eigen(mul(T(L), L))
        small = [j for j in range(12) if e[j] < 1 - 1e-6]
        s = [math.sqrt(max(0., e[j])) / 2 for j in small]
        cols = [[V[i][j] for i in range(12)] for j in small]
        own_form = add([[.5 * (i == j) for j in range(12)] for i in range(12)], sc(.5, mul(T(G_), G_)))
        D = [[math.fsum(x * z for x, z in zip(u, w)) for w in [[math.fsum(a * b for a, b in zip(r, c)) for r in own_form] for c in cols]] for u in cols]
        nn = [(1 + 2 * v * v) / 3 for v in s]
        R = [[D[i][j] / math.sqrt(nn[i] * nn[j]) for j in range(len(s))] for i in range(len(s))]
        rho = eigen(R)[0]
        assert max(rho) <= top + 1e-9
        chain = [4 * value(M, 2, 2)[0], sum(map(phi, rho)), sum(phi(R[j][j]) for j in range(len(s))), sum(f((1 - 2 * v) / 3) for v in s)]
        slack = [min(a, chain[k] - chain[k + 1]) for k, a in enumerate(slack)]
        assert all(v > -1e-10 for v in slack)
        states, more, least = states + 1, more + (len(small) > 2), min(least, chain[0] / chain[3])
        if n % 5 == 0:                                                        # the direct sums reach the bound, and it is the sum of the two prices, each twice
            assert abs(chain[0] - chain[3]) < 1e-10 and abs(chain[3] - 2 * sum(map(f, al))) < 1e-10
    J, b, h = [[0., 1.], [-1., 0.]], [[1 / math.sqrt(3), 0.], [0., -1 / math.sqrt(3)]], [[0, 1, -1], [-1, 0, 1], [1, -1, 0]]
    M = [[J[i % 2][j % 2] / 3 - h[i // 2][j // 2] * b[i % 2][j % 2] for j in range(6)] for i in range(6)]                                             # (b): J - J(1 - Pi) - B
    assert all(abs(M[i][j] + M[j][i]) < 1e-15 and abs(math.fsum(M[i][k] * M[k][j] for k in range(6)) + (i == j)) < 1e-15 for i in range(6) for j in range(6))
    l = least_singular(M, (1, 1, 1))
    assert l[1] < 1e-7 < .1 < l[2] and abs(value(M, 1, 1)[0] - .5 * math.log(125 / 108)) < 1e-12
    return 'All in double precision. (a): the sum, and each of the three steps of the proof, for %d states with two modes for each party, %d of them with more than two small singular values. The least quotient of the two sides was %.6f. Direct sums reach the bound. The function in the proof grows and is convex on the range that is needed. (b): the matrix at the end of the proof is the covariance of a pure state, its kernel has the dimension 2, and it reaches the bound. That no other state does is proved and not tested' % (states, more, least)


TESTS = dict(theorem_1=theorem_1, theorem_2=theorem_2, theorem_3=theorem_3, proposition_4=proposition_4, theorem_5=theorem_5, theorem_6=theorem_6, theorem_7=theorem_7, theorem_8=theorem_8, theorem_9=theorem_9, theorem_10=theorem_10, proposition_11=proposition_11, theorem_12=theorem_12, theorem_13=theorem_13, proposition_14=proposition_14)


def run(k):
    """one test, always with the same random numbers"""
    rnd.seed('GAUSSIAN.md, ' + k)
    return TESTS[k]()


def run_all():
    with ProcessPoolExecutor(4) as ex:
        return dict(zip(TESTS, ex.map(run, TESTS)))


def again(job):
    """the same test with other random numbers. Nothing, or what went wrong"""
    k, n = job
    rnd.seed('%s, set %d' % (k, n))
    try:
        TESTS[k]()
    except AssertionError as e:
        return '%s, set %d: line %d' % (k, n, e.__traceback__.tb_next.tb_lineno if e.__traceback__.tb_next else 0)


def other_numbers(sets=2):
    """all tests with other sets of random numbers, so that none of them can lean on the one that is fixed"""
    with ProcessPoolExecutor(4) as ex:
        return [r for r in ex.map(again, [(k, n) for n in range(sets) for k in TESTS]) if r]


def main():
    doc = rs.parse(read(os.path.join(ATLAS, 'GAUSSIAN.md')))
    R = {k: v for k, v in jload(os.path.join(HERE, 'references-gaussian.json')).items() if not k.startswith('_')}
    tested = {k.replace('_', '-'): t for k, t in run_all().items()}
    for k, t in tested.items():
        print('  tested %-10s %s' % (k.replace('-', ' '), t))
    where = rs.named()
    write_js('gaussian.js', 'gaussian', dict(doc=doc, tested=tested, claim={}, lean={k: dict(names=v[0], not_=v[1], files=sorted({where[n] for n in v[0]})) for k, v in LEAN.items()}, refs=R, chart=sorted([*m, v] for m, v in charts()[1].items()), picture=picture()), 'The statements of GAUSSIAN.md, what each test covered, the expansion behind the upper bound of Theorem 5, and the works cited.')
    with open(os.path.join(ATLAS, 'references-gaussian.bib'), 'w', encoding='utf8') as f:
        f.write(rs.bibtex(R).replace('RESULTS.md', 'GAUSSIAN.md').replace('tools/results.py', 'tools/gaussian.py').replace('tools/references.json', 'tools/references-gaussian.json'))
    print('gaussian: %d statements and definitions, %d tested, %d works cited' % (len(rs.items(doc)), len(tested), len(R)))


if __name__ == '__main__':
    main()
