"""T13: at X = W = 0 (A and B maximally mixed), the right side of (5) divided by 16 equals (1/2) sum p(1-p)/(1+p)^2 over the eigenvalues p of
P = Y^T Y (each counted once per Majorana), while GM2 = (1/2) sum log((1+p)/(1+p^2)). Own code."""
import numpy as np, sys
sys.path.insert(0, '.')
from fg import *
rng = np.random.default_rng(43)
worst = 0
for t in range(200):
    nA, nB = rng.integers(1, 4), rng.integers(1, 4); a, b = 2*nA, 2*nB
    Ym = rng.standard_normal((a, b)); Ym /= max(1, np.linalg.norm(Ym, 2) * rng.uniform(1.0, 1.5))
    Gab = np.block([[np.zeros((a, a)), Ym], [-Ym.T, np.zeros((b, b))]])
    G = purify(Gab); n2 = a + b
    I = np.eye(n2); y = I - Gab; Nn = np.linalg.inv(y); O = 2*Nn - I; K = G[:n2, n2:]; KA, KB = K[:a], K[a:]
    rhs5 = sq(KA @ KB.T) + sq(KB.T @ O[a:, :a]) + sq(KA.T @ O[:a, a:])
    p = np.linalg.eigvalsh(Ym.T @ Ym)
    pred = 8*np.sum(p*(1-p)/(1+p)**2)        # 16 * (1/2) sum
    gm = -0.5*np.log(ratio_thm1(Gab, nA)); gm_pred = 0.5*np.sum(np.log((1+p)/(1+p**2)))
    worst = max(worst, abs(rhs5 - pred), abs(gm - gm_pred))
print('max |rhs(5) - 8 sum p(1-p)/(1+p)^2|, |GM2 - 1/2 sum log((1+p)/(1+p^2))| over 200 cases: %.2e' % worst)
for p in [0.9, 0.99, 0.999]:
    print('p=%.3f: GM2/(p(1-p)) = %.4f, (5)-bound/(p(1-p)) = %.4f, (a)-bound/(p(1-p)) = %.4f' % (p, 0.5*np.log((1+p)/(1+p*p))/(p*(1-p)), 0.5/(1+p)**2, 1/8))
