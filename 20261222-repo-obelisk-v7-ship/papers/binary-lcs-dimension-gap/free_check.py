#!/usr/bin/env python3
"""free_check.py -- standalone verification of two binary linear constraint systems.

Systems (embedded below as literal data; variables are 1-based, rows are 1-based
in all printed output):
  F : 27 variables, 19 rows   (d_unitary = 4, d_Pauli = d_central = 8)
  H : 24 variables, 18 rows   (d_unitary = 4, no Pauli or central solution)

A row (S, b) asks for pairwise commuting Hermitian involutions X_v (v in S) with
prod_{v in S} X_v = (-1)^b I.

What is verified (stdlib + numpy; exact integer / Gaussian-integer arithmetic):
  (a) both systems are classically (GF(2)) inconsistent; an odd dependency of
      minimum size is exhibited;
  (b) explicit 4-dimensional real solutions (reflections I - 2P built from the
      24 Peres rays), checked with exact integer matrices 2H;
  (c) the checkable part of "no solution in dimension 1, 2, 3": classical
      inconsistency.  The odd-dimension (determinant) and dimension-2
      (shared eigenframe) lemmas are written mathematics, not code;
  (d) exhaustive enumeration of all alternating forms on the label space
      L = GF(2)^n / rowspace vanishing on co-row pairs, with the exact
      sign-feasibility test, done twice (affine constraint system, and explicit
      Pauli realization + sign solving for every admissible form);
      F: minimum feasible rank 6 (d_Pauli = 8); H: no feasible form.
      An explicit 3-qubit solution of F is checked as 8x8 matrices;
  (e) every single-row deletion of F and of H has an explicit Pauli solution of
      dimension <= 4 that fails exactly the deleted row (checked as matrices);
  (f) three small finite lemmas used in the small-system bounds.

Usage:  python3 -B free_check.py        (prints a summary; exit code 0 on success)
"""
import itertools
import sys
import time

import numpy as np

# ----------------------------------------------------------------------------
# Literal data
# ----------------------------------------------------------------------------
# 19 rows of F (from finite.lcs): (variables, right-hand side bit b)
FINITE_ROWS = [
    ([25, 26, 15, 16], 1),
    ([3, 4, 13, 14], 1),
    ([1, 3, 19, 20, 27], 1),
    ([2, 4, 17, 18, 27], 1),
    ([1, 4, 23, 24, 27], 1),
    ([2, 3, 21, 22, 27], 1),
    ([5, 6, 14, 16], 1),
    ([7, 8, 13, 15], 1),
    ([5, 7, 18, 20, 27], 1),
    ([6, 8, 17, 19, 27], 1),
    ([5, 8, 22, 24, 27], 1),
    ([6, 7, 21, 23, 27], 1),
    ([9, 10, 14, 15], 1),
    ([11, 12, 13, 16], 1),
    ([9, 11, 18, 19], 1),
    ([10, 12, 17, 20], 1),
    ([9, 12, 21, 24], 1),
    ([10, 11, 22, 23], 1),
    ([1, 25, 27], 0),
]
# 18 rows of H (from hybrid.lcs)
HYBRID_ROWS = [
    ([1, 2, 15, 16], 1),
    ([3, 4, 13, 14], 1),
    ([1, 3, 19, 20], 1),
    ([2, 4, 17, 18], 1),
    ([1, 4, 23, 24], 1),
    ([2, 3, 21, 22], 1),
    ([5, 6, 14, 16], 1),
    ([7, 8, 13, 15], 1),
    ([5, 7, 18, 20], 1),
    ([6, 8, 17, 19], 1),
    ([5, 8, 22, 24], 1),
    ([6, 7, 21, 23], 1),
    ([9, 10, 14, 15], 1),
    ([11, 12, 13, 16], 1),
    ([9, 11, 18, 19], 1),
    ([10, 12, 17, 20], 1),
    ([9, 12, 21, 24], 1),
    ([10, 11, 22, 23], 1),
]
# The 24 Peres rays in R^4, labelled by the variables 1..24 of H.
PERES_RAYS = {
    1: (1, 1, 1, 1), 2: (1, 1, -1, -1), 3: (1, -1, 1, -1), 4: (1, -1, -1, 1),
    5: (1, 0, 0, 0), 6: (0, 1, 0, 0), 7: (0, 0, 1, 0), 8: (0, 0, 0, 1),
    9: (1, 1, 1, -1), 10: (1, 1, -1, 1), 11: (1, -1, 1, 1), 12: (1, -1, -1, -1),
    13: (1, 1, 0, 0), 14: (0, 0, 1, 1), 15: (1, -1, 0, 0), 16: (0, 0, 1, -1),
    17: (1, 0, 1, 0), 18: (0, 1, 0, 1), 19: (1, 0, -1, 0), 20: (0, 1, 0, -1),
    21: (1, 0, 0, 1), 22: (0, 1, 1, 0), 23: (1, 0, 0, -1), 24: (0, 1, -1, 0),
}
# Two-qubit magic square; "AB" means A (x) B (first letter = first tensor factor).
# Row products are +I; column products are +I, +I, -I.
MAGIC_SQUARE = [["IX", "XI", "XX"],
                ["ZI", "IZ", "ZZ"],
                ["ZX", "XZ", "YY"]]

