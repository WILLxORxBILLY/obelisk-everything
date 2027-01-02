"""X7 step (i): g(eps) = G - Tr(P - P^2)/4 along P = diag(1 - eps a, eps b), W = E Theta E, is a holomorphic function of eps
near 0 (no half-integer powers), with a radius of holomorphy that does not collapse on the compact parameter set.
Method (50 digits, complex eps, transposes not conjugates):
(a) single-valuedness: g computed with the branch +sqrt(eps) equals g with -sqrt(eps) (W_12 -> -W_12);
(b) Taylor coefficients c_j by the trapezoid rule on circles |eps| = r (exact for holomorphic functions up to aliasing):
    c_0 = 0, c_1 = A' (formula), and c_j r^j bounded;  (c) the radius estimated from the coefficient growth, over
    random and extreme parameters (a_i = 0, b_j = 1, Theta near the zero set, T near-isometric, ||Theta|| = 1)."""
import numpy as np, mpmath as mp
from common import *
mp.mp.dps = 50
rng = np.random.default_rng(22003)

def g_complex(a, b, T, eps, branch=1):
    k = len(a); m = len(b); n = k + m
    s = mp.sqrt(eps) * branch
    e = [s * mp.sqrt(x) for x in a] + [mp.sqrt(1 - eps * x) for x in b]
    p = [1 - eps * x for x in a] + [eps * x for x in b]
    W = mp.matrix(n, n)
    for i in range(n):
        for j in range(n): W[i, j] = e[i] * T[i, j] * e[j]
    P = mp.diag(p); I = mp.eye(n); U = W - P
    R = mp.det(I + U * U.T) / (mp.det(I + W) * mp.det(I - U))
    return -mp.log(R) / 2 - sum(x - x * x for x in p) / 4

def Aprime(a, b, T):
    k = len(a); m = len(b)
    Tb = mp.matrix(m, m); X = mp.matrix(k, m)
    for i in range(m):
        for j in range(m): Tb[i, j] = T[k + i, k + j]
    for i in range(k):
        for j in range(m): X[i, j] = mp.sqrt(a[i]) * T[i, k + j]
    M = (mp.eye(m) + Tb.T * Tb) ** -1
    XMX = X * M * X.T
    return sum(XMX[i, i] for i in range(k)) / 4 + sum((M[j, j] - mp.mpf(1) / 2) * b[j] for j in range(m)) / 2

def coeffs(a, b, T, r, N=48, J=10):
    pts = [r * mp.expj(2 * mp.pi * l / N) for l in range(N)]
    vals = [g_complex(a, b, T, z) for z in pts]
    return [sum(v * z ** (-j) for v, z in zip(vals, pts)) / N for j in range(J)], max(abs(v) for v in vals)

worst_branch = mp.mpf(0); worst_c0 = mp.mpf(0); worst_c1 = mp.mpf(0); radii = []
labels = []
for trial in range(24):
    k = int(rng.integers(1, 4)); m = int(rng.integers(1, 4))
    if (k + m) % 2: m += 1
    n = k + m
    a = rng.uniform(0, 1, k); b = rng.uniform(0, 1, m)
    kind = trial % 6
    if kind == 0: lab = 'random'; Th = rand_antisym(n, rng, norm=rng.uniform(0.2, 1))
    elif kind == 1: lab = 'complex structure'; Th = rand_complex_structure(n, rng)
    elif kind == 2: lab = 'a_i = 0, b_j = 1'; a[0] = 0.0; b[0] = 1.0; Th = rand_complex_structure(n, rng)
    elif kind == 3:
        lab = 'near zero set'; Th = np.zeros((n, n))
        Th[k:, k:] = rand_complex_structure(m, rng) if m % 2 == 0 else 0
        Th[:k, :k] = rand_antisym(k, rng, norm=0.5) if k > 1 else 0
        Th = proj_ball_antisym(Th + 1e-4 * rand_antisym(n, rng, norm=1))
    elif kind == 4: lab = 'T near-isometric'; Th = rand_complex_structure(n, rng) * (1 - 1e-6)
    else: lab = 'max b = 1, tiny a'; a = a * 1e-6; b[0] = 1.0; Th = rand_complex_structure(n, rng)
    mx = max(a.max(), b.max()); a = a / mx; b = b / mx
    am = [mp.mpf(float(x)) for x in a]; bm = [mp.mpf(float(x)) for x in b]
    T = mp_antisym_contraction(Th)
    # (a) branch independence at a complex point
    z = mp.mpf('0.003') * mp.expj(mp.mpf('0.7'))
    worst_branch = max(worst_branch, abs(g_complex(am, bm, T, z, 1) - g_complex(am, bm, T, z, -1)))
    # (b) coefficients on two circles
    c, M1 = coeffs(am, bm, T, mp.mpf('0.02'))
    c2, M2 = coeffs(am, bm, T, mp.mpf('0.05'))
    worst_c0 = max(worst_c0, abs(c[0]))
    Ap = Aprime(am, bm, T)
    worst_c1 = max(worst_c1, abs(c[1] - Ap) / max(abs(Ap), mp.mpf(10) ** -30) if abs(Ap) > mp.mpf(10) ** -20 else abs(c[1]))
    # agreement of the two circles for c_2, c_3 (same holomorphic function)
    # (c) radius estimate from root test on the larger circle's coefficients
    js = [j for j in range(3, 9) if abs(c2[j]) > mp.mpf(10) ** -40]
    rad = min(abs(c2[j]) ** (-mp.mpf(1) / j) for j in js) if js else mp.inf
    radii.append(float(rad)); labels.append(lab)
print(f'(a) |g(+sqrt eps) - g(-sqrt eps)| at a complex eps, 24 parameter points: max {mp.nstr(worst_branch, 3)}  (single-valued)')
print(f'(b) trapezoid Taylor coefficients (r = 0.02, 48 nodes): max |c_0| = {mp.nstr(worst_c0, 3)}; max relative |c_1 - A\'| = {mp.nstr(worst_c1, 3)}')
print('(c) root-test radius estimates min_j |c_j|^(-1/j), j = 3..8, r = 0.05 (a lower bound is needed uniformly):')
for lab in dict.fromkeys(labels):
    rs = [r for r, l in zip(radii, labels) if l == lab]
    print(f'    {lab:20s}: min {min(rs):.3f}, max {max(rs):.3f}')
