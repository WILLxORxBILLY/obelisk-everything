"""S11: largest law-invariant subspace on which the reading vanishes (unobservable subspace), exact (tracker #226)."""
import sys, random
from fractions import Fraction as F
from lib import *
from s1_s4_s5 import fam_S1

def unobservable_dim(Lam, A):
    N = len(A)
    rows = []; cur = [list(r) for r in Lam]
    for _ in range(N):
        rows += cur
        cur = matmul(cur, A)
    return N - rank(rows)

if __name__ == '__main__':
    nmax = int(sys.argv[1]) if len(sys.argv) > 1 else 7
    rng = random.Random(17)
    for n in range(2, nmax + 1):
        for label in ['all ones', 'random rational']:
            if label == 'all ones':
                p = {k: F(1) for k in range(n)}; q = {k: F(1) for k in range(n + 1)}
            else:
                p = {k: rand_frac(rng) for k in range(n)}; q = {k: rand_frac(rng) for k in range(n + 1)}
            th = {k: F(0) for k in range(n)}
            A = generator(n, fam_S1(n, F(1, 2), p, q, th))
            res = {}
            for nm, Lam in [('S', read_S(n)), ('ac', read_ac(n)), ('dn', read_dn(n)),
                            ('dn+ac', read_dn(n) + read_ac(n)), ('T1/2', read_T(n, F(1, 2)))]:
                res[nm] = (unobservable_dim(Lam, A), len(places(n)) - rank(Lam))
            print('S11 n=%d %s  (unobservable dim, kernel dim):' % (n, label), res, ' n(n-1)/2 =', n * (n - 1) // 2)
