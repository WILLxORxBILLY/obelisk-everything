"""Claim 3: near P = 0.  P = eps Q, W = E Theta E.
(a) G = (eps/2) Tr[(I + W^T W)^-1 Q] + O(eps^2)   (60-digit check of the slope, W taken at eps or at 0);
(b) W^T W <= I - P on the admissible set;
(c) the equality case: first-order ratio 1 holds iff W^T W = I on range(Q) -- W need not be orthogonal and B need not be
    nearly pure (explicit example);
(d) near an arbitrary projector Pi (rank k), P = diag(1 - eps a, eps b), W = E Theta E: my first-order formula
    G1 = Tr a/4 + Tr[(I + T^T T)^-1 diag b]/2 + Tr[X (I + T^T T)^-1 X^T]/4,  T = Theta_22, X = diag(sqrt a) Theta_12,
    so the first-order ratio is >= 1 near every projector, with equality on direct sums of the two regimes;
(e) by the duality (t04) and claim 2, for orthogonal Theta the eps^2 gap in regime 2 is (1/16)(3||Q||^2 + ||Q^1/2 Theta Q^1/2||^2)
    exactly: check against 60-digit numerics."""
import numpy as np, mpmath as mp
from common import *
mp.mp.dps = 60
rng = np.random.default_rng(190103)

def mpG_general(Pn, Thn, e, rotate=None):
    """P = e*Pn (Pn diag entries given), W = E Th E with E = (I - P)^1/2, all diagonal -> exact."""
    n = len(Pn); p = [e * mp.mpf(float(x)) for x in Pn]
    T = mp_antisym_contraction(Thn)
    return mpGdiag(p, T), p, T

# (a)
worst = 0
for trial in range(40):
    n = [2, 4, 6, 8][trial % 4]
    q = rng.uniform(0, 1, n) ** rng.choice([1, 3]); q[rng.uniform(size=n) < 0.2] = 0
    if trial % 2: Th = rand_complex_structure(n, rng)
    else: Th = rand_antisym(n, rng, norm=rng.uniform(0, 1))
    T = mp_antisym_contraction(Th)
    slope_claim0 = None
    es = [mp.mpf(10) ** (-k) for k in (8, 9, 10)]
    vals = []
    for e in es:
        p = [e * mp.mpf(float(x)) for x in q]
        vals.append(mpGdiag(p, T) / e)
    # slope at 0 via Richardson (vals = s + c e + ...)
    s_est = vals[2] - (vals[1] - vals[2]) / 9
    Wm = T  # W -> Theta as eps -> 0
    n_ = len(q); I = mp.eye(n_)
    Mx = (I + Wm.T * Wm) ** -1
    claim = sum(Mx[i, i] * mp.mpf(float(q[i])) for i in range(n_)) / 2
    worst = max(worst, abs(s_est - claim) / max(claim, mp.mpf(10) ** -30))
print(f'(a) 40 cases n=2..8 (p = eps*q, diagonal, 60 digits): max relative |slope - (1/2)Tr[(I+W^TW)^-1 Q]| = {mp.nstr(worst, 3)}')

# (b)
worst_b = -1
for trial in range(20000):
    n = 2 * int(rng.integers(1, 6))
    p = rng.uniform(0, 1, n) ** rng.choice([1, 0.2, 5]); O = rand_orth(n, rng)
    P = O @ np.diag(p) @ O.T; E = O @ np.diag(np.sqrt(1 - p)) @ O.T
    Th = rand_complex_structure(n, rng) if trial % 2 else rand_antisym(n, rng, norm=rng.uniform(0, 1))
    W = E @ Th @ E
    worst_b = max(worst_b, np.linalg.eigvalsh(W.T @ W - (np.eye(n) - P)).max())
print(f'(b) 20000 admissible pairs: max eigenvalue of W^T W - (I - P) = {worst_b:.2e}  (<= 0 up to rounding)')

# (c) explicit example: P = eps diag(1,1,0,0), Theta = J (+) 0 : W = (1-eps) J (+) 0 is NOT orthogonal, B not nearly pure
for e in (mp.mpf('1e-4'), mp.mpf('1e-6'), mp.mpf('1e-8')):
    p = [e, e, mp.mpf(0), mp.mpf(0)]
    T = mp.matrix(4, 4); T[0, 1] = 1; T[1, 0] = -1
    g = mpGdiag(p, T); t = mptarget_diag(p)
    print(f'(c) eps={mp.nstr(e, 2)}: W = (1-eps)J (+) 0 (rank 2 of 4, singular values 1-eps,1-eps,0,0), ratio G/target = {mp.nstr(g / t, 12)}')
