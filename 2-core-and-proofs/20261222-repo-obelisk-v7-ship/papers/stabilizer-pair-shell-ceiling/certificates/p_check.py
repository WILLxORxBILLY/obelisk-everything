#!/usr/bin/env python3
"""Checks for the section on the complex doubled cube (pair-shell separation).

Run:  python3 -B p_check.py > p_check.out
Single-threaded; standard library plus numpy.  Exact parts use integers and
fractions.Fraction; parts marked NUMERICAL use floating point with stated tolerances.
Every check raises AssertionError on failure; the last line is "ALL CHECKS PASSED".
"""
import os
for _v in ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS",
           "VECLIB_MAXIMUM_THREADS", "NUMEXPR_NUM_THREADS"):
    os.environ[_v] = "1"
import itertools
import math
import random
from fractions import Fraction as Fr
import numpy as np

random.seed(20261217)
RNG = np.random.default_rng(20261217)
TOL = 1e-9

# Some numpy builds linked against Apple Accelerate raise spurious floating-point
# status flags inside matmul.  Check matmul against a BLAS-free evaluation, then
# silence the flags.  NaN or overflow would still make the assertions below fail,
# since every comparison with NaN is False.
_A = RNG.normal(size=(64, 64)) + 1j * RNG.normal(size=(64, 64))
_B = RNG.normal(size=(64, 64)) + 1j * RNG.normal(size=(64, 64))
with np.errstate(all="ignore"):
    _C1 = _A @ _B
_C2 = np.array([[sum(_A[i, k] * _B[k, j] for k in range(64)) for j in range(64)] for i in range(64)])
assert np.allclose(_C1, _C2) and np.all(np.isfinite(_C1))
np.seterr(all="ignore")
print("numpy", np.__version__, ": matmul agrees with a BLAS-free evaluation; FP status flags silenced")


def pc(x):
    return bin(x).count("1")


def header(s):
    print()
    print("=" * 78)
    print(s)
    print("=" * 78)


# ---------------------------------------------------------------------------
# The form B_r.  Sites 0..m-1 are L_x (x in F_2^r), sites m..2m-1 are R_y.
# B(L_x, R_y) = 1 iff wt(x+y) = 1; all other entries 0.
# ---------------------------------------------------------------------------
def cube_form(r):
    m = 1 << r
    n = 2 * m
    rows = [0] * n
    for x in range(m):
        for i in range(r):
            y = x ^ (1 << i)
            rows[x] |= 1 << (m + y)
            rows[m + y] |= 1 << x
    return m, n, rows


def matching_form(r):
    m = 1 << r
    n = 2 * m
    rows = [0] * n
    for x in range(m):
        rows[x] |= 1 << (m + x)
        rows[m + x] |= 1 << x
    return m, n, rows


def Bbit(rows, a, b):
    return (rows[a] >> b) & 1


def cmp_bit(rows, s, t):
    (a, b), (c, d) = s, t
    return Bbit(rows, a, c) ^ Bbit(rows, a, d) ^ Bbit(rows, b, c) ^ Bbit(rows, b, d)


def rank2(vecs):
    piv = {}
    rk = 0
    for v in vecs:
        x = v
        while x:
            h = x.bit_length() - 1
            if h in piv:
                x ^= piv[h]
            else:
                piv[h] = x
                rk += 1
                break
    return rk


def components(n, rows):
    seen = [False] * n
    comps = []
    for s in range(n):
        if seen[s]:
            continue
        stack = [s]
        seen[s] = True
        c = []
        while stack:
            v = stack.pop()
            c.append(v)
            w = rows[v]
            while w:
                u = (w & -w).bit_length() - 1
                w &= w - 1
                if not seen[u]:
                    seen[u] = True
                    stack.append(u)
        comps.append(sorted(c))
    return comps


