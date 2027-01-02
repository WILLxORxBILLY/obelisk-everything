# Proposition D': independent checks (formula-based GM2; the expansion itself was verified by state vectors in X1).
import numpy as np
from x2lib import *
rng = np.random.default_rng(42)
def antis_with_pure(n, npure, rng):
    # antisymmetric contraction with npure exactly pure 2x2 blocks (|xi| = 1) and the rest |xi| < 1, random rotation
    d = np.zeros((n, n)); k = n // 2
    for j in range(k):
        x = 1.0 if j < npure else rng.uniform(-0.95, 0.95)
        d[2*j:2*j+2, 2*j:2*j+2] = [[0, x], [-x, 0]]
    O = randO(n, rng, allow_reflection=False); return O @ d @ O.T, O, k
worst_eig = 0; minQ_allowed = np.inf; worst_rel = 0; cnt = 0
for t in range(300):
    mA, mB = rng.integers(1, 4), rng.integers(1, 4); a, b = 2 * mA, 2 * mB
    pA = int(rng.integers(0, mA + 1)) if t % 2 else 0; pB = int(rng.integers(0, mB + 1)) if t % 2 else 0
    X, OA, _ = antis_with_pure(a, pA, rng); W, OB, _ = antis_with_pure(b, pB, rng)
    L = np.linalg.inv(np.eye(a) - X); R = np.linalg.inv(np.eye(b) + W)
    T = np.kron(R.T, L); Qmat = 0.5 * (T + T.T) / 2          # Q(Y) = vec(Y)^T Qmat vec(Y)  (column-major vec)
    xi = np.imag(np.linalg.eigvals(X)); om = np.imag(np.linalg.eigvals(W))
    pred = np.sort([(1 - w * x) / ((1 + w * w) * (1 + x * x)) for w in om for x in xi])
    ev = np.sort(np.linalg.eigvalsh(Qmat))
    worst_eig = max(worst_eig, np.abs(2 * ev - pred).max())     # eigenvalues of Q are HALF the stated ones
    # allowed Y: zero rows on pure A directions and zero columns on pure B directions
    Y0 = rng.normal(size=(a, b)); Y0[:, :] = OA @ np.diag([0.0] * (2 * pA) + [1.0] * (a - 2 * pA)) @ OA.T @ Y0 @ OB @ np.diag([0.0] * (2 * pB) + [1.0] * (b - 2 * pB)) @ OB.T
    if np.linalg.norm(Y0) < 1e-12: continue
    Y0 /= np.linalg.norm(Y0)
    q = float(Y0.flatten('F') @ Qmat @ Y0.flatten('F')); minQ_allowed = min(minQ_allowed, q)
    qd = 0.5 * np.trace(Y0.T @ L @ Y0 @ R); assert abs(q - qd) < 1e-12
    for eps in (1e-3,):
        G = np.block([[X, eps * Y0], [-(eps * Y0).T, W]])
        if np.linalg.norm(G, 2) > 1 + 1e-12: continue
        g = gm2_formula(G, mA, mB); worst_rel = max(worst_rel, abs(g - eps**2 * q) / (eps**2 * q)); cnt += 1
print('eigenvalues of the matrix of Q vs doc formula: max |2*eig(Q) - formula| = %.2e (the stated eigenvalues are those of 2Q)' % worst_eig)
print('allowed Y (zero on pure local modes), including pure modes in both parties: min Q(Y)/||Y||_F^2 = %.4f' % minQ_allowed)
print('GM2 vs Q(Y) at ||Y|| = 1e-3 on %d allowed cases (pure modes included): max relative error %.2e' % (cnt, worst_rel))
