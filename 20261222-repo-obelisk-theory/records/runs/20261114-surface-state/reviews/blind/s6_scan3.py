"""S6: at n >= 4, does every non-zero admissible case have two neighbouring rho equal? (tracker #226)"""
import random
from fractions import Fraction as F
from s4a_s6 import S6
rng = random.Random(21)
for n in [4, 5, 6]:
    tie_nz = notie_nz = tie_z = notie_z = 0; ex = None
    for _ in range(150 if n < 6 else 60):
        rho = [F(rng.randint(1, 5)) for _ in range(n)]
        t = F(rng.randint(1, 8), rng.randint(1, 4))
        (v, c), d = S6(n, rho, t)
        tie = any(rho[i] == rho[i + 1] for i in range(n - 1))
        if v == 'nonzero':
            if tie: tie_nz += 1
            else: notie_nz += 1; ex = ex or (rho, t)
        else:
            if tie: tie_z += 1
            else: notie_z += 1
    print('n=%d  neighbour tie: nonzero %d zero %d | no neighbour tie: nonzero %d zero %d  first no-tie nonzero: %s'
          % (n, tie_nz, tie_z, notie_nz, notie_z, ex and ([str(x) for x in ex[0]], str(ex[1]))))