# ---------------------------------------------------------------------------
header("[1] Structure of B_r (exact)")
for r in range(1, 9):
    m, n, rows = cube_form(r)
    # symmetric, zero diagonal
    for a in range(n):
        assert Bbit(rows, a, a) == 0
        for b in range(n):
            assert Bbit(rows, a, b) == Bbit(rows, b, a)
    deg = {pc(rows[a]) for a in range(n)}
    assert deg == {r}
    maxco = max(pc(rows[a] & rows[b]) for a in range(n) for b in range(a + 1, n))
    assert maxco <= 2
    if r >= 2:
        assert maxco == 2
    comps = components(n, rows)
    assert len(comps) == 2 and all(len(c) == m for c in comps)
    # each component: L_x with wt(x) of one parity, R_y with the other parity
    rkB = rank2(rows)
    A = [rows[x] >> m for x in range(m)]           # biadjacency rows over F_2
    rkA = rank2(A)
    # A^2 = r I over F_2 (A symmetric)
    for x in range(m):
        for z in range(m):
            v = pc(A[x] & A[z]) % 2
            assert v == ((r % 2) if x == z else 0)
    assert rkB == 2 * rkA
    if r % 2 == 1:
        assert rkB == n
    counts = dict(LL=0, RR=0, inc=0, far=0)
    if r <= 6:
        for a in range(n):
            for b in range(a + 1, n):
                if b < m:
                    counts["LL"] += 1
                elif a >= m:
                    counts["RR"] += 1
                elif Bbit(rows, a, b):
                    counts["inc"] += 1
                else:
                    counts["far"] += 1
        assert counts == dict(LL=m * (m - 1) // 2, RR=m * (m - 1) // 2, inc=m * r, far=m * (m - r))
    print(f"r={r}: n={n}, r-regular, max codegree={maxco}, components=2 of size {m}, "
          f"rank_F2(B_r)={rkB}, rank_F2(A)={rkA}, A^2=rI mod 2"
          + (f", classes LL/RR/inc/far={counts['LL']}/{counts['RR']}/{counts['inc']}/{counts['far']}"
             if r <= 6 else ""))
print("PASS [1]")


# ---------------------------------------------------------------------------
# Vector family (exact).
# ---------------------------------------------------------------------------
def edge_corr(r, x, i, z, j):
    """<f_{x,i}, f_{z,j}> exactly, f_{x,i}(Z) = 2*1[Z_i=1]*(-1)^{Z.x}, Z_k iid Bernoulli(1/4)."""
    tot = Fr(4)
    d = x ^ z
    for k in range(r):
        def g(Zk):
            val = 1
            if k == i:
                val *= (1 if Zk == 1 else 0)
            if k == j:
                val *= (1 if Zk == 1 else 0)
            if (d >> k) & 1 and Zk == 1:
                val = -val
            return val
        tot *= Fr(3, 4) * g(0) + Fr(1, 4) * g(1)
    return tot


def edge_corr_brute(r, x, i, z, j):
    tot = Fr(0)
    for Z in range(1 << r):
        w = Fr(1)
        for k in range(r):
            w *= Fr(1, 4) if (Z >> k) & 1 else Fr(3, 4)
        fi = 2 * ((Z >> i) & 1) * (-1) ** pc(Z & x)
        fj = 2 * ((Z >> j) & 1) * (-1) ** pc(Z & z)
        tot += w * fi * fj
    return tot


TAGS = [1, 2, 3]  # nonzero elements of F_2^2 encoded as 2-bit integers


def seeds(r):
    """All (tags, bucket): tags in {1,2,3}^r, bucket in {0,1,2,3}; list of (tagtuple, b)."""
    return [(c, b) for c in itertools.product(TAGS, repeat=r) for b in range(4)]


def label(c, x):
    v = 0
    for k, t in enumerate(c):
        if (x >> k) & 1:
            v ^= t
    return v


def event_mask(r, S, x, y):
    mask = 0
    for idx, (c, b) in enumerate(S):
        if label(c, x) == b and label(c, y) == b:
            mask |= 1 << idx
    return mask


def requests(r):
    m, n, rows = cube_form(r)
    reqs = [(a, b) for a in range(n) for b in range(a + 1, n)]
    cls = {}
    for (a, b) in reqs:
        if b < m:
            cls[(a, b)] = "LL"
        elif a >= m:
            cls[(a, b)] = "RR"
        elif Bbit(rows, a, b):
            cls[(a, b)] = "inc"
        else:
            cls[(a, b)] = "far"
    return m, n, rows, reqs, cls


def inc_param(m, a, b):
    x, y = a, b - m
    d = x ^ y
    i = d.bit_length() - 1
    assert d == 1 << i
    return x, i


header("[2] Vector certificate: unit vectors, orthogonality on every anticommuting pair, "
       "overlap >= 1 with a direction of squared norm 1+1+9+18 = 29 (exact)")
for r in range(1, 6):
    m, n, rows, reqs, cls = requests(r)
    by = {k: [s for s in reqs if cls[s] == k] for k in ("LL", "RR", "inc", "far")}
    # within LL and RR every comparison bit vanishes
    for k in ("LL", "RR"):
        for s, t in itertools.combinations_with_replacement(by[k], 2):
            assert cmp_bit(rows, s, t) == 0
    # incident block
    if r <= 4:
        for (x, i), (z, j) in itertools.product([(x, i) for x in range(m) for i in range(r)], repeat=2):
            if (x * r + i) <= (z * r + j):
                assert edge_corr(r, x, i, z, j) == edge_corr_brute(r, x, i, z, j)
    vals = set()
    nanti_inc = 0
    for s in by["inc"]:
        x, i = inc_param(m, *s)
        assert edge_corr(r, x, i, x, i) == 1           # ||f|| = 1, so ||v|| = 1/9 + 8/9 = 1
    for s, t in itertools.combinations(by["inc"], 2):
        if cmp_bit(rows, s, t):
            x, i = inc_param(m, *s)
            z, j = inc_param(m, *t)
            F = edge_corr(r, x, i, z, j)
            vals.add(F)
            assert Fr(1, 9) + Fr(8, 9) * F == 0
            nanti_inc += 1
    assert vals <= {Fr(-1, 8)}
    # far block
    S = seeds(r)
    N = len(S)
    masks = {s: event_mask(r, S, s[0], s[1] - m) for s in by["far"]}
    minhit = min(pc(mk) for mk in masks.values())
    for s, mk in masks.items():
        assert 18 * pc(mk) >= N                         # overlap sqrt(18|E|/N) >= 1
    nanti_far = 0
    farlist = by["far"]
    for ia in range(len(farlist)):
        s = farlist[ia]
        ms = masks[s]
        for ib in range(ia + 1, len(farlist)):
            t = farlist[ib]
            if cmp_bit(rows, s, t):
                assert ms & masks[t] == 0
                nanti_far += 1
    # cross-class anticommuting pairs need nothing: blocks are orthogonal
    print(f"r={r}: requests={len(reqs)}; anticommuting incident pairs={nanti_inc} "
          f"(all with <f,f'> = -1/8); anticommuting far pairs={nanti_far} (all disjoint events); "
          f"min far hit probability={Fr(minhit, N)} >= 1/18")
print("direction squared norm = 1 + 1 + 9 + 18 =", 1 + 1 + 9 + 18)
print("PASS [2]")


# ---------------------------------------------------------------------------
def family_matrix(r):
    """Float matrix of the vector family (rows = requests in canonical order)."""
    m, n, rows, reqs, cls = requests(r)
    S = seeds(r)
    N = len(S)
    dimI = 1 + (1 << r)
    dim = 2 + dimI + N
    V = np.zeros((len(reqs), dim))
    pZ = np.array([0.25 ** pc(Z) * 0.75 ** (r - pc(Z)) for Z in range(1 << r)])
    for k, s in enumerate(reqs):
        c = cls[s]
        if c == "LL":
            V[k, 0] = 1
        elif c == "RR":
            V[k, 1] = 1
        elif c == "inc":
            x, i = inc_param(m, *s)
            V[k, 2] = 1 / 3
            f = np.array([2 * ((Z >> i) & 1) * (-1) ** pc(Z & x) for Z in range(1 << r)]) * np.sqrt(pZ)
            V[k, 3:3 + (1 << r)] = math.sqrt(8) / 3 * f
        else:
            mk = event_mask(r, S, s[0], s[1] - m)
            idx = [b for b in range(N) if (mk >> b) & 1]
            V[k, 2 + dimI + np.array(idx)] = 1 / math.sqrt(len(idx))
    h = np.zeros(dim)
    h[0] = 1
    h[1] = 1
    h[2] = 3
    h[2 + dimI:] = math.sqrt(18 / N)
    return reqs, cls, rows, V, h


def proj_simplex(v):
    u = np.sort(v)[::-1]
    css = np.cumsum(u)
    k = np.nonzero(u * np.arange(1, len(v) + 1) > (css - 1))[0][-1]
    tau = (css[k] - 1) / (k + 1)
    return np.maximum(v - tau, 0)


header("[3] NUMERICAL: ||sum_s q_s v_s||^2 >= 1/29 for random distributions q; "
       "certified lower bound for this fixed family by a convexity certificate")
for r in range(2, 6):
    reqs, cls, rows, V, h = family_matrix(r)
    Gm = V @ V.T
    assert abs(h @ h - 29) < TOL
    assert np.all(np.abs(np.diag(Gm) - 1) < TOL)
    assert np.all(V @ h >= 1 - TOL)
    # orthogonality on anticommuting pairs (float re-check)
    m = 1 << r
    worst_orth = 0.0
    for a in range(len(reqs)):
        for b in range(a + 1, len(reqs)):
            if cmp_bit(rows, reqs[a], reqs[b]):
                worst_orth = max(worst_orth, abs(Gm[a, b]))
    assert worst_orth < TOL
    L = len(reqs)
    minval = 1e9
    kinds = 0
    for trial in range(400):
        mode = trial % 5
        if mode == 0:
            q = RNG.dirichlet(np.ones(L))
        elif mode == 1:
            q = RNG.dirichlet(0.05 * np.ones(L))
        elif mode == 2:
            q = np.zeros(L)
            sup = RNG.choice(L, size=min(L, 1 + trial % 7), replace=False)
            q[sup] = RNG.random(len(sup))
            q /= q.sum()
        elif mode == 3:
            cl = ["LL", "RR", "inc", "far"][trial % 4]
            q = np.array([1.0 if cls[s] == cl else 0.0 for s in reqs])
            q /= q.sum()
        else:
            w = RNG.random(4)
            q = np.array([w[["LL", "RR", "inc", "far"].index(cls[s])] for s in reqs])
            q /= q.sum()
        val = q @ Gm @ q
        minval = min(minval, val)
        assert val >= 1 / 29 - TOL
        kinds += 1
    # projected gradient for min_q q^T G q over the simplex, and the certificate
    # q'^T G q' >= 2 min_s (G q)_s - q^T G q valid for every q' (G is PSD).
    q = np.ones(L) / L
    step = 1.0 / max(np.linalg.eigvalsh(Gm)[-1], 1e-12)
    for it in range(4000):
        q = proj_simplex(q - step * (Gm @ q))
    up = q @ Gm @ q
    lb = 2 * np.min(Gm @ q) - up
    print(f"r={r}: {kinds} random q, min ||sum q v||^2 = {minval:.6f}; "
          f"optimised q: {up:.6f}; certified lower bound {lb:.6f}; 1/29 = {1/29:.6f}")
    assert lb >= 1 / 29 - 1e-7
print("PASS [3]")


# ---------------------------------------------------------------------------
header("[4] Fourth-moment inequality tr(M^4) <= 3 r tr(M^2) for sparse supports (exact)")
for r in range(1, 11):
    m, n, rows = cube_form(r)
    nb = [[v for v in range(n) if (rows[a] >> v) & 1] for a in range(n)]
    t2 = sum(len(x) for x in nb)
    t4 = 0
    for a in range(n):
        cnt = {}
        for v in nb[a]:
            for w in nb[v]:
                cnt[w] = cnt.get(w, 0) + 1
        t4 += sum(c * c for c in cnt.values())
    assert t2 == n * r and t4 == n * (3 * r * r - 2 * r)
    assert t4 <= 3 * r * t2
    print(f"r={r}: adjacency: tr A^2 = n r = {t2}, tr A^4 = n(3r^2-2r) = {t4}, ratio = {Fr(t4, t2)} = 3r-2")
for r in range(2, 7):
    m, n, rows = cube_form(r)
    edges = [(a, b) for a in range(n) for b in range(a + 1, n) if (rows[a] >> b) & 1]
    K = 7
    worst = Fr(0)
    for trial in range(60):
        Mi = np.zeros((n, n), dtype=np.int64)
        for (a, b) in edges:
            v = int(RNG.integers(-K, K + 1)) if trial % 3 else int(RNG.choice([-K, K]))
            Mi[a, b] = Mi[b, a] = v
        M2 = Mi @ Mi
        tr2 = int(np.trace(M2))
        tr4 = int(np.sum(M2 * M2))
        assert tr4 <= 3 * r * K * K * tr2        # i.e. tr(M^4) <= 3 r tr(M^2) for M = Mi/K
        if tr2:
            worst = max(worst, Fr(tr4, K * K * tr2 * r))
    print(f"r={r}: 60 random integer instances (entries in [-7,7]/7 on edges): "
          f"max tr(M^4)/(r tr(M^2)) = {float(worst):.4f} <= 3")
print("PASS [4]")


# ---------------------------------------------------------------------------
# Pauli realisations.
# ---------------------------------------------------------------------------
def explicit_realisation(r):
    """P_{L_x} = Z on qubit x, P_{R_y} = product of X over the neighbours of R_y; 2^r qubits."""
    m, n, rows = cube_form(r)
    gens = []
    for x in range(m):
        gens.append((0, 1 << x))
    for y in range(m):
        a = 0
        for j in range(r):
            a |= 1 << (y ^ (1 << j))
        gens.append((a, 0))
    return m, gens


def minimal_realisation(n, rows):
    """Symplectic reduction: vectors c_v in F_2^{2k}, k = rank/2, with symplectic form = B."""
    def Bf(x, y):
        tot = 0
        xx = x
        while xx:
            i = (xx & -xx).bit_length() - 1
            xx &= xx - 1
            tot ^= pc(rows[i] & y) & 1
        return tot
    pool = [1 << v for v in range(n)]
    pairs = []
    while True:
        found = None
        for ia in range(len(pool)):
            for ib in range(ia + 1, len(pool)):
                if Bf(pool[ia], pool[ib]):
                    found = (ia, ib)
                    break
            if found:
                break
        if not found:
            break
        f, g = pool[found[0]], pool[found[1]]
        rest = [pool[k] for k in range(len(pool)) if k not in found]
        new = []
        for hh in rest:
            h2 = hh
            if Bf(hh, g):
                h2 ^= f
            if Bf(f, hh):
                h2 ^= g
            new.append(h2)
        pool = new
        pairs.append((f, g))
    k = len(pairs)
    gens = []
    for v in range(n):
        x = 1 << v
        a = 0
        b = 0
        for t, (f, g) in enumerate(pairs):
            if Bf(x, g):
                a |= 1 << t
            if Bf(f, x):
                b |= 1 << t
        gens.append((a, b))
    return k, gens


def symp(p, q):
    return (pc(p[0] & q[1]) + pc(p[1] & q[0])) & 1


def pauli_matrix(nq, a, b):
    """Hermitian Pauli i^{|a&b|} X^a Z^b as a dense matrix."""
    d = 1 << nq
    M = np.zeros((d, d), dtype=complex)
    ph = 1j ** pc(a & b)
    for k in range(d):
        # (X^a Z^b psi)[k] = (-1)^{|b & (k^a)|} psi[k^a]
        M[k, k ^ a] = ph * (-1) ** pc(b & (k ^ a))
    return M


def check_realisation(n, rows, nq, gens, dense=True):
    for v in range(n):
        for w in range(n):
            assert symp(gens[v], gens[w]) == Bbit(rows, v, w)
    if dense:
        P = [pauli_matrix(nq, *g) for g in gens]
        I = np.eye(1 << nq)
        for v in range(n):
            assert np.allclose(P[v], P[v].conj().T) and np.allclose(P[v] @ P[v], I)
        for v in range(n):
            for w in range(n):
                sgn = -1 if Bbit(rows, v, w) else 1
                assert np.allclose(P[v] @ P[w], sgn * P[w] @ P[v])
        return P
    return None


def edge_ops(r, P):
    m, n, rows = cube_form(r)
    E = []
    U = []
    for a in range(m):
        for b in range(m, n):
            if (rows[a] >> b) & 1:
                E.append((a, b))
                Ue = 1j * P[a] @ P[b]
                assert np.allclose(Ue, Ue.conj().T)
                assert np.allclose(Ue @ Ue, np.eye(Ue.shape[0]))
                U.append(Ue)
    return E, U


def g_exhaustive(U, q):
    best = 0.0
    k = len(U)
    for mask in range(1 << (k - 1)):
        X = sum((q[e] * (-1 if (mask >> e) & 1 else 1)) * U[e] for e in range(k))
        ev = np.linalg.eigvalsh(X)
        best = max(best, max(abs(ev[0]), abs(ev[-1])))
    return best


def g_alternating(U, q, restarts, iters=200):
    d = U[0].shape[0]
    best = 0.0
    for _ in range(restarts):
        u = RNG.normal(size=d) + 1j * RNG.normal(size=d)
        u /= np.linalg.norm(u)
        val = -1
        for _ in range(iters):
            ex = np.array([np.real(np.vdot(u, Ue @ u)) for Ue in U])
            sg = np.where(ex >= 0, 1.0, -1.0)
            new = float(np.sum(q * np.abs(ex)))
            if new <= val + 1e-13:
                break
            val = new
            X = sum(q[e] * sg[e] * U[e] for e in range(len(U)))
            w, Vv = np.linalg.eigh(X)
            u = Vv[:, -1]
        best = max(best, val)
    return best


header("[5] Pauli realisations of B_r (exact commutation; NUMERICAL operator identities)")
REAL = {}
for r in range(1, 5):
    m, n, rows = cube_form(r)
    nq_e, gens_e = explicit_realisation(r)
    check_realisation(n, rows, nq_e, gens_e, dense=False)
    k, gens_m = minimal_realisation(n, rows)
    assert 2 * k == rank2(rows)
    P = check_realisation(n, rows, k, gens_m, dense=True)
    REAL[r] = (k, P)
    print(f"r={r}: explicit realisation on {nq_e} qubits has commutation matrix B_r (symplectic check); "
          f"minimal realisation on {k} qubits (dense checks: Hermitian, square I, commutation signs)")
# explicit realisation dense check for r <= 2
for r in (1, 2):
    m, n, rows = cube_form(r)
    nq_e, gens_e = explicit_realisation(r)
    Pe = check_realisation(n, rows, nq_e, gens_e, dense=True)
    REAL[("explicit", r)] = (nq_e, Pe)
print("PASS [5]")


# ---------------------------------------------------------------------------
header("[6] Real Gram compression of a state (the hypotheses of the formal single-state bound) "
       "and the chain nuclear norm -> interpolation -> fourth moment -> mean bound (NUMERICAL)")


def gram_checks(r, P, u, sig):
    m, n, rows = cube_form(r)
    T = [P[v] if v < m else 1j * P[v] for v in range(n)]
    Tu = np.array([T[v] @ u for v in range(n)])
    A = np.real(Tu.conj() @ Tu.T)            # A_vw = Re <T_v u, T_w u>
    ev = np.linalg.eigvalsh(A)
    assert ev[0] > -1e-9
    assert np.allclose(np.diag(A), 1)
    for v in range(n):
        for w in range(n):
            if (v < m) != (w < m) and not Bbit(rows, v, w):
                assert abs(A[v, w]) < 1e-9          # vanishing cross correlations
    side = np.array([v < m for v in range(n)])
    Mm = np.where(side[:, None] != side[None, :], A, 0.0)
    Pm = A - Mm
    D = np.diag(np.where(side, 1.0, -1.0))
    assert np.linalg.eigvalsh(Pm - Mm)[0] > -1e-9 and np.allclose(Pm - Mm, D @ A @ D)
    lam = np.linalg.eigvalsh(Mm)
    nuc = np.sum(np.abs(lam))
    S = np.sum(lam ** 2)
    Q = np.sum(lam ** 4)
    assert nuc <= n + 1e-9
    assert S ** 3 <= n * n * Q * (1 + 1e-9) + 1e-9
    assert Q <= 3 * r * S * (1 + 1e-9) + 1e-9
    mean = np.sum(np.abs(Mm)) / (n * r)
    assert mean ** 4 * r <= 3 + 1e-9
    # signed sum of the formal statement equals <u, X_sigma u> for the edge distribution
    E = [(a, b) for a in range(m) for b in range(m, n) if Bbit(rows, a, b)]
    s = np.zeros((n, n))
    for e, (a, b) in enumerate(E):
        s[a, b] = sig[e]
        s[b, a] = -sig[e]
    tot = 0.0
    for i in range(n):
        for j in range(n):
            if Bbit(rows, i, j):
                tot += s[i, j] * np.real(np.vdot(u, T[i] @ (T[j] @ u)))
    X = sum((2.0 / (n * r)) * sig[e] * (1j * P[a] @ P[b]) for e, (a, b) in enumerate(E))
    lhs = tot / (n * r)
    rhs = np.real(np.vdot(u, X @ u))
    assert abs(lhs - rhs) < 1e-9
    assert abs(rhs) <= mean + 1e-9
    return nuc, S, Q, mean


for r in (2, 3, 4):
    k, P = REAL[r]
    m, n, rows = cube_form(r)
    ne = n * r // 2
    worst = 0.0
    for trial in range(40 if r < 4 else 20):
        d = P[0].shape[0]
        u = RNG.normal(size=d) + 1j * RNG.normal(size=d)
        u /= np.linalg.norm(u)
        sig = RNG.choice([-1.0, 1.0], size=ne)
        nuc, S, Q, mean = gram_checks(r, P, u, sig)
        worst = max(worst, mean ** 4 * r)
    print(f"r={r}: random states: P+-M PSD, tr P = n, sum|lambda(M)| <= n, S^3 <= n^2 tr M^4, "
          f"tr M^4 <= 3 r S, max (sum|M|/(n r))^4 r = {worst:.4f} <= 3; "
          f"signed sum identity with <u, X_sigma u> holds")
print("PASS [6]")


# ---------------------------------------------------------------------------
header("[7] g(q_edge) = max over signs of ||sum_e q_e sigma_e U_e|| for the uniform "
       "distribution on incident pairs, against min{1,(3/r)^(1/4)} (NUMERICAL)")


def product_lower(r):
    return r ** -0.5 * (1 - 1 / r) ** ((r - 1) / 2) if r > 1 else 1.0


# realisation independence at r = 2: explicit (16-dim) vs minimal (4-dim), exhaustive over signs
m, n, rows = cube_form(2)
qe = np.ones(n * 2 // 2) / (n * 2 // 2)
_, Pe = REAL[("explicit", 2)]
_, Pm_ = REAL[2]
E1, U1 = edge_ops(2, Pe)
E2, U2 = edge_ops(2, Pm_)
g1 = g_exhaustive(U1, qe)
g2 = g_exhaustive(U2, qe)
assert abs(g1 - g2) < 1e-9
print(f"r=2: exhaustive over 2^7 sign patterns: g = {g1:.6f} (explicit, 16-dim) = {g2:.6f} (minimal, 4-dim)")
# explicit product state on the explicit realisation for r = 2: |<U_e>| = r^{-1/2}(1-1/r)^{(r-1)/2}
a_, b_ = math.sqrt(1 - 1 / 2), 1 / math.sqrt(2)
one = np.array([1, np.exp(1j * math.atan2(b_, a_))]) / math.sqrt(2)   # Bloch vector (a, b, 0)
X1 = np.array([[0, 1], [1, 0]])
Y1 = np.array([[0, -1j], [1j, 0]])
assert abs(np.real(one.conj() @ X1 @ one) - a_) < 1e-12 and abs(np.real(one.conj() @ Y1 @ one) - b_) < 1e-12
st = one
for _ in range(3):
    st = np.kron(st, one)
exs = [abs(np.real(np.vdot(st, Ue @ st))) for Ue in U1]
assert max(exs) - min(exs) < 1e-12 and abs(exs[0] - product_lower(2)) < 1e-12
print(f"r=2: product state with Bloch vector ((1-1/r)^(1/2), r^(-1/2), 0) on each qubit gives "
      f"|<U_e>| = {exs[0]:.6f} = r^(-1/2)(1-1/r)^((r-1)/2) on every incident pair")

table = []
for r in (1, 2, 3, 4):
    k, P = REAL[r]
    m, n, rows = cube_form(r)
    E, U = edge_ops(r, P)
    q = np.ones(len(E)) / len(E)
    if r <= 2:
        g = g_exhaustive(U, q)
        how = "exhaustive"
    else:
        g = g_alternating(U, q, restarts=60 if r == 3 else 40)
        how = "best of alternating maximisation (lower bound)"
    up = min(1.0, (3 / r) ** 0.25)
    lo = product_lower(r)
    assert lo <= g + 1e-9 and g <= up + 1e-9
    table.append((r, lo, g, up, how))
    print(f"r={r}: product-state lower bound {lo:.6f} <= g(q_edge) ~ {g:.6f} [{how}] "
          f"<= min(1,(3/r)^(1/4)) = {up:.6f}")
print("PASS [7]")


# ---------------------------------------------------------------------------
header("[8] Exact component reduction at r = 3: B_3 is two commuting copies of the 3-cube; "
       "exhaustive value on one copy (NUMERICAL eigenvalues)")
r = 3
m, n, rows = cube_form(r)
comps = components(n, rows)
c0 = comps[0]
idx = {v: t for t, v in enumerate(c0)}
rows_c = [0] * len(c0)
for v in c0:
    for w in c0:
        if Bbit(rows, v, w):
            rows_c[idx[v]] |= 1 << idx[w]
kc, gens_c = minimal_realisation(len(c0), rows_c)
Pc = check_realisation(len(c0), rows_c, kc, gens_c, dense=True)
Ec = [(v, w) for v in c0 for w in c0 if v < m <= w and Bbit(rows, v, w)]
Uc = [1j * Pc[idx[v]] @ Pc[idx[w]] for (v, w) in Ec]
qc = np.ones(len(Ec)) / len(Ec)
gc = g_exhaustive(Uc, qc)
k3, P3 = REAL[3]
E3, U3 = edge_ops(3, P3)
galt = g_alternating(U3, np.ones(len(E3)) / len(E3), restarts=60)
print(f"one copy: {len(c0)} generators, {len(Ec)} incident pairs, minimal realisation on {kc} qubits; "
      f"exhaustive g = {gc:.6f}; alternating maximisation on the full B_3 found {galt:.6f}")
assert galt <= gc + 1e-7
print("PASS [8]")


# ---------------------------------------------------------------------------
header("[9] Thresholds (exact integer arithmetic)")
# (3/r)^(1/4) < 29^(-1/2)  <=>  3 * 29^2 < r
thr = 3 * 29 ** 2
assert thr == 2523
assert all((Fr(3, r) < Fr(1, 29 ** 2)) == (r > 2523) for r in range(1, 6000))
print("(3/r)^(1/4) < 1/sqrt(29)  iff  r > 3*29^2 = 2523; equality at r = 2523")
# (3/r)^(1/4) < 1/3  <=>  r > 243 ; smallest odd r is 245
assert min(r for r in range(1, 1000) if Fr(3, r) < Fr(1, 81) and r % 2 == 1) == 245
print("(3/r)^(1/4) < 1/3  iff  r > 243; smallest odd such r is 245")
for d in (4, 6):
    print(f"d={d}: 48*29^(d(d-1)) = {48 * 29 ** (d * (d - 1))}; 49*29^(d(d-1)) = {49 * 29 ** (d * (d - 1))}")
print("ratio of bounds W_2/G_2 >= (r/3)^(1/4)/sqrt(29): at r=2524 ->",
      f"{(2524 / 3) ** 0.25 / math.sqrt(29):.6f}")
print("PASS [9]")


# ---------------------------------------------------------------------------
header("[10] Lift to weight d = 4 (tensor over unordered position pairs) and padding (exact / NUMERICAL)")


def pair_inner_exact(r):
    """Exact data for inner products between pair vectors and the unit direction h/sqrt(29).
    Returns functions: zero(s,t) -> bool (exact orthogonality), overlap2(s) -> Fraction (squared overlap)."""
    m, n, rows, reqs, cls = requests(r)
    S = seeds(r)
    N = len(S)
    masks = {s: event_mask(r, S, s[0], s[1] - m) for s in reqs if cls[s] == "far"}

    def zero(s, t):
        if cls[s] != cls[t]:
            return True
        if cls[s] in ("LL", "RR"):
            return False
        if cls[s] == "inc":
            x, i = inc_param(m, *s)
            z, j = inc_param(m, *t)
            return Fr(1, 9) + Fr(8, 9) * edge_corr(r, x, i, z, j) == 0
        return masks[s] & masks[t] == 0

    def overlap2(s):
        if cls[s] in ("LL", "RR", "inc"):
            return Fr(1, 29)
        return Fr(18 * pc(masks[s]), N * 29)
    return m, n, rows, zero, overlap2


def cmp_sets(rows, s, t):
    tot = 0
    for a in s:
        for b in t:
            tot ^= Bbit(rows, a, b)
    return tot


for r in (2, 3):
    d = 4
    m, n, rows, zero, overlap2 = pair_inner_exact(r)
    prs = [(a, b) for a in range(n) for b in range(a + 1, n)]
    pid = {p: t for t, p in enumerate(prs)}
    ORTH = [[zero(p, q_) for q_ in prs] for p in prs]          # exact orthogonality table
    OV = [overlap2(p) for p in prs]
    subs = list(itertools.combinations(range(n), d))
    pos = list(itertools.combinations(range(d), 2))
    smask = [sum(1 << v for v in s) for s in subs]
    worst = None
    for s in subs:
        ov = Fr(1)
        for (i, j) in pos:
            ov *= OV[pid[(s[i], s[j])]]
        worst = ov if worst is None else min(worst, ov)
        assert ov >= Fr(1, 29 ** len(pos))
    nanti = 0
    for ia in range(len(subs)):
        s = subs[ia]
        ps = [pid[(s[i], s[j])] for (i, j) in pos]
        for ib in range(ia + 1, len(subs)):
            t = subs[ib]
            par = 0
            for a in s:
                par ^= pc(rows[a] & smask[ib]) & 1
            if par:
                nanti += 1
                assert any(ORTH[ps[k]][pid[(t[i], t[j])]] for k, (i, j) in enumerate(pos))
    print(f"r={r}, d=4: {len(subs)} supports, {nanti} anticommuting pairs all orthogonal; "
          f"min squared overlap = {worst} >= 29^(-6) = {Fr(1, 29 ** 6)}")

# padding at r = 2, d = 4 with q uniform on incident pairs
r, d = 2, 4
m, n, rows = cube_form(r)
beta = Fr((n - d + 2) * (n - d + 1), n * (n - 1))
cores = list(itertools.combinations(range(n), d - 2))
assert all(Fr(sum(1 for C in cores if a not in C and b not in C), len(cores)) == beta
           for a in range(n) for b in range(a + 1, n))
k, P = REAL[2]
E, U = edge_ops(2, P)
q = [Fr(1, len(E))] * len(E)
best = None
for C in cores:
    keep = [e for e, (a, b) in enumerate(E) if a not in C and b not in C]
    cls_ = {}
    for e in keep:
        cls_.setdefault(cmp_sets(rows, E[e], C), []).append(e)
    for sgn, K_ in cls_.items():
        mass = sum(q[e] for e in K_)
        if best is None or mass > best[0]:
            best = (mass, C, K_)
mass, C, K_ = best
assert mass >= beta / 2
for e in K_:
    for f in K_:
        s = tuple(sorted(set(E[e]) | set(C)))
        t = tuple(sorted(set(E[f]) | set(C)))
        assert cmp_sets(rows, s, t) == cmp_bit(rows, E[e], E[f])


def support_op(P, s):
    Mx = np.eye(P[0].shape[0], dtype=complex)
    for v in s:
        Mx = Mx @ P[v]
    if not np.allclose(Mx, Mx.conj().T):
        Mx = 1j * Mx
    assert np.allclose(Mx, Mx.conj().T) and np.allclose(Mx @ Mx, np.eye(Mx.shape[0]))
    return Mx


Ud = [support_op(P, tuple(sorted(set(E[e]) | set(C)))) for e in K_]
qd = np.array([float(q[e] / mass) for e in K_])
g4 = g_exhaustive(Ud, qd)
g2 = g_exhaustive(U, np.array([float(x) for x in q]))
assert g4 <= g2 / float(mass) + 1e-9 and g2 / float(mass) <= 2 * g2 / float(beta) + 1e-12
print(f"padding r=2, d=4: beta = {beta}; best core {C} keeps mass {mass} >= beta/2 = {beta / 2}; "
      f"comparisons preserved; g_4(q') = {g4:.6f} <= g_2(q)/mass = {g2 / float(mass):.6f} "
      f"<= (2/beta) g_2(q) = {2 * g2 / float(beta):.6f}")
print("PASS [10]")


# ---------------------------------------------------------------------------
header("[11] Matching control: same n, same F_2-ranks, product state gives |<U_s>| >= 1/3 on every pair")


def even_rank(n, rows):
    # Gram matrix of the even subspace in the basis e_0 + e_v (v = 1..n-1)
    basis = [1 | (1 << v) for v in range(1, n)]

    def Bf(x, y):
        tot = 0
        xx = x
        while xx:
            i = (xx & -xx).bit_length() - 1
            xx &= xx - 1
            tot ^= pc(rows[i] & y) & 1
        return tot
    G = []
    for x in basis:
        row = 0
        for t, y in enumerate(basis):
            if Bf(x, y):
                row |= 1 << t
        G.append(row)
    return rank2(G)


for r in (1, 3, 5):
    m, n, rc = cube_form(r)
    _, _, rm = matching_form(r)
    assert rank2(rc) == n and rank2(rm) == n
    assert even_rank(n, rc) == n - 2 and even_rank(n, rm) == n - 2
    print(f"r={r}: rank_F2 = n = {n} for cube and matching; on the even subspace both have rank n-2 = {n - 2}")
r = 3
m, n, rm = matching_form(r)
Xp = np.array([[0, 1], [1, 0]], dtype=complex)
Zp = np.array([[1, 0], [0, -1]], dtype=complex)
Yp = np.array([[0, -1j], [1j, 0]])
I2 = np.eye(2)
c = 1 / math.sqrt(3)
rho1 = (I2 + c * (Xp + Yp + Zp)) / 2
assert abs(np.trace(rho1 @ rho1) - 1) < 1e-12          # pure


def single(q, op):
    mats = [I2] * m
    mats[q] = op
    out = mats[0]
    for M_ in mats[1:]:
        out = np.kron(out, M_)
    return out


Pm2 = [single(x, Zp) for x in range(m)] + [single(x, Xp) for x in range(m)]
rho = rho1
for _ in range(m - 1):
    rho = np.kron(rho, rho1)
vals = []
for a in range(n):
    for b in range(a + 1, n):
        Uab = Pm2[a] @ Pm2[b]
        if not np.allclose(Uab, Uab.conj().T):
            Uab = 1j * Uab
        vals.append(abs(np.real(np.trace(rho @ Uab))))
assert min(vals) >= 1 / 3 - 1e-12
assert set(np.round(vals, 12)) == {round(1 / 3, 12), round(1 / math.sqrt(3), 12)}
print(f"r=3 matching: {len(vals)} pairs; |<U_s>| takes values {{1/3, 1/sqrt(3)}}; min = {min(vals):.6f} >= 1/3")
print("PASS [11]")


# ---------------------------------------------------------------------------
header("[12] The formal witness for the single-state bound: identity and quarter turn on C = R^2")
# Sites (side, x) with x in F_2^2; T = identity on the left, multiplication by i on the right; u = 1; s = 1.
sites = [(sd, x) for sd in (0, 1) for x in range(4)]


def T(sd, z):
    return 1j * z if sd else z


def rin(z, w):
    return (np.conj(z) * w).real


for (sd, x) in sites:
    for _ in range(20):
        z = complex(*RNG.normal(size=2))
        w = complex(*RNG.normal(size=2))
        assert abs(abs(T(sd, z)) - abs(z)) < 1e-12
        assert abs(rin(T(sd, z), w) - (-1 if sd else 1) * rin(z, T(sd, w))) < 1e-12
tot = 0.0
for (sd, x) in sites:
    for i in range(2):
        nb = (1 - sd, x ^ (1 << i))
        tot += 1.0 * rin(1 + 0j, T(sd, T(nb[0], 1 + 0j)))
lhs = (abs(tot) / (8 * 2)) ** 4 * 2
assert lhs == 0.0
print(f"hypotheses hold (isometry, adjoint parity, all operators commute); "
      f"signed sum = {tot}, left side of the bound = {lhs} <= 3")
print("PASS [12]")

print()
print("ALL CHECKS PASSED")