# and: a W whose B marginal is far from pure but isometric on range(Q): Theta = J (+) 0.3 J
for e in (mp.mpf('1e-6'),):
    p = [e, e, mp.mpf(0), mp.mpf(0)]
    T = mp.matrix(4, 4); T[0, 1] = 1; T[1, 0] = -1; T[2, 3] = mp.mpf('0.3'); T[3, 2] = -mp.mpf('0.3')
    g = mpGdiag(p, T); t = mptarget_diag(p)
    print(f'(c) eps={mp.nstr(e, 2)}: Theta = J (+) 0.3J, ratio = {mp.nstr(g / t, 12)}')

# (d) near a general projector
def G1_formula(a, b, Th):
    k = len(a); m = len(b)
    T = Th[k:, k:]; X = np.sqrt(a)[:, None] * Th[:k, k:]
    Mi = np.linalg.inv(np.eye(m) + T.T @ T)
    return a.sum() / 4 + np.trace(Mi @ np.diag(b)) / 2 + np.trace(X @ Mi @ X.T) / 4
worst_d = 0; minratio = np.inf
for trial in range(40):
    k = int(rng.integers(1, 4)); m = int(rng.integers(1, 4))
    if (k + m) % 2: m += 1
    n = k + m
    a = rng.uniform(0, 1, k); b = rng.uniform(0, 1, m)
    Th = rand_complex_structure(n, rng) if trial % 3 == 0 else rand_antisym(n, rng, norm=rng.uniform(0.5, 1))
    T = mp_antisym_contraction(Th); Thc = np.array([[float(T[i, j]) for j in range(n)] for i in range(n)])
    vals = []
    es = [mp.mpf(10) ** (-kk) for kk in (9, 10, 11)]
    for e in es:
        p = [1 - e * mp.mpf(float(x)) for x in a] + [e * mp.mpf(float(x)) for x in b]
        vals.append(mpGdiag(p, T) / e)
    s_est = vals[2] - (vals[1] - vals[2]) / 9
    f = G1_formula(a, b, Thc)
    worst_d = max(worst_d, abs(float(s_est) - f) / f)
    minratio = min(minratio, f / ((a.sum() + b.sum()) / 4))
print(f'(d) 40 cases near projectors of rank k=1..3 (n<=6): max relative |slope - G1 formula| = {worst_d:.2e}; least first-order ratio = {minratio:.4f}')
# a mixed tight example: P = diag(1-eps, 1-eps, eps, eps), Theta = 0 (+) J  (neither P -> I nor P -> 0)
for e in (mp.mpf('1e-3'), mp.mpf('1e-5'), mp.mpf('1e-7')):
    p = [1 - e, 1 - e, e, e]
    T = mp.matrix(4, 4); T[2, 3] = 1; T[3, 2] = -1
    print(f'(d) mixed regime eps={mp.nstr(e, 2)}: P = diag(1-eps,1-eps,eps,eps), Theta = 0 (+) J: ratio = {mp.nstr(mpGdiag(p, T) / mptarget_diag(p), 12)}')

# (e) regime 2 with orthogonal Theta: exact eps^2 gap via duality + claim 2
worst_e = 0
for trial in range(30):
    n = [2, 4, 6][trial % 3]
    A = rng.normal(size=(n, n)); Q = A @ A.T; Q /= np.linalg.norm(Q, 2)
    w, V = np.linalg.eigh(Q); q = np.clip(w, 0, None)
    Th = rand_complex_structure(n, rng); Thd = V.T @ Th @ V     # work in Q's eigenbasis (P diagonal)
    T = mp_antisym_contraction(Thd)
    # make T exactly orthogonal in high precision: T <- T (T^T T)^-1/2
    M = T.T * T; ev, EV = mp.eigsy(M); Mih = EV * mp.diag([1 / mp.sqrt(x) for x in ev]) * EV.T
    T = T * Mih; T = (T - T.T) / 2
    qm = [mp.mpf(float(x)) for x in q]
    Qh = mp.diag([mp.sqrt(x) for x in qm]); W1 = Qh * T * Qh
    claim = (3 * sum(x * x for x in qm) + sum(x * x for x in W1)) / 16
    es = [mp.mpf(10) ** (-kk) for kk in (6, 7, 8)]
    vals = []
    for e in es:
        p = [e * x for x in qm]
        vals.append((mpGdiag(p, T) - mptarget_diag(p)) / e**2)
    c2 = vals[2] - (vals[1] - vals[2]) / 9
    worst_e = max(worst_e, abs(c2 - claim) / claim)
print(f'(e) regime 2, orthogonal Theta, 30 cases n=2..6: max relative |eps^2 gap - (3||Q||^2 + ||Q^1/2 Th Q^1/2||^2)/16| = {mp.nstr(worst_e, 3)}'
      f'  => gap >= (3/16)Tr(Q^2) is a theorem given the duality, not only a sample fact')