# ----------------------------------------------------------------------------
# GF(2) linear algebra on Python-int bitmasks
# ----------------------------------------------------------------------------


def popcount(x):
    return bin(x).count("1")


def bits_of(x):
    out, i = [], 0
    while x:
        if x & 1:
            out.append(i)
        x >>= 1
        i += 1
    return out


def gf2_solve(eqs, nvars=None):
    """eqs: list of (mask, rhs) over nvars unknowns.  Returns
    (solution, nullspace_basis, None) if consistent, else (None, None, combo)
    where combo is a bitmask of equation indices whose sum is 0 = 1."""
    if nvars is None:
        nvars = max([e[0].bit_length() for e in eqs] + [0])
    piv = {}  # pivot bit -> (mask, rhs, combo); every other bit of mask is lower
    for idx, (m, b) in enumerate(eqs):
        c = 1 << idx
        while m:
            h = m.bit_length() - 1
            if h in piv:
                pm, pb, pc = piv[h]
                m ^= pm
                b ^= pb
                c ^= pc
            else:
                piv[h] = (m, b, c)
                break
        if not m and b:
            return None, None, c
    order = sorted(piv)
    sol = 0
    for h in order:
        m, b, _ = piv[h]
        if b ^ (popcount(m & sol & ~(1 << h)) & 1):
            sol |= 1 << h
    null = []
    for f in range(nvars):
        if f in piv:
            continue
        vec = 1 << f
        for h in order:
            m, _, _ = piv[h]
            if popcount(m & vec & ~(1 << h)) & 1:
                vec |= 1 << h
        null.append(vec)
    for m, b in eqs:  # verify
        assert popcount(m & sol) % 2 == b and all(popcount(m & v) % 2 == 0 for v in null)
    return sol, null, None


def gf2_rank(vectors):
    piv = {}
    for m in vectors:
        while m:
            h = m.bit_length() - 1
            if h in piv:
                m ^= piv[h]
            else:
                piv[h] = m
                break
    return len(piv)


def zero_based(rows):
    return [([v - 1 for v in S], b) for S, b in rows]


def row_mask(S):
    return sum(1 << v for v in S)


def classical_solution(rows):
    sol, _, combo = gf2_solve([(row_mask(S), b) for S, b in rows])
    return sol, combo


def dependencies(rows):
    """Basis of the left kernel {y : sum_r y_r A_r = 0} as bitmasks over rows."""
    piv, deps = {}, []
    for idx, (S, _) in enumerate(rows):
        m, c = row_mask(S), 1 << idx
        while m:
            h = m.bit_length() - 1
            if h in piv:
                m ^= piv[h][0]
                c ^= piv[h][1]
            else:
                piv[h] = (m, c)
                break
        if not m:
            deps.append(c)
    return deps


def span(basis):
    out = [0]
    for v in basis:
        out += [x ^ v for x in out]
    return out


def smallest_odd_dependency(rows):
    best = None
    for D in span(dependencies(rows)):
        if D and sum(rows[r][1] for r in bits_of(D)) % 2 == 1:
            if best is None or popcount(D) < popcount(best):
                best = D
    return best


# ----------------------------------------------------------------------------
# Pauli words  w = (k, x, z)  meaning  i^k X^x Z^z  on q qubits,
# where X^x = (x) X^{x_j}, qubit j = j-th tensor factor (j = 0 is the first).
# ----------------------------------------------------------------------------
PAULI_I = (0, 0, 0)


def pmul(a, b):
    k1, x1, z1 = a
    k2, x2, z2 = b
    return ((k1 + k2 + 2 * popcount(z1 & x2)) % 4, x1 ^ x2, z1 ^ z2)


def pneg(a):
    return ((a[0] + 2) % 4, a[1], a[2])


def herm(x, z):
    """The Hermitian representative of +-i^* X^x Z^z (phase i^{|x&z|})."""
    return (popcount(x & z) % 4, x, z)


def pcommute(a, b):
    return (popcount(a[1] & b[2]) + popcount(a[2] & b[1])) % 2 == 0


def pauli_from_string(s, sign=1):
    x = z = 0
    for j, ch in enumerate(s):
        if ch in "XY":
            x |= 1 << j
        if ch in "ZY":
            z |= 1 << j
    w = herm(x, z)
    return w if sign == 1 else pneg(w)


def pauli_to_string(w, q):
    """Inverse of pauli_from_string for Hermitian words: '+XZI', '-YIX', ..."""
    k, x, z = w
    h = herm(x, z)
    assert k in (h[0], (h[0] + 2) % 4), w
    sign = "+" if h[0] == k else "-"
    letters = "".join("IXZY"[(x >> j & 1) + 2 * (z >> j & 1)] for j in range(q))
    return sign + letters


def check_symbolic(words, rows):
    """Rows (0-based) failed by a symbolic Pauli assignment."""
    bad = []
    for i, (S, b) in enumerate(rows):
        ok = all(pcommute(words[u], words[v]) for u, v in itertools.combinations(S, 2))
        P = PAULI_I
        for v in S:
            P = pmul(P, words[v])
        ok = ok and P == ((2 * b) % 4, 0, 0)
        if not ok:
            bad.append(i)
    return bad


