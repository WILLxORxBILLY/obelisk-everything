"""Debug aid (tracker #203): local decay rate of H under the records' discrete step against the
exact mode prediction, one small case. Kept as evidence; not part of the findings."""
import sys, math, random
sys.path.insert(0, __file__.rsplit('/', 2)[0])
from cone_lib import *
from fractions import Fraction as F
import numpy as np
random.seed(5)
n = 3
p = [F(1), F(2)]; q = [F(3), F(1, 2)]
lam, phi_, pi_, L = line_spectrum(p, q, n)
Rh = halfRate(p, q, n); M = to_np(generator(Rh))
outmax = max(sum(Rh[i][j] for j in range(len(Rh)) if j != i) for i in range(len(Rh)))
tau = float(1 / outmax) / 10
A = fold_matrix(n)
v = np.array([float(random.randint(1, 99)) for _ in places(n)])
S = np.eye(len(v)) + tau * M
pf, mode = predicted_H_factor_discrete(list(A @ v), n, lam, phi_, tau)
print("lam", lam, "tau", tau, "pred factor", pf, mode, "rate/lam1", -math.log(pf) / tau / lam[1])
C, D = mode_coeffs(list(A @ v), n, phi_)
print("C", C)
Hs = []
for k in range(3001):
    if k % 150 == 0:
        h = H_from_U(A @ v, n); Hs.append((k, h))
    v = S @ v
for (k1, h1), (k2, h2) in zip(Hs, Hs[1:]):
    print(k2, f"{h2:.3e}", f"local rate/lam1 {-(math.log(h2) - math.log(h1)) / (k2 - k1) / tau / lam[1]:.4f}")
