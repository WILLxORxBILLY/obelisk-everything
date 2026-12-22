"""Search laws satisfying I6's (H) exactly as worded, with rates zero wherever (H) allows, for
(1) inside rank below (n-1)(n-2)/2, (2) total below rank+n, (3) full inside rank but some inside
amount NOT readable.  tracker #226 adversary."""
import random, sys
from fractions import Fraction as F
from la import *
from board_mine import *

rng = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 3)
def rr(): return F(rng.randint(1, 5), rng.randint(1, 2))
found = {'low_rank': 0, 'low_total': 0, 'full_not_readable': 0, 'generic_rank_drop': 0}
tested = 0
for trial in range(int(sys.argv[2]) if len(sys.argv) > 2 else 400):
    n = rng.choice([3, 4, 5])
    p = rng.choice([0.0, 0.1, 0.3, 0.6])
    eq = rng.random() < 0.3
    rates = {}
    for c in cells(n):
        for e in neighbours(n, c, False):
            if rng.random() < p:
                rates[(idx(n, c), idx(n, e))] = F(1) if eq else rr()
    for k in range(n - 1):
        rates[(idx(n, (k, k)), idx(n, (k + 1, k)))] = F(1) if eq else rr()
    for c in cells(n):
        if sector(c) == 'I':
            rates[(idx(n, c), idx(n, (c[0], c[1] - 1)))] = F(1) if eq else rr()
    Q = generator(n * n, rates)
    inside = [idx(n, c) for c in cells(n) if sector(c) == 'I']
    B, K = krylov(tally_rows(n), Q)
    r_in = rank([[v[x] for x in inside] for v in K], len(inside))
    tested += 1
    if r_in < (n - 1) * (n - 2) // 2:
        found['low_rank'] += 1; print('LOW RANK', n, rates)
    if len(B) < r_in + n:
        found['low_total'] += 1; print('LOW TOTAL', n, rates)
    if r_in < n * (n - 1) // 2:
        found['generic_rank_drop'] += 1
    if r_in == n * (n - 1) // 2:
        readable = sum(B.contains([F(1) if t == x else F(0) for t in range(n * n)]) for x in inside)
        if readable < len(inside):
            found['full_not_readable'] += 1
            if found['full_not_readable'] <= 3:
                print(f'FULL RANK BUT NOT READABLE: n={n}, dim K={len(B)}, readable {readable}/{len(inside)}, rates={ {k: str(v) for k, v in rates.items()} }')
print('tested', tested, found)
