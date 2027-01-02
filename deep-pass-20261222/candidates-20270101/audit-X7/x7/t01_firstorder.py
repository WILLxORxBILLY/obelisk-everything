"""X7 step (ii): the first-order coefficient near a projector, at 60 digits, on cases the session's check did not cover:
a_i = 0 (eigenvalue exactly 1), b_j = 0 (exactly 0), repeated b, odd k, n up to 8, Theta = complex structures with
Theta_12 != 0, near-orthogonal T, T isometric on supp b only.  Also: fit g(eps) = c1 eps + c1.5 eps^1.5 + c2 eps^2 + ...
to test 'only integer powers of eps occur' (step (i)).
P = diag(1 - eps a, eps b), W = E Theta E;  A' = Tr(X M X^T)/4 + Tr((M - I/2) diag b)/2, M = (I + T^T T)^-1,
X = diag(sqrt a) Theta_12, T = Theta_22;  g = G - Tr(P - P^2)/4."""
import numpy as np, mpmath as mp
from common import *
mp.mp.dps = 60
rng = np.random.default_rng(22001)

def g_mp(a, b, T):
    """a, b: lists of mp numbers; T: mp antisymmetric contraction (n x n); returns function eps -> g(eps)."""
    def g(eps):
        p = [1 - eps * x for x in a] + [eps * x for x in b]
        return mpGdiag(p, T) - mptarget_diag(p)
    return g

def Aprime(a, b, T):
    k = len(a); m = len(b); n = k + m
    Tb = mp.matrix(m, m); X = mp.matrix(k, m)
    for i in range(m):
        for j in range(m): Tb[i, j] = T[k + i, k + j]
    for i in range(k):
        for j in range(m): X[i, j] = mp.sqrt(a[i]) * T[i, k + j]
    M = (mp.eye(m) + Tb.T * Tb) ** -1
    XMX = X * M * X.T
    return sum(XMX[i, i] for i in range(k)) / 4 + sum((M[j, j] - mp.mpf(1) / 2) * b[j] for j in range(m)) / 2

worst = 0; worst_half = 0; cases = 0
for trial in range(60):
    k = int(rng.integers(1, 5)); m = int(rng.integers(1, 5))
    if (k + m) % 2: m += 1
    n = k + m
    a = list(rng.uniform(0, 1, k)); b = list(rng.uniform(0, 1, m))
    if trial % 4 == 0: a[int(rng.integers(0, k))] = 0.0
    if trial % 4 == 1: b[int(rng.integers(0, m))] = 0.0
    if trial % 4 == 2 and m >= 2: b[1] = b[0]
    am = [mp.mpf(x) for x in a]; bm = [mp.mpf(x) for x in b]
    kind = trial % 3
    if kind == 0: Th = rand_complex_structure(n, rng)
    elif kind == 1: Th = rand_antisym(n, rng, norm=rng.uniform(0.2, 1))
    else:
        Th = rand_complex_structure(n, rng) * (1 - 10.0 ** (-rng.uniform(2, 8)))
    T = mp_antisym_contraction(Th)
    g = g_mp(am, bm, T)
    Ap = Aprime(am, bm, T)
    e = mp.mpf('1e-16')
    est = (4 * g(e) - g(2 * e)) / (2 * e)          # A' + O(e^2)
    worst = max(worst, abs(est - Ap) / max(abs(Ap), mp.mpf(10) ** -40))
    # half-integer test: least squares on 7 points eps = 1e-6 * 2^j with basis eps, eps^1.5, eps^2, eps^2.5, eps^3, eps^4
    es = [mp.mpf('1e-6') * mp.mpf(2) ** j for j in range(7)]
    rows = [[x, x ** mp.mpf(1.5), x ** 2, x ** mp.mpf(2.5), x ** 3, x ** 4] for x in es]
    A = mp.matrix(rows); y = mp.matrix([g(x) for x in es])
    c = mp.lu_solve(A.T * A, A.T * y)
    scale = max(abs(c[0]), abs(c[2]), mp.mpf(10) ** -30)
    worst_half = max(worst_half, abs(c[1]) / scale, abs(c[3]) / scale)
    cases += 1
print(f'(ii) {cases} cases (k = 1..4, n <= 8; a_i = 0, b_j = 0, repeated b, complex structures, near-orthogonal, random): '
      f'max relative |Richardson slope - A\'| = {mp.nstr(worst, 3)}')
print(f'(i) fitted coefficients of eps^1.5 and eps^2.5 relative to the integer ones: max {mp.nstr(worst_half, 3)} (0 up to fitting error)')
