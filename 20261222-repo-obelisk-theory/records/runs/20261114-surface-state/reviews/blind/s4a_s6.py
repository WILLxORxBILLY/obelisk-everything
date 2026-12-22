"""S4(a) and S6: exact decision on admissible members (tracker #226 blind review)."""
import sys, random
from fractions import Fraction as F
from lib import *
from cone_tools import decide
from s1_s4_s5 import S4_check, fam_S1, S1_check

def S4a(n):
    res, cons, ridx, U = S4_check(n)
    return decide(cons, ridx)

def S1_basis(n, w):
    U = unknowns(n, removal=False)
    fam = []
    names = [('p', k) for k in range(n - 1)] + [('q', k) for k in range(1, n)] + [('th', k) for k in range(n - 1)]
    for nm in names:
        p = {k: F(0) for k in range(n)}; q = {k: F(0) for k in range(n + 1)}; th = {k: F(0) for k in range(n)}
        {'p': p, 'q': q, 'th': th}[nm[0]][nm[1]] = F(1)
        r = fam_S1(n, w, p, q, th)
        fam.append([r.get(u, F(0)) for u in U])
    return fam, U

def S6(n, rho, t):
    fam, U = S1_basis(n, F(1, 2))
    P = places(n)
    pi = [F(rho[i]) if i > j else F(t) * F(rho[i]) for (i, j) in P]
    # A(r) pi = 0, linear in family coefficients
    cols = []
    for b in fam:
        A = generator(n, {u: v for u, v in zip(U, b)})
        cols.append(matvec(A, pi))
    E = [list(r) for r in zip(*cols)]
    co = nullspace(E)
    L = [[sum((c[a] * fam[a][k] for a in range(len(fam))), F(0)) for k in range(len(U))] for c in co]
    return decide(L, list(range(len(U)))), len(L)

if __name__ == '__main__':
    nmax = int(sys.argv[1]) if len(sys.argv) > 1 else 6
    for n in range(2, nmax + 1):
        r = S4a(n)
        print('S4a', n, r[0], 'certificate/witness length', len(r[1]) if isinstance(r[1], list) else r[1])
    rng = random.Random(1)
    for n in range(2, nmax + 1):
        cases = [('ring 2i+1, t=1/2', [2 * i + 1 for i in range(n)], F(1, 2))]
        for _ in range(4):
            rho = sorted(set(rand_frac(rng, 1, 30, 5) for _ in range(3 * n)))[:n]
            while len(rho) < n: rho.append(rho[-1] + 1)
            cases.append(('increasing random', rho, rand_frac(rng, 1, 9, 4)))
        cases.append(('constant rho=1, t=1', [1] * n, F(1)))
        cases.append(('constant rho=1, t=1/2', [1] * n, F(1, 2)))
        cases.append(('decreasing 2(n-i)-1', [2 * (n - i) - 1 for i in range(n)], F(1, 2)))
        for _ in range(4):
            rho = [rand_frac(rng, 1, 30, 5) for _ in range(n)]
            cases.append(('random non-monotone', rho, rand_frac(rng, 1, 9, 4)))
        for name, rho, t in cases:
            (verdict, cert), dimL = S6(n, rho, t)
            extra = ''
            if verdict == 'nonzero':
                extra = 'support=%d' % sum(1 for v in cert if v != 0)
            print('S6', n, name, [str(v) for v in rho], 't=%s' % t, 'dim(closing & pi at rest)=%d' % dimL, verdict, extra)
