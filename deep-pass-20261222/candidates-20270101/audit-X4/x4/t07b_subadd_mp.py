"""X4 t07b: recheck the worst cases of t07 (e) at 50 digits. For rank-2 block terms c(N_k) = lam_k N_k
(proved, and checked in t06), so the claim is c(sum N_k) <= sum lam_k N_k; both sides are computed without
pseudo-inverses. Reports the double-precision and the 50-digit least relative eigenvalue of the worst cases."""
import numpy as np
import mpmath as mp
from x4lib import J2

rng = np.random.default_rng(7707)
mp.mp.dps = 50


def cmap_pinv(N):
    B = -N.imag
    return N + 2 * B.T @ np.linalg.pinv(N.conj(), rcond=1e-12, hermitian=True) @ B


def mineig(M):
    return np.linalg.eigvalsh((M + M.conj().T) / 2).min()


cases = []
for trial in range(20000):
    m = int(rng.integers(2, 5)); k = int(rng.integers(m, m + 4))
    Ys, ts, Ns = [], [], []
    for _ in range(k):
        t = rng.uniform(-1, 1) * (1 - 10.0 ** rng.uniform(-6, 0))
        Yk = rng.normal(size=(2, 2 * m)) * 10.0 ** rng.uniform(-3, 1)
        Ys.append(Yk); ts.append(t)
        Ns.append(Yk.T @ (np.eye(2) - 1j * t * J2) @ Yk / (1 + t * t))
    S = sum(Ns)
    if np.linalg.eigvalsh(S).min() < 1e-9 * np.linalg.eigvalsh(S).max():
        continue
    tot = sum(cmap_pinv(Nk) for Nk in Ns)
    D = tot - cmap_pinv(S)
    cases.append((mineig(D) / np.abs(np.linalg.eigvalsh(tot)).max(), Ys, ts))
cases.sort(key=lambda c: c[0])


def mp_gap(Ys, ts):
    m2 = Ys[0].shape[1]
    S = mp.zeros(m2, m2); T = mp.zeros(m2, m2)
    Jm = mp.matrix([[0, 1], [-1, 0]])
    for Yk, t in zip(Ys, ts):
        Y = mp.matrix(Yk.tolist()); t = mp.mpf(t)
        Nk = Y.T * (mp.eye(2) - 1j * t * Jm) * Y / (1 + t * t)
        S += Nk
        T += (1 + t * t) / (1 - t * t) * Nk
    B = mp.matrix(m2, m2)
    for i in range(m2):
        for j in range(m2):
            B[i, j] = -mp.im(S[i, j])
    Sbar = mp.matrix(m2, m2)
    for i in range(m2):
        for j in range(m2):
            Sbar[i, j] = mp.conj(S[i, j])
    cS = S + 2 * B.T * mp.inverse(Sbar) * B
    D = T - cS
    D = (D + D.H) / 2
    e = mp.eighe(D)[0]
    eT = mp.eighe((T + T.H) / 2)[0]
    return min(e) / max(abs(x) for x in eT)


print('worst 8 double-precision cases, recomputed at 50 digits:')
for val, Ys, ts in cases[:8]:
    g = mp_gap(Ys, ts)
    print(f'  double {val: .2e}   50-digit {mp.nstr(g, 6):>12s}   max|tau| {max(abs(t) for t in ts):.7f}')
print(f'{len(cases)} families; double-precision minimum {cases[0][0]:.1e}')
