"""X4 t03b: rerun the adversarial search of t03 for m = 1 and m = 2 (fewer restarts) and recompute the best
points at 50 digits: ||Gamma1|| against ||Gamma||, and lambda_min(calG - calG1) for the Loewner objective."""
import sys
import numpy as np
import mpmath as mp
from scipy.optimize import minimize
from t03_adversarial_core import build, obj_norm, obj_loew

rng = np.random.default_rng(int(sys.argv[1]) if len(sys.argv) > 1 else 3313)
mp.mp.dps = 50


def mp_all(G, nA):
    Gm = mp.matrix(G.tolist())
    a = 2 * nA
    m2 = Gm.rows - a
    X = Gm[0:a, 0:a]; Y = Gm[0:a, a:a + m2]; W = Gm[a:a + m2, a:a + m2]
    K = Y.T * mp.inverse(mp.eye(a) - X) * Y
    P = (K + K.T) / 2; B = (K - K.T) / 2
    E, Q = mp.eigsy(P)
    Ph = Q * mp.diag([mp.sqrt(e) for e in E]) * Q.T
    Pih = Q * mp.diag([1 / mp.sqrt(e) for e in E]) * Q.T
    Bt = Pih * B * Pih
    M2 = mp.eye(m2) - Bt * Bt
    E2, Q2 = mp.eigsy((M2 + M2.T) / 2)
    Y1 = Q2 * mp.diag([mp.sqrt(e) for e in E2]) * Q2.T * Ph
    G1 = mp.matrix(2 * m2, 2 * m2)
    for i in range(m2):
        for j in range(m2):
            G1[i, j] = Bt[i, j]; G1[i, m2 + j] = Y1[i, j]; G1[m2 + j, i] = -Y1[i, j]; G1[m2 + i, m2 + j] = W[i, j]
    n1 = mp.sqrt(max(mp.eigsy(G1.T * G1)[0])); n0 = mp.sqrt(max(mp.eigsy(Gm.T * Gm)[0]))
    # Loewner gap calG - calG1
    Ia = mp.eye(a); Im2 = mp.eye(m2)
    calG = Y.T * mp.inverse(Ia + 1j * X) * Y
    calG1 = Y1.T * mp.inverse(Im2 + 1j * Bt) * Y1
    D = calG - calG1; D = (D + D.H) / 2
    eD = min(mp.eighe(D)[0])
    scale = max(abs(x) for x in mp.eighe((calG + calG.H) / 2)[0])
    return n1, n0, eD / scale


for (nA, m) in [(2, 1), (3, 1), (2, 2), (3, 2), (4, 2)]:
    n = 2 * (nA + m); npar = n * (n - 1) // 2 + nA + m
    bestN = (-np.inf, None); bestL = (np.inf, None)
    for start in range(4):
        th0 = rng.normal(size=npar) * rng.choice([0.3, 1.0, 2.0])
        r1 = minimize(obj_norm, th0, args=(nA, m), method='Powell', options={'maxiter': 5000, 'xtol': 1e-10, 'ftol': 1e-13})
        if -r1.fun > bestN[0]:
            bestN = (-r1.fun, r1.x)
        r2 = minimize(obj_loew, th0, args=(nA, m), method='Powell', options={'maxiter': 5000, 'xtol': 1e-10, 'ftol': 1e-13})
        if r2.fun < bestL[0]:
            bestL = (r2.fun, r2.x)
    n1, n0, _ = mp_all(build(bestN[1], nA, m), nA)
    _, _, eD = mp_all(build(bestL[1], nA, m), nA)
    print(f'(n_A, m) = ({nA}, {m}): norm objective: double ||Gamma1|| {bestN[0]:.13f}; 50 digits ||Gamma1|| '
          f'{mp.nstr(n1, 16)} vs ||Gamma|| {mp.nstr(n0, 16)} (difference {mp.nstr(n1 - n0, 3)}). '
          f'Loewner objective: double {bestL[0]:.2e}; 50 digits {mp.nstr(eD, 3)}', flush=True)
