"""S6: is monotonicity needed? scan non-monotone and partly constant rho (tracker #226 blind review)."""
import random, itertools
from fractions import Fraction as F
from s4a_s6 import S6
rng = random.Random(5)
found = {}
for n in [3, 4, 5]:
    cnt = {'zero': 0, 'nonzero': 0, 'unknown': 0}
    for trial in range(300 if n == 3 else 120):
        rho = [F(rng.randint(1, 6)) for _ in range(n)]
        t = F(rng.randint(1, 8), rng.randint(1, 4))
        (v, c), d = S6(n, rho, t)
        cnt[v] += 1
        if v != 'zero':
            found.setdefault(n, []).append(([str(x) for x in rho], str(t), d, v))
    print('n', n, cnt)
for n, lst in found.items():
    for row in lst[:12]:
        print('nonzero/unknown at n=%d rho=%s t=%s dimL=%d %s' % ((n,) + row))
    print('distinct rho patterns at n=%d:' % n, sorted(set(tuple(r[0]) for r in lst))[:20])
