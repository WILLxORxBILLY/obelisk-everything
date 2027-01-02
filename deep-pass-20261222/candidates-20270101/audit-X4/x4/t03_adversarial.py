"""X4 t03: adversarial search against 'Gamma1 is a contraction' (Theorem M, m = 1; Theorem M', m = 2).
Parametrize Gamma = O diag(mu_k J) O^T, O = expm(A - A^T), mu_k = |sin theta_k| (closed ball, boundary
reachable). Maximize (a) ||Gamma1|| and (b) -lambda_min(calG - calG1)/||calG|| with Powell from random starts,
penalizing the near-singular region (relative gap of P + iB below 1e-7) where double precision is unreliable.
The best points are recomputed at 50 digits. Also: is ||Gamma1|| <= ||Gamma|| (not claimed), and does a
boundary Gamma (one mu = 1) map to the boundary?"""
import sys
import numpy as np
from scipy.linalg import expm
from scipy.optimize import minimize
from x4lib import normal_form, opnorm, Kmat, blocks, contraction_spectral, one_mode_mp

rng = np.random.default_rng(int(sys.argv[1]) if len(sys.argv) > 1 else 3303)


def hsqrt(M):
    w, V = np.linalg.eigh((M + M.conj().T) / 2)
    return (V * np.sqrt(np.clip(w, 0, None))) @ V.conj().T


def build(theta, nA, m):
    n = 2 * (nA + m)
    na = n * (n - 1) // 2
    A = np.zeros((n, n)); A[np.triu_indices(n, 1)] = theta[:na]; A = A - A.T
    O = expm(A)
    mus = np.abs(np.sin(theta[na:na + nA + m]))
    return O @ normal_form(mus) @ O.T


def square(G, nA):
    X, Y, W = blocks(G, nA)
    K = Kmat(G, nA); P = (K + K.T) / 2; B = (K - K.T) / 2
    e = np.linalg.eigvalsh(P + 1j * B)
    rel = e.min() / e.max()
    if rel < 1e-7 or np.linalg.eigvalsh(P).min() <= 0:
        return None, rel
    Ph = hsqrt(P).real; Pih = np.linalg.inv(Ph)
    Bt = Pih @ B @ Pih; Bt = (Bt - Bt.T) / 2
    Y1 = hsqrt(np.eye(P.shape[0]) - Bt @ Bt).real @ Ph
    return np.block([[Bt, Y1], [-Y1.T, W]]), rel


def obj_norm(theta, nA, m):
    G = build(theta, nA, m)
    G1, rel = square(G, nA)
    if G1 is None:
        return 10.0
    return -opnorm(G1)


def obj_loew(theta, nA, m):
    G = build(theta, nA, m)
    X, Y, W = blocks(G, nA)
    if opnorm(X) > 1 - 1e-9:
        return 10.0
    G1, rel = square(G, nA)
    if G1 is None:
        return 10.0
    X1, Y1, W1 = blocks(G1, m)
    calG = Y.T @ np.linalg.solve(np.eye(2 * nA) + 1j * X, Y)
    calG1 = Y1.T @ np.linalg.solve(np.eye(2 * m) + 1j * X1, Y1)
    D = calG - calG1
    return np.linalg.eigvalsh((D + D.conj().T) / 2).min() / np.abs(calG).max()


def mp_norm_m1(G, nA):
    res = one_mode_mp(G, nA)
    return None if res[0] is None else (float(res[0]), float(res[3]))


results = []
for (nA, m) in [(2, 1), (3, 1), (4, 1), (2, 2), (3, 2)]:
    n = 2 * (nA + m); npar = n * (n - 1) // 2 + nA + m
    best_norm = -np.inf; best_loew = np.inf; best_theta = None
    for start in range(8 if m == 1 else 5):
        th0 = rng.normal(size=npar) * rng.choice([0.3, 1.0, 2.0])
        r1 = minimize(obj_norm, th0, args=(nA, m), method='Powell', options={'maxiter': 6000, 'xtol': 1e-10, 'ftol': 1e-13})
        if -r1.fun > best_norm:
            best_norm = -r1.fun; best_theta = r1.x
        r2 = minimize(obj_loew, th0, args=(nA, m), method='Powell', options={'maxiter': 6000, 'xtol': 1e-10, 'ftol': 1e-13})
        best_loew = min(best_loew, r2.fun)
    Gb = build(best_theta, nA, m)
    mpinfo = mp_norm_m1(Gb, nA) if m == 1 else None
    results.append((nA, m, best_norm, opnorm(Gb), best_loew, mpinfo))
    print(f'(n_A, m) = ({nA}, {m}): max ||Gamma1|| found {best_norm:.12f} (at ||Gamma|| = {opnorm(Gb):.12f})'
          + (f'; 50-digit recheck ||Gamma1|| = {mpinfo[0]:.15f}' if mpinfo else '')
          + f'; least lambda_min(calG - calG1)/||calG|| found {best_loew:.2e}', flush=True)

# norm monotonicity and boundary-to-boundary (not claimed by the theorem; recorded for information)
cnt_up = 0; cnt = 0; worst_up = 0.0; bd_vals = []
for trial in range(3000):
    m = int(rng.integers(1, 3)); nA = m + int(rng.integers(1, 4))
    mus = rng.uniform(0, 1, size=nA + m)
    if trial % 2:
        mus[0] = 1.0
    G = contraction_spectral(nA, m, rng, mus)
    G1, rel = square(G, nA)
    if G1 is None:
        continue
    cnt += 1
    d = opnorm(G1) - opnorm(G)
    if d > 1e-10:
        cnt_up += 1; worst_up = max(worst_up, d)
    if trial % 2:
        bd_vals.append(opnorm(G1))
bd = np.array(bd_vals)
print(f'||Gamma1|| > ||Gamma|| in {cnt_up} of {cnt} random cases (largest increase {worst_up:.3f}); '
      f'for ||Gamma|| = 1 (one mu = 1): ||Gamma1|| ranges {bd.min():.6f} .. {bd.max():.6f}')
