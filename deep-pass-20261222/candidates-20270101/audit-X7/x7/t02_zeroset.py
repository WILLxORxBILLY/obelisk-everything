"""X7 steps (iii)-(iv): general zero-set points and the second-order coefficient, built with EXACT structure in 60-digit
arithmetic (orthonormal bases and complex structures from Gram-Schmidt in high precision), so that T is isometric on
supp b to ~1e-58 (a double-precision T, isometric only to 1e-16, produces a spurious first-order term that dominates
g/eps^2 at eps = 1e-14).
Zero set of A': X = diag(sqrt a) Theta_12 = 0 and T = Theta_22 isometric on S = span{e_j : b_j > 0}.
General points: a_i = 0 entries (rows of Theta_12 may then be nonzero), b_j = 0 entries, repeated b, V = ker(I - T^T T) an
even-dimensional subspace containing S that need not be a coordinate subspace, T = T_V (+) T_Vperp with T_Vperp a strict
contraction (T isometric on supp b but not on its whole block), Theta_12 nonzero only on (rows with a_i = 0) x (V-perp).
Checks: (1) exact direct sum for every eps: P, E, W commute with the projectors onto group 1, V, V-perp, and P = 0 on
V-perp; (2) g/eps^2 -> B' = (3|a|^2 + |sqrt a Th11 sqrt a|^2 + 3|b|^2 + |sqrt b T sqrt b|^2)/16; (3) B' >= (3/16)(|a|^2+|b|^2)."""
import numpy as np, mpmath as mp
from common import *
mp.mp.dps = 60
rng = np.random.default_rng(22002)