# ----------------------------------------------------------------------------
# Exact Gaussian-integer matrices: pair (Re, Im) of int64 numpy arrays
# ----------------------------------------------------------------------------
class GMat:
    __slots__ = ("re", "im")

    def __init__(self, re, im=None):
        self.re = np.asarray(re, dtype=np.int64)
        self.im = np.zeros_like(self.re) if im is None else np.asarray(im, dtype=np.int64)

    @staticmethod
    def eye(n, scale=1):
        return GMat(scale * np.eye(n, dtype=np.int64))

    def __matmul__(self, o):
        return GMat(self.re @ o.re - self.im @ o.im, self.re @ o.im + self.im @ o.re)

    def __eq__(self, o):
        return np.array_equal(self.re, o.re) and np.array_equal(self.im, o.im)

    def scaled(self, c):
        return GMat(c * self.re, c * self.im)

    def adjoint(self):
        return GMat(self.re.T, -self.im.T)

    def maxabs(self):
        return int(max(np.abs(self.re).max(), np.abs(self.im).max()))


_X = GMat([[0, 1], [1, 0]])
_Z = GMat([[1, 0], [0, -1]])
_I2 = GMat.eye(2)


def kron(a, b):
    return GMat(np.kron(a.re, b.re) - np.kron(a.im, b.im), np.kron(a.re, b.im) + np.kron(a.im, b.re))


def pauli_matrix(w, q):
    k, x, z = w
    M = GMat.eye(1)
    for j in range(q):
        A = _I2
        if x >> j & 1:
            A = A @ _X
        if z >> j & 1:
            A = A @ _Z
        M = kron(M, A)
    ph = [(1, 0), (0, 1), (-1, 0), (0, -1)][k % 4]  # i^k
    return GMat(ph[0] * M.re - ph[1] * M.im, ph[0] * M.im + ph[1] * M.re)


def check_matrices(mats, rows, scale=1):
    """mats[v] = scale * X_v with X_v a putative Hermitian involution.
    Returns the list of 0-based rows that fail (commutation or product)."""
    n = mats[0].re.shape[0]
    for M in mats:
        assert M == M.adjoint(), "not Hermitian"
        assert M @ M == GMat.eye(n, scale * scale), "not an involution"
    bad = []
    for i, (S, b) in enumerate(rows):
        ok = all(mats[u] @ mats[v] == mats[v] @ mats[u] for u, v in itertools.combinations(S, 2))
        P = GMat.eye(n)
        for v in S:
            P = P @ mats[v]
        assert P.maxabs() < 2 ** 40
        ok = ok and P == GMat.eye(n, (-1) ** b * scale ** len(S))
        if not ok:
            bad.append(i)
    return bad


# ----------------------------------------------------------------------------
# (b) Peres rays and the real 4-dimensional solutions
# ----------------------------------------------------------------------------
def peres_set():
    out = set()

    def canon(v):
        f = next(c for c in v if c)
        return tuple(c * f for c in v)  # entries are 0, +-1: normalise first nonzero to +1
    for supp in (1, 2, 4):
        for pos in itertools.combinations(range(4), supp):
            for signs in itertools.product((1, -1), repeat=supp):
                v = [0] * 4
                for p, s in zip(pos, signs):
                    v[p] = s
                out.add(canon(v))
    return out, canon


