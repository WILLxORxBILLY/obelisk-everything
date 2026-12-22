"""S6: strictly increasing rho scan, plus explicit witnesses where the hypothesis fails (tracker #226)."""
import random
from fractions import Fraction as F
from lib import unknowns, places, generator, matvec, read_T, law_matrix
from s4a_s6 import S6
rng = random.Random(11)
bad = []
tot = 0
for n in [3, 4, 5, 6]:
    for trial in range(200 if n < 5 else 40):
        steps = [F(rng.randint(1, 1000), rng.choice([1, 10, 1000])) for _ in range(n)]
        rho = []; s = F(0)
        for st in steps:
            s += st; rho.append(s)
        t = F(rng.randint(1, 10 ** 4), rng.choice([1, 100, 10 ** 4]))
        (v, c), d = S6(n, rho, t)
        tot += 1
        if v != 'zero': bad.append((n, rho, t, v))
print('strictly increasing cases tried', tot, 'not zero:', len(bad), bad[:3])

def show(n, rho, t):
    (v, c), d = S6(n, rho, t)
    U = unknowns(n, removal=False)
    print('n=%d rho=%s t=%s verdict=%s' % (n, [str(x) for x in rho], t, v))
    if v == 'nonzero':
        r = {u: x for u, x in zip(U, c) if x != 0}
        for u, x in r.items(): print('   rate %s -> %s = %s' % (u[1], u[2], x))
        A = generator(n, r)
        P = places(n); pi = [F(rho[i]) if i > j else t * F(rho[i]) for (i, j) in P]
        print('   A pi = 0:', all(x == 0 for x in matvec(A, pi)), '; T^1/2 closes:', law_matrix(read_T(n, F(1, 2)), A)[1],
              '; all rates >= 0:', all(x >= 0 for x in c))
show(3, [F(1), F(1), F(2)], F(1, 2))
show(3, [F(5), F(3), F(6)], F(6))
show(3, [F(1), F(3), F(5)], F(1, 2))