def build(k, m):
    while True:
        a = rng.uniform(0.05, 1, k); b = rng.uniform(0.05, 1, m)
        a[rng.uniform(size=k) < 0.35] = 0.0
        b[rng.uniform(size=m) < 0.4] = 0.0
        nzb = np.nonzero(b)[0]
        if rng.uniform() < 0.4 and len(nzb) >= 2: b[nzb[1]] = b[nzb[0]]
        if max(a.max(initial=0), b.max(initial=0)) == 0: continue
        S = list(np.nonzero(b > 0)[0]); Sc = list(np.nonzero(b == 0)[0]); s = len(S)
        extra_min = s % 2
        if extra_min > len(Sc): continue
        extra = extra_min + 2 * int(rng.integers(0, (len(Sc) - extra_min) // 2 + 1))
        break
    mx = max(a.max(initial=0), b.max(initial=0)); a = a / mx; b = b / mx
    am = [mp.mpf(float(x)) for x in a]; bm = [mp.mpf(float(x)) for x in b]
    # basis of V: e_j (j in S) and 'extra' orthonormal vectors supported on Sc; then a basis of V-perp
    cols = []
    for j in S:
        v = mp.matrix(m, 1); v[j, 0] = 1; cols.append(v)
    R = rng.normal(size=(m, m))
    for t in range(extra):
        v = mp.matrix(m, 1)
        for j in Sc: v[j, 0] = mp.mpf(float(R[j, t]))
        cols.append(v)
    dV = len(cols)
    rest = []
    for t in range(m):
        v = mp.matrix([[mp.mpf(float(R[i, (t + extra) % m] + 0.1 * (i == t)))] for i in range(m)]); rest.append(v)
    allc = mp_gram_schmidt(cols + rest, maxn=m)
    assert len(allc) == m
    BV = allc[:dV]; BVp = allc[dV:m]
    dVp = len(BVp)
    # T_V exact complex structure on V; T_Vp strict contraction; off-V block on R^k (+) Vperp
    TV = mp_complex_structure(dV, rng)
    kk = k + dVp
    A = rng.normal(size=(kk, kk)); A = A - A.T
    for i in np.nonzero(a > 0)[0]:
        A[i, k:] = 0.0; A[k:, i] = 0.0
    nrm = np.linalg.norm(A, 2)
    A = A * (rng.uniform(0.3, 0.97) / nrm) if nrm > 0 else A
    Am = mp.matrix(kk, kk)
    for i in range(kk):
        for j in range(i + 1, kk):
            Am[i, j] = mp.mpf(float(A[i, j])); Am[j, i] = -Am[i, j]
    n = k + m
    Th = mp.matrix(n, n)
    for i in range(k):
        for j in range(k): Th[i, j] = Am[i, j]
    BVm = mp.matrix(m, dV); BVpm = mp.matrix(m, dVp)
    for j in range(dV):
        for i in range(m): BVm[i, j] = BV[j][i, 0]
    for j in range(dVp):
        for i in range(m): BVpm[i, j] = BVp[j][i, 0]
    T = mp.matrix(m, m)
    if dV: T += BVm * TV * BVm.T
    if dVp:
        TVp = mp.matrix(dVp, dVp)
        for i in range(dVp):
            for j in range(dVp): TVp[i, j] = Am[k + i, k + j]
        T += BVpm * TVp * BVpm.T
        Th12p = mp.matrix(k, dVp)
        for i in range(k):
            for j in range(dVp): Th12p[i, j] = Am[i, k + j]
        Th12 = Th12p * BVpm.T
        for i in range(k):
            for j in range(m): Th[i, k + j] = Th12[i, j]; Th[k + j, i] = -Th12[i, j]
    T = (T - T.T) / 2
    for i in range(m):
        for j in range(m): Th[k + i, k + j] = T[i, j]
    return am, bm, Th, BVm, BVpm, dV, dVp

def mp_fro2(M): return sum(x * x for x in M)

if __name__ == '__main__':

    worst_split = mp.mpf(0); worst_B = mp.mpf(0); least_ratio = mp.inf; n_vp = n_vbig = n_a0 = 0; worst_iso = mp.mpf(0); worst_norm = mp.mpf(0)
    for trial in range(60):
        k = int(rng.integers(1, 4)); m = int(rng.integers(2, 7))
        if (k + m) % 2: m += 1
        am, bm, Th, BV, BVp, dV, dVp = build(k, m)
        n = k + m
        n_vp += dVp > 0; n_vbig += dV > sum(1 for x in bm if x > 0); n_a0 += any(x == 0 for x in am)
        worst_norm = max(worst_norm, mp_opnorm(Th) - 1)
        Tb = mp.matrix(m, m)
        for i in range(m):
            for j in range(m): Tb[i, j] = Th[k + i, k + j]
        M = Tb.T * Tb
        for j in range(m):
            if bm[j] > 0:
                worst_iso = max(worst_iso, max(abs(M[i, j] - (1 if i == j else 0)) for i in range(m)))
        # (1) exact split at eps = 1e-3
        eps = mp.mpf('1e-3')
        p = [1 - eps * x for x in am] + [eps * x for x in bm]; e = [mp.sqrt(1 - x) for x in p]
        W = mp.matrix(n, n)
        for i in range(n):
            for j in range(n): W[i, j] = e[i] * Th[i, j] * e[j]
        P = mp.diag(p)
        Pi1 = mp.matrix(n, n); PiV = mp.matrix(n, n); PiVp = mp.matrix(n, n)
        for i in range(k): Pi1[i, i] = 1
        if dV:
            BB = BV * BV.T
            for i in range(m):
                for j in range(m): PiV[k + i, k + j] = BB[i, j]
        if dVp:
            BB = BVp * BVp.T
            for i in range(m):
                for j in range(m): PiVp[k + i, k + j] = BB[i, j]
        for Pi in (Pi1, PiV, PiVp):
            worst_split = max(worst_split, mp.mnorm(W * Pi - Pi * W, 1), mp.mnorm(P * Pi - Pi * P, 1))
        worst_split = max(worst_split, mp.mnorm(PiVp * P, 1))
        # (2) B' at 60 digits by Richardson on h = g / eps^2
        def h(x):
            pp = [1 - x * y for y in am] + [x * y for y in bm]
            return (mpGdiag(pp, Th) - mptarget_diag(pp)) / x**2
        e1 = mp.mpf('1e-14')
        Best = 2 * h(e1) - h(2 * e1)
        sa = [mp.sqrt(x) for x in am]; sb = [mp.sqrt(x) for x in bm]
        t11 = sum((sa[i] * Th[i, j] * sa[j]) ** 2 for i in range(k) for j in range(k))
        t22 = sum((sb[i] * Tb[i, j] * sb[j]) ** 2 for i in range(m) for j in range(m))
        Bf = (3 * sum(x * x for x in am) + t11 + 3 * sum(x * x for x in bm) + t22) / 16
        worst_B = max(worst_B, abs(Best - Bf) / Bf)
        least_ratio = min(least_ratio, Best / (mp.mpf(3) / 16 * (sum(x * x for x in am) + sum(x * x for x in bm))))
    print(f'(iii) 60 general zero-set points (k = 1..3, m = 2..7, built in 60-digit arithmetic): {n_a0} with some a_i = 0, '
          f'{n_vbig} with V larger than supp b, {n_vp} with V-perp nonzero (T not isometric on its whole block)')
    print(f'      ||Theta|| - 1 <= {mp.nstr(worst_norm, 3)}; T^T T = I on supp b to {mp.nstr(worst_iso, 3)}')
    print(f'(iii) exact split at eps = 1e-3: max commutator norm of W and P with the projectors onto group 1, V, V-perp, and ||P on V-perp|| = {mp.nstr(worst_split, 3)}')
    print(f'(iii) B\' (Richardson at eps = 1e-14) versus the formula: max relative difference {mp.nstr(worst_B, 3)}; '
          f'least B\'/((3/16)(|a|^2+|b|^2)) = {mp.nstr(least_ratio, 8)}')
