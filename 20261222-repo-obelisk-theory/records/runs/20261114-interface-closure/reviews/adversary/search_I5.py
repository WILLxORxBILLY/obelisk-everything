"""I5 attacked with rates zero wherever its hypothesis allows; and the symmetric 'exactly'.
tracker #226 adversary."""
import random
from fractions import Fraction as F
from la import *
from board_mine import *
rng = random.Random(5)
viol = tested = 0
mins = {}
for trial in range(600):
    n = rng.choice([2, 3, 4, 5])
    p = rng.choice([0.0, 0.0, 0.2, 0.5, 1.0])
    sym = rng.random() < 0.3
    rates = {}
    for c in cells(n):
        for e in neighbours(n, c, False):
            if rng.random() < p:
                rates[(idx(n, c), idx(n, e))] = F(rng.randint(1, 4))
    for c in cells(n):
        if sector(c) == 'O':
            rates[(idx(n, c), idx(n, (c[0] - 1, c[1])))] = rates.get((idx(n, c), idx(n, (c[0] - 1, c[1]))), 0) or F(rng.randint(1, 4))
    if sym:
        R = lambda x: idx(n, (cells(n)[x][1], cells(n)[x][0]))
        keys = set(rates) | {(R(x), R(y)) for (x, y) in rates}
        rates = {(x, y): rates.get((x, y), 0) + rates.get((R(x), R(y)), 0) for (x, y) in keys}
    Q = generator(n * n, rates)
    surf = [[F(1) if t == idx(n, (k, k)) else F(0) for t in range(n * n)] for k in range(n)]
    d = len(krylov(surf, Q)[0])
    tested += 1
    if d < n * (n + 1) // 2 or (sym and d != n * (n + 1) // 2):
        viol += 1
        print('VIOLATION', n, sym, d, rates)
    mins[n] = min(mins.get(n, 99), d)
print('tested', tested, 'violations', viol, 'smallest seen', mins, 'bound', {n: n*(n+1)//2 for n in mins})
