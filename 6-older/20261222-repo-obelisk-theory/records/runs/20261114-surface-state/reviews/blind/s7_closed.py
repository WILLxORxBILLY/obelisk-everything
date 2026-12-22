"""S7: an explicit closed non-affine summary on a single circuit (n = 2), and an exhaustive
polynomial search for closed summaries on the rich n = 3 component (tracker #226)."""
import random, itertools
from fractions import Fraction as F
from lib import *
from s7 import lattice_K

# polynomials: dict from exponent tuples to Fraction
def padd(a, b, c=F(1)):
    r = dict(a)
    for k, v in b.items():
        r[k] = r.get(k, F(0)) + c * v
        if r[k] == 0: del r[k]
    return r
def pmul(a, b):
    r = {}
    for k1, v1 in a.items():
        for k2, v2 in b.items():
            k = tuple(x + y for x, y in zip(k1, k2))
            r[k] = r.get(k, F(0)) + v1 * v2
    return {k: v for k, v in r.items() if v != 0}
def ppow(a, d, nv):
    r = {tuple([0] * nv): F(1)}
    for _ in range(d): r = pmul(r, a)
    return r

def single_circuit_example():
    n = 2; Kc = lattice_K(n, 'T', F(1, 2)); P = places(n)
    M = [list(r) for r in zip(*Kc)]
    c = nullspace(M)[0]
    # particular solution a(y): pick e with K e = y using the pivot columns
    def a_of(y):
        # columns of (0,0) and (1,1) are e0 and e1: a = (y0, 0, y1)
        return [y[0], F(0), y[1]]
    phi = lambda s: s ** 3 - 2 * s * s  # not affine
    def f(x, u, y):
        return c[x] * phi((u - a_of(y)[x]) / c[x])
    rng = random.Random(4); worst = F(0)
    for _ in range(200):
        e = [F(rng.randint(-50, 50), rng.randint(1, 9)) for _ in P]
        y = matvec(M, e)
        tot = [sum((M[a][x] * f(x, e[x], y) for x in range(len(P))), F(0)) for a in range(n)]
        worst = max(worst, max(abs(t) for t in tot))
    return c, worst

def rich_search(n, kind, w, deg=3, seed=0):
    Kc = lattice_K(n, kind, w); M = [list(r) for r in zip(*Kc)]; N = len(Kc)
    V = nullspace(M); nv = len(V)
    rng = random.Random(seed)
    a = [F(rng.randint(-5, 5), rng.randint(1, 4)) for _ in range(N)]  # a base point of one fibre
    # e_x(s) = a_x + sum_l V_l[x] s_l
    ex = []
    for x in range(N):
        p = {tuple([0] * nv): a[x]} if a[x] != 0 else {}
        for l in range(nv):
            if V[l][x] != 0:
                key = tuple(int(i == l) for i in range(nv))
                p = padd(p, {key: V[l][x]})
        ex.append(p)
    # unknowns c[x][d], d = 0..deg ; condition: sum_x k_x sum_d c[x][d] e_x(s)^d has no non-constant monomial
    unknowns_ = [(x, d) for x in range(N) for d in range(deg + 1)]
    powers = {(x, d): ppow(ex[x], d, nv) for x in range(N) for d in range(deg + 1)}
    monos = sorted(set(k for p in powers.values() for k in p if any(k)))
    rows = []
    for comp in range(len(M)):
        for mono in monos:
            rows.append([M[comp][x] * powers[(x, d)].get(mono, F(0)) for (x, d) in unknowns_])
    sol = nullspace(rows)
    nonaffine = [s for s in sol if any(s[i] != 0 for i, (x, d) in enumerate(unknowns_) if d >= 2)]
    # affine solutions: slopes equal across all places?
    slopes_equal = all(len(set(s[i] for i, (x, d) in enumerate(unknowns_) if d == 1)) == 1 for s in sol)
    # the expected family: arbitrary constants g_x (N dims) + one common slope (1 dim) = N + 1 ... but constants
    # g_x are free (sum k_x g_x is a function of y only), so expected dim = N + 1
    return len(sol), len(nonaffine), slopes_equal, N + 1

if __name__ == '__main__':
    c, worst = single_circuit_example()
    print('S7 single circuit (n=2, Two points w=1/2): circuit', [str(v) for v in c],
          '; f_x(u,y) = c_x*phi((u - a_x(y))/c_x), phi(s) = s^3 - 2 s^2; max |sum_x k_x f_x| over 200 exact random states =', worst)
    for n, kind, w in [(2, 'T', F(1, 2)), (3, 'T', F(1, 2)), (3, 'T', F(1, 3)), (3, 'S', F(1, 2)), (4, 'T', F(1, 2)), (4, 'S', F(1, 2))]:
        for deg in [2, 3, 4]:
            if n == 4 and deg > 3: continue
            d, na, se, exp = rich_search(n, kind, w, deg)
            print('S7 polynomial search n=%d %s w=%s degree<=%d: solution dim %d (expected affine family %d); non-affine solutions %d; one common slope in every solution: %s'
                  % (n, kind, w, deg, d, exp, na, se))
