"""Reviewer's adversarial check (tracker #203 review): T4's isotropic case.
Across-link rates = c * down-link rates (c = k^2, one profile scaled), half cells.
Does hidden information (H_unf) get created from folded products? Is c = 1 the only zero?"""
import sys, random
from fractions import Fraction as F
import numpy as np
from scipy.linalg import expm
sys.path.insert(0, sys.argv[1])
from cone_lib import halfRate4, wallRate, netFlow, fold, rowTot, places, generator, to_np, fold_matrix, H_from_U
random.seed(7)
def rr(lo=1, hi=6): return F(random.randint(lo, hi), random.randint(lo, hi))
def folded_product(m, n): return [m[d]*m[a]*(1 if d == a else 2) for (d, a) in places(n)]
def kappa_H(v, nf, n):
    T = sum(v, F(0)); U = [x/T for x in fold(v, n)]; Ud = [x/T for x in fold(nf, n)]
    m = rowTot(U, n); md = rowTot(Ud, n); s = F(0)
    for i in range(n):
        for j in range(n):
            e = Ud[i*n+j] - md[i]*m[j] - m[i]*md[j]; s += e*e/(m[i]*m[j])
    return s/2
for n in (3, 4, 5, 6):
    p = [rr() for _ in range(n-1)]; q = [rr() for _ in range(n-1)]
    m = [rr() for _ in range(n)]
    v = folded_product(m, n)
    row = []
    for c in (F(1,4), F(1,2), F(1), F(2), F(4)):
        R = halfRate4(p, q, [c*x for x in p], [c*x for x in q], n)
        k = kappa_H(v, netFlow(R, v), n)
        # continuous run from the folded product
        M = to_np(generator(R)); A = fold_matrix(n); v0 = np.array([float(x) for x in v])
        Hs = [H_from_U(A @ (expm(t*M) @ v0), n) for t in (0.0, 1e-3, 1e-2, 0.1, 1.0)]
        row.append((str(c), float(k), ["%.2e" % h for h in Hs]))
    print("n=%d" % n)
    for r in row: print("   c=%-4s kappa=%.4e  H(t=0,1e-3,1e-2,0.1,1)=%s" % r)