def twice_reflection(v):
    """2(I - 2 v v^T/|v|^2), an integer matrix since |v|^2 in {1,2,4}."""
    n2 = sum(c * c for c in v)
    assert 4 % n2 == 0
    return GMat([[2 * (i == j) - (4 // n2) * v[i] * v[j] for j in range(4)] for i in range(4)])


def orthogonal(a, b):
    return sum(x * y for x, y in zip(a, b)) == 0


def check_rays():
    P, canon = peres_set()
    rays = [PERES_RAYS[v] for v in range(1, 25)]
    assert len(P) == 24 and {canon(v) for v in rays} == P, "rays are not the Peres set"
    bases = [t for t in itertools.combinations(range(24), 4)
             if all(orthogonal(rays[a], rays[b]) for a, b in itertools.combinations(t, 2))]
    five = [t for t in itertools.combinations(range(24), 5)
            if all(orthogonal(rays[a], rays[b]) for a, b in itertools.combinations(t, 2))]
    H = zero_based(HYBRID_ROWS)
    rowsets = {tuple(sorted(S)) for S, _ in H}
    assert len(rowsets) == 18 and rowsets <= set(bases)
    pure = sorted(set(bases) - rowsets)
    mult = sorted({sum(v in S for S, _ in H) for v in range(24)})
    return dict(n_bases=len(bases), n_five=len(five), pure=pure, multiplicities=mult)


def real_witnesses():
    """Exact check of the 4-dim real solutions of H and F (matrices 2H_v)."""
    T = [twice_reflection(PERES_RAYS[v]) for v in range(1, 25)]
    badH = check_matrices(T, zero_based(HYBRID_ROWS), scale=2)
    TF = T + [T[0], T[1], GMat.eye(4, 2)]  # x25 := x1, x26 := x2, x27 := I
    badF = check_matrices(TF, zero_based(FINITE_ROWS), scale=2)
    return badH, badF


# ----------------------------------------------------------------------------
# (d) Alternating forms on the label space and sign feasibility
# ----------------------------------------------------------------------------
class LabelSpace:
    def __init__(self, rows, n):
        self.rows, self.n = rows, n
        basis = {}  # fully reduced row echelon form, pivot = highest bit
        for S, _ in rows:
            m = row_mask(S)
            for h in sorted(basis, reverse=True):
                if m >> h & 1:
                    m ^= basis[h]
            if m:
                h = m.bit_length() - 1
                for k in list(basis):
                    if basis[k] >> h & 1:
                        basis[k] ^= m
                basis[h] = m
        self.rank = len(basis)
        free = [j for j in range(n) if j not in basis]
        self.k = len(free)
        pos = {f: i for i, f in enumerate(free)}
        self.q = []
        for j in range(n):
            m = (1 << j) ^ basis[j] if j in basis else 1 << j
            assert all(t in pos for t in bits_of(m))
            self.q.append(sum(1 << pos[t] for t in bits_of(m)))
        for S, _ in rows:  # every row maps to 0
            acc = 0
            for v in S:
                acc ^= self.q[v]
            assert acc == 0
        self.pairs = list(itertools.combinations(range(self.k), 2))
        self.npairs = len(self.pairs)

    def coef(self, u, w):
        """Linear functional  Omega -> Omega(u, w)  as a bitmask over pairs."""
        c = 0
        for idx, (i, j) in enumerate(self.pairs):
            if ((u >> i & 1) & (w >> j & 1)) ^ ((u >> j & 1) & (w >> i & 1)):
                c |= 1 << idx
        return c

    def matrix(self, e):
        B = [0] * self.k
        for idx in bits_of(e):
            i, j = self.pairs[idx]
            B[i] |= 1 << j
            B[j] |= 1 << i
        return B

    @staticmethod
    def evaluate(B, u, w):
        s = 0
        for i in bits_of(u):
            s ^= B[i]
        return popcount(s & w) & 1

    def corow_constraints(self):
        return [(self.coef(self.q[u], self.q[v]), 0)
                for S, _ in self.rows for u, v in itertools.combinations(S, 2)]

    def sign_constraint(self, D):
        """For a dependency D (bitmask over rows): sum over inversions of the
        concatenated word of Omega(q(w_i), q(w_j)) = XOR of the row bits."""
        word, rhs = [], 0
        for r in bits_of(D):
            S, b = self.rows[r]
            word += sorted(S)
            rhs ^= b
        mask = 0
        for i, j in itertools.combinations(range(len(word)), 2):
            if word[i] > word[j]:
                mask ^= self.coef(self.q[word[i]], self.q[word[j]])
        return mask, rhs

    def realize(self, e):
        """Pauli words W[v] (Hermitian) on rank/2 qubits with commutation form e."""
        B = self.matrix(e)
        U = [1 << i for i in range(self.k)]
        sp = []
        while True:
            pr = next(((a, b) for a, b in itertools.combinations(U, 2) if self.evaluate(B, a, b)), None)
            if pr is None:
                break
            a, b = pr
            sp.append(pr)
            U = [t ^ (a if self.evaluate(B, b, t) else 0) ^ (b if self.evaluate(B, a, t) else 0) for t in U]
            U = [t for t in U if t not in (a, b)]
        q = len(sp)

        def phi(t):
            x = z = 0
            for j, (a, b) in enumerate(sp):
                if self.evaluate(B, t, b):
                    x |= 1 << j
                if self.evaluate(B, a, t):
                    z |= 1 << j
            return x, z
        W = [herm(*phi(t)) for t in self.q]
        for u, v in itertools.combinations(range(self.n), 2):  # symplectic product = form
            assert pcommute(W[u], W[v]) == (self.evaluate(B, self.q[u], self.q[v]) == 0)
        return q, W

    def sign_solve(self, W):
        """Solve for signs s_v so that (-1)^{s_v} W[v] satisfies every row whose
        variables commute.  Returns a full assignment or None."""
        eqs = []
        for S, b in self.rows:
            P = PAULI_I
            for v in S:
                P = pmul(P, W[v])
            assert P[1] == 0 and P[2] == 0 and P[0] in (0, 2)
            eqs.append((row_mask(S), b ^ (P[0] // 2)))
        sol, _, _ = gf2_solve(eqs)
        if sol is None:
            return None
        return [((W[v][0] + 2 * (sol >> v & 1)) % 4, W[v][1], W[v][2]) for v in range(self.n)]


def form_rank(B):
    return gf2_rank(B)


def analyse_forms(rows, n, tag, out):
    t0 = time.time()
    Ls = LabelSpace(rows, n)
    corow = Ls.corow_constraints()
    deps = dependencies(rows)
    signs = [Ls.sign_constraint(D) for D in deps]
    # sanity: the sign constraint of every dependency (not only a basis) is implied
    _, Zb, _ = gf2_solve(corow, Ls.npairs)
    res = dict(label_dim=Ls.k, rank=Ls.rank, n_deps=len(deps), n_pairs=Ls.npairs,
               admissible_dim=len(Zb))
    # Method 1: affine system (co-row equations + dependency sign equations)
    sol, null, combo = gf2_solve(corow + signs, Ls.npairs)
    feasible1 = set()
    if sol is None:
        used = bits_of(combo)
        res["certificate"] = dict(corow_used=sum(1 for i in used if i < len(corow)),
                                  sign_used=[fmt_rows(deps[i - len(corow)]) for i in used if i >= len(corow)])
        # check the certificate: XOR of the used constraints is 0 = 1
        allc = corow + signs
        m = b = 0
        for i in used:
            m ^= allc[i][0]
            b ^= allc[i][1]
        assert m == 0 and b == 1
    else:
        for v in span(null):
            feasible1.add(sol ^ v)
    # Method 2: every admissible form, realized by Pauli words, sign system solved
    feasible2, all_ranks, feas_ranks, witness = set(), {}, {}, {}
    for z in span(Zb):
        B = Ls.matrix(z)
        r = form_rank(B)
        all_ranks[r] = all_ranks.get(r, 0) + 1
        q, W = Ls.realize(z)
        assert 2 * q == r
        A = Ls.sign_solve(W)
        if A is not None:
            feasible2.add(z)
            feas_ranks[r] = feas_ranks.get(r, 0) + 1
            if r not in witness:
                witness[r] = (q, A)
    assert feasible1 == feasible2, "the two feasibility tests disagree"
    # every dependency's sign condition holds on the feasible set (not just a basis)
    for D in span(deps):
        if D:
            m, b = Ls.sign_constraint(D)
            assert all((popcount(m & e) & 1) == b for e in feasible1)
    res.update(all_ranks=dict(sorted(all_ranks.items())), feasible_ranks=dict(sorted(feas_ranks.items())),
               n_feasible=len(feasible1), seconds=round(time.time() - t0, 1))
    return res, witness


# ----------------------------------------------------------------------------
# Magic-square description of the Peres rays; deletion witnesses
# ----------------------------------------------------------------------------
def square_lines():
    rows_ = [[pauli_from_string(s) for s in MAGIC_SQUARE[i]] for i in range(3)]
    cols_ = [[pauli_from_string(MAGIC_SQUARE[i][j]) for i in range(3)] for j in range(3)]
    names = ["row%d" % (i + 1) for i in range(3)] + ["col%d" % (j + 1) for j in range(3)]
    return names, rows_ + cols_


def eigen_data():
    """For each ray: the line of the square of which it is a joint eigenvector,
    and its eigenvalues (+1/-1) on the three operators of that line."""
    names, lines = square_lines()
    mats = [[pauli_matrix(w, 2) for w in L] for L in lines]
    # square sanity: every line is commuting; products +I except col3 = -I
    for li, L in enumerate(lines):
        assert all(pcommute(a, b) for a, b in itertools.combinations(L, 2))
        P = pmul(pmul(L[0], L[1]), L[2])
        assert P == ((2 if names[li] == "col3" else 0), 0, 0)
    data = {}
    for v in range(1, 25):
        vec = GMat([[c] for c in PERES_RAYS[v]])
        found = []
        for li, L in enumerate(mats):
            lam = []
            for M in L:
                w = M @ vec
                if w == vec:
                    lam.append(1)
                elif w == vec.scaled(-1):
                    lam.append(-1)
                else:
                    break
            if len(lam) == 3:
                found.append((li, tuple(lam)))
        assert len(found) == 1, (v, found)
        data[v - 1] = found[0]
    by_line = {}
    for v, (li, lam) in data.items():
        by_line.setdefault(li, []).append(v)
    assert sorted(len(x) for x in by_line.values()) == [4] * 6
    return names, lines, data, by_line


def describe_hybrid_rows(names, data):
    """Each row of H: two rays from a row-basis and two from a column-basis,
    in opposite eigenspaces of the shared square entry."""
    out = []
    for S, b in zero_based(HYBRID_ROWS):
        lines = sorted({data[v][0] for v in S})
        assert len(lines) == 2 and lines[0] < 3 <= lines[1]
        i, j = lines[0], lines[1] - 3
        lam_row = {data[v][1][j] for v in S if data[v][0] == i}
        lam_col = {data[v][1][i] for v in S if data[v][0] == 3 + j}
        assert len(lam_row) == 1 and len(lam_col) == 1 and lam_row != lam_col
        out.append((i, j, lam_row.pop()))
    return out


def selection_assignment(sel, lines, data, by_line):
    """sel[l] = selected ray of line l.  Selected rays get +I; another ray q of
    line l agrees with sel[l] on exactly one operator A of l (common eigenvalue
    lam) and gets -lam*A."""
    W = [None] * 24
    for li, members in by_line.items():
        r = sel[li]
        for qv in members:
            if qv == r:
                W[qv] = PAULI_I
                continue
            agree = [t for t in range(3) if data[qv][1][t] == data[r][1][t]]
            assert len(agree) == 1
            t = agree[0]
            A = lines[li][t]
            W[qv] = pneg(A) if data[r][1][t] == 1 else A
    return W


def hybrid_deletion_witnesses(lines, data, by_line, desc):
    """Run over all 4^6 selections.  Asserts the selection lemma: every row
    product is correct, and the assignment fails row R(i,j,lam) exactly when
    e_ij != f_ij and lam = f_ij, where e_ij (f_ij) is the eigenvalue of the
    square entry A_ij on the selected ray of row-line i (column-line j); the
    failure is then a failure of commutation."""
    H = zero_based(HYBRID_ROWS)
    order = sorted(by_line)
    table = {}
    nsel = 0
    for choice in itertools.product(*[by_line[l] for l in order]):
        nsel += 1
        sel = dict(zip(order, choice))
        W = selection_assignment(sel, lines, data, by_line)
        bad = tuple(check_symbolic(W, H))
        e = {(i, j): data[sel[i]][1][j] for i in range(3) for j in range(3)}
        f = {(i, j): data[sel[3 + j]][1][i] for i in range(3) for j in range(3)}
        pred = tuple(k for k, (i, j, lam) in enumerate(desc) if e[i, j] != f[i, j] and lam == f[i, j])
        assert bad == pred
        for S, b in H:
            P = PAULI_I
            for v in S:
                P = pmul(P, W[v])
            assert P == ((2 * b) % 4, 0, 0)
        for li, members in by_line.items():  # the six pure bases (sign 1) are always satisfied
            assert check_symbolic(W, [(members, 1)]) == []
        table.setdefault(bad, []).append((sel, W))
    assert () not in table  # no selection solves H (consistent with (d))
    return table, nsel


def pauli_examples():
    """The 2-qubit magic square (K_{3,3}) and the 3-qubit pentagram (K_5) as
    graph incidence systems with odd total sign."""
    sq = [[pauli_from_string(s) for s in r] for r in MAGIC_SQUARE]
    lines = [sq[i] for i in range(3)] + [[sq[i][j] for i in range(3)] for j in range(3)]
    pent = [["XXX", "XYY", "YXY", "YYX"], ["XXX", "XII", "IXI", "IIX"], ["XYY", "XII", "IYI", "IIY"],
            ["YXY", "YII", "IXI", "IIY"], ["YYX", "YII", "IYI", "IIX"]]
    out = []
    for L, q in [(lines, 2), ([[pauli_from_string(s) for s in r] for r in pent], 3)]:
        signs = []
        for ws in L:
            mats = [pauli_matrix(w, q) for w in ws]
            assert all(a @ b == b @ a for a, b in itertools.combinations(mats, 2))
            P = GMat.eye(2 ** q)
            for M in mats:
                P = P @ M
            assert P in (GMat.eye(2 ** q), GMat.eye(2 ** q, -1))
            signs.append(0 if P == GMat.eye(2 ** q) else 1)
        # every operator lies on exactly two lines; any two lines share exactly one operator (K5)
        out.append(signs)
    assert out == [[0, 0, 0, 0, 0, 1], [1, 0, 0, 0, 0]]
    return out


def finite_from_hybrid(W, k):
    """Extend a 2-qubit H-assignment failing exactly H-row k to F (27 vars)."""
    if k == 0:
        return W + [W[0], PAULI_I, PAULI_I]          # x25 = x1, x26 = I, x27 = I
    return W + [W[0], W[1], PAULI_I]                  # x25 = x1, x26 = x2, x27 = I


def finite_triple_deletion(W):
    """F minus its last row (x1 x25 x27 = +I), from an H-assignment failing only H-row 1."""
    x26 = pneg(pmul(W[14], W[15]))                    # x26 = -x15 x16
    return W + [PAULI_I, x26, PAULI_I]


def finite_three_qubit_from_selection(W, by_line, data, names):
    """Structured 3-qubit solution of F from a 2-qubit H-assignment failing only
    H-row 1: rays of col1 get (x)Z, rays of col2/col3 with eigenvalue -1 on the
    last operator of their line get (x)X, x25 = x1 (x)X, x26 = x2 (x)X, x27 = I(x)X."""
    Xq = (0, 1 << 2, 0)
    Zq = (0, 0, 1 << 2)
    out = list(W)
    for v in range(24):
        li, lam = data[v]
        if names[li] == "col1":
            out[v] = pmul(out[v], Zq)
        elif names[li] in ("col2", "col3") and lam[2] == -1:
            out[v] = pmul(out[v], Xq)
    return out + [pmul(W[0], Xq), pmul(W[1], Xq), Xq]


# ----------------------------------------------------------------------------
# (f) small lemmas used in the bounds section
# ----------------------------------------------------------------------------
def lemma_quartets():
    """Four subsets of an r-set (r <= 5), each of size >= 2, pairwise symmetric
    differences >= 3: none for r <= 4; for r = 5 every such quartet has empty
    symmetric sum."""
    res = {}
    for r in range(2, 6):
        masks = [m for m in range(1 << r) if popcount(m) >= 2]
        quart = [Q for Q in itertools.combinations(masks, 4)
                 if all(popcount(a ^ b) >= 3 for a, b in itertools.combinations(Q, 2))]
        res[r] = (len(quart), all(Q[0] ^ Q[1] ^ Q[2] ^ Q[3] == 0 for Q in quart))
    assert all(res[r][0] == 0 for r in (2, 3, 4)) and res[5][1]
    return res


def lemma_k5_stars():
    """Edge sets S of K5 that are pairwise intersecting and such that every edge
    of K5 is disjoint from an even number of edges of S: exactly the empty set
    and the five full stars."""
    E = list(itertools.combinations(range(5), 2))
    good = []
    for m in range(1 << 10):
        S = [E[i] for i in bits_of(m)]
        if any(not set(a) & set(b) for a, b in itertools.combinations(S, 2)):
            continue
        if all(sum(1 for f in S if not set(e) & set(f)) % 2 == 0 for e in E):
            good.append(frozenset(S))
    stars = {frozenset(e for e in E if v in e) for v in range(5)}
    assert set(good) == stars | {frozenset()}
    return len(good)


def lemma_six_vertex():
    """Every graph on 6 vertices with minimum degree >= 3 that contains a K5 or
    a K5 with one edge subdivided also contains K_{3,3} as a subgraph."""
    V = range(6)
    E = list(itertools.combinations(V, 2))
    k33 = []
    for A in itertools.combinations(V, 3):
        if 0 in A:
            Bs = [v for v in V if v not in A]
            k33.append({tuple(sorted((a, b))) for a in A for b in Bs})
    count = 0
    for m in range(1 << 15):
        G = {E[i] for i in bits_of(m)}
        deg = [sum(v in e for e in G) for v in V]
        if min(deg) < 3:
            continue
        has_k5 = False
        for c in itertools.combinations(V, 5):
            K = set(itertools.combinations(c, 2))
            if K <= G:
                has_k5 = True
                break
            w = [v for v in V if v not in c][0]
            for e in K:  # subdivide e through w
                if (K - {e}) <= G and tuple(sorted((e[0], w))) in G and tuple(sorted((e[1], w))) in G:
                    has_k5 = True
                    break
            if has_k5:
                break
        if has_k5:
            count += 1
            assert any(K <= G for K in k33)
    return count


# ----------------------------------------------------------------------------
# main
# ----------------------------------------------------------------------------
def fmt_rows(D):
    return "{" + ",".join("R%d" % (r + 1) for r in bits_of(D)) + "}"


def main():
    T0 = time.time()
    F = zero_based(FINITE_ROWS)
    H = zero_based(HYBRID_ROWS)
    print("free_check.py: binary LCS  F (27 variables, 19 rows)  and  H (24 variables, 18 rows)")
    assert all(len(set(S)) == len(S) for S, _ in F + H)
    assert sorted({v for S, _ in F for v in S}) == list(range(27))
    assert sorted({v for S, _ in H for v in S}) == list(range(24))
    print("row sizes F:", sorted({len(S) for S, _ in F}), " H:", sorted({len(S) for S, _ in H}))

    # (a) classical
    print("\n(a) classical (GF(2)) satisfiability")
    for tag, R in (("F", F), ("H", H)):
        sol, combo = classical_solution(R)
        D = smallest_odd_dependency(R)
        assert sol is None and D is not None
        print("  %s: inconsistent; incidence rank %d, dependency space dim %d; a smallest odd dependency (%d rows): %s"
              % (tag, gf2_rank([row_mask(S) for S, _ in R]), len(dependencies(R)), popcount(D), fmt_rows(D)))
    for tag, R in (("F", F), ("H", H)):
        cl = [i for i in range(len(R)) if classical_solution(R[:i] + R[i + 1:])[0] is not None]
        print("  %s: single-row deletions that become classically satisfiable: %s"
              % (tag, ["R%d" % (i + 1) for i in cl]))

    # (b) Peres rays and real 4-dim solutions
    print("\n(b) explicit 4-dimensional solutions (exact integer matrices 2H_v, H_v = I - 2 v v^T/|v|^2)")
    info = check_rays()
    print("  rays 1..24 are the 24 Peres rays; orthogonal 4-subsets among them: %d (18 rows of H + %d others);"
          " orthogonal 5-subsets: %d; each ray lies in %s rows of H"
          % (info["n_bases"], len(info["pure"]), info["n_five"], info["multiplicities"]))
    print("  the 6 bases not used by H:", [[v + 1 for v in t] for t in info["pure"]])
    badH, badF = real_witnesses()
    assert badH == [] and badF == []
    print("  H: 24 reflections satisfy all 18 rows (symmetric, (2H)^2=4I, co-row commutation, products -16I): PASS")
    print("  F: x1..x24 as for H, x25:=x1, x26:=x2, x27:=I satisfy all 19 rows: PASS")

    # (c)
    print("\n(c) dimensions 1-3: dim 1 excluded by (a); dims 2 and 3 excluded by the written lemmas"
          " (determinant parity, shared eigenframe in dimension 2). Hence d_unitary(F) = d_unitary(H) = 4.")

    # magic-square description
    names, lines, data, by_line = eigen_data()
    desc = describe_hybrid_rows(names, data)
    print("\n    magic square (A(x)B written AB):", " / ".join(" ".join(r) for r in MAGIC_SQUARE))
    print("    pure bases (joint eigenbases of the six lines):",
          ", ".join("%s:%s" % (names[l], [v + 1 for v in sorted(by_line[l])]) for l in sorted(by_line)))
    print("    rows of H as (square cell (i,j), eigenvalue of the cell on its two row-basis rays):",
          " ".join("R%d=(%d,%d,%+d)" % (k + 1, i + 1, j + 1, lam) for k, (i, j, lam) in enumerate(desc)))

    # (d) forms
    print("\n(d) alternating forms on the label space L = GF(2)^n / rowspace")
    resF, witF = analyse_forms(F, 27, "F", None)
    resH, witH = analyse_forms(H, 24, "H", None)
    for tag, res in (("F", resF), ("H", resH)):
        print("  %s: dim L = %d; %d form coordinates; %d dependency sign equations (basis); admissible forms"
              " (vanishing on co-row pairs) = 2^%d" % (tag, res["label_dim"], res["n_pairs"], res["n_deps"],
                                                        res["admissible_dim"]))
        print("     admissible forms by rank:", res["all_ranks"])
        print("     sign-feasible forms by rank:", res["feasible_ranks"] or "{} (none)",
              " total", res["n_feasible"], " [two independent methods agree; %ss]" % res["seconds"])
        if "certificate" in res:
            c = res["certificate"]
            print("     infeasibility certificate: %d co-row equations + the sign equation(s) of the dependency %s"
                  " sum to 0 = 1" % (c["corow_used"], " and ".join(c["sign_used"])))
    assert min(resF["feasible_ranks"]) == 6 and resH["n_feasible"] == 0
    assert all(resF["feasible_ranks"].get(r, 0) == 0 for r in (0, 2, 4))
    q, A = witF[6]
    mats = [pauli_matrix(w, q) for w in A]
    assert check_matrices(mats, F) == []
    print("  F: no feasible form of rank <= 4, so no Pauli/central solution of dimension < 8;")
    print("     a rank-6 form realized on 3 qubits, checked as 8x8 matrices: PASS")
    print("     => d_Pauli(F) = d_central(F) = 8;  H: no Pauli and no central solution in any dimension")

    # structured 3-qubit witness
    table, nsel = hybrid_deletion_witnesses(lines, data, by_line, desc)
    good3 = []
    for sel, W in table.get((0,), []):
        W3 = finite_three_qubit_from_selection(W, by_line, data, names)
        if check_symbolic(W3, F) == []:
            good3.append(W3)
    print("  structured 3-qubit rule (from 2-qubit H-assignments failing only R1): works for %d of %d such assignments"
          % (len(good3), len(table.get((0,), []))))
    if good3:
        W3 = good3[0]
        assert check_matrices([pauli_matrix(w, 3) for w in W3], F) == []
        print("     example (x1..x27), checked as 8x8 matrices:")
        print("     " + " ".join("x%d=%s" % (v + 1, pauli_to_string(W3[v], 3)) for v in range(27)))
    qq = q
    print("  enumerated witness (x1..x27):", " ".join("x%d=%s" % (v + 1, pauli_to_string(A[v], qq)) for v in range(27)))

    # (e) deletions
    print("\n(e) single-row deletions")
    print("  H: %d selections (one ray per pure basis -> +I, other rays -> signed square entries);"
          " none solves H; failing-row patterns realized: %d" % (nsel, len(table)))
    print("     selection lemma verified for all %d: products always correct; R(i,j,lam) fails (by"
          " non-commutation) iff e_ij != f_ij and lam = f_ij" % nsel)
    witH_del = {}
    for k in range(18):
        cands = table.get((k,), [])
        assert cands, "no selection fails exactly row %d" % (k + 1)
        sel, W = cands[0]
        mats = [pauli_matrix(w, 2) for w in W]
        assert check_matrices(mats, H) == [k]
        witH_del[k] = W
    print("     every selection assignment also satisfies the six pure bases (as rows with b = 1)")
    print("  H: each of the 18 deletions has a 2-qubit (4x4) Pauli solution failing exactly the deleted row: PASS")
    okF = []
    for k in range(19):
        if k == 18:
            W = None
            for sel, Wh in table[(0,)]:
                cand = finite_triple_deletion(Wh)
                if check_symbolic(cand, F) == [18]:
                    W = cand
                    break
        else:
            W = finite_from_hybrid(witH_del[k], k)
        assert W is not None
        mats = [pauli_matrix(w, 2) for w in W]
        assert check_matrices(mats, F) == [k], k
        okF.append(k)
    sol, _ = classical_solution(F[:1] + F[2:])
    scal = [GMat([[(-1) ** (sol >> v & 1)]]) for v in range(27)]
    assert check_matrices(scal, F) == [1]
    print("  F: each of the 19 deletions has a 2-qubit Pauli solution failing exactly the deleted row: PASS")
    print("     (deleting R1..R18: the H-solution for the same row, x25:=x1, x26:=x2 (x26:=I if R1), x27:=I;"
          " deleting R19: x25:=I, x26:=-x15x16, x27:=I)")
    print("  F minus R2 is classically satisfiable (scalar solution checked); signs x1..x27:",
          "".join("-" if sol >> v & 1 else "+" for v in range(27)))
    print("  => every proper row-subsystem of F or H has d_Pauli <= 4 and d_unitary in {1,4}: no gap")

    # (f) lemmas
    print("\n(f) finite lemmas for the small-system bounds")
    print("  magic square row/column signs (rows 1-3, cols 1-3):", pauli_examples()[0],
          "; pentagram line signs:", pauli_examples()[1], "(checked as matrices)")
    lq = lemma_quartets()
    print("  quartets of >=2-subsets with pairwise distance >=3 on r points:",
          {r: lq[r][0] for r in lq}, "; on 5 points all have zero sum:", lq[5][1])
    print("  K5 edge sets, pairwise intersecting, every edge disjoint from an even number of them:",
          lemma_k5_stars(), "(empty set + 5 stars)")
    print("  6-vertex graphs of min degree >= 3 containing K5 or subdivided K5: %d, all contain K_{3,3}"
          % lemma_six_vertex())

    print("\nALL CHECKS PASSED  (%.1f s)" % (time.time() - T0))
    return 0


if __name__ == "__main__":
    sys.exit(main())
