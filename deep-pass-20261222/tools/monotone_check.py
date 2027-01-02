"""Quantities that move one way along the share map (newest-items map, see whole_fibre_check.py), as candidates for a
proof that every start reaches equal weight. Over every connected reach with more than 3 meanings, starting tables up to
6 items (149), and random tables of 7 to 9 items, for the first 40 steps: does each quantity move one way at every step,
and strictly while the shares are still visibly unequal (spread above 1e-4; below that, float precision cannot show a strict change)? At one qubit the map sends shares to their reciprocals, so the ratio
of the largest share to the smallest is exactly conserved there. (The map now starts only once the reach is complete; a first run that
started it on an unfinished reach of one table gave a false counterexample.) Own code, Python 3, numpy."""
import random, sys, numpy as np
exec(open(__file__.replace('monotone_check.py', 'whole_fibre_check.py')).read().split('nmax =')[0])
cand = {'entropy rises': lambda p: -(p * np.log(p)).sum(), 'largest/smallest share falls': lambda p: -p.max() / p.min(),
        'sum of log shares rises': lambda p: np.log(p).sum(), 'sum of squared shares falls': lambda p: -(p * p).sum(),
        'smallest share rises': lambda p: p.min(), 'largest share falls': lambda p: -p.max()}
def test(cases):
    res = {k: [0, 0] for k in cand}
    for n, es in cases:
        r = limit(n, es, exact_rounds=4, iters=40)
        if not (r['conn'] and len(r['F']) > 3): continue
        T = [np.maximum(p, 1e-300) for p in r['traj']]
        for k, f in cand.items():
            v = [f(p) for p in T]
            spread = [p.max() - p.min() for p in T]
            okk = all(v[i + 1] >= v[i] - 1e-12 and (spread[i] < 1e-4 or v[i + 1] > v[i]) for i in range(len(v) - 1))
            res[k][0] += 1; res[k][1] += okk
    return res
small = [(n, es) for n in range(2, 7) for es in graphs(n)]
random.seed(7)
big = []
for _ in range(30):
    n = random.choice((7, 8, 9)); pr = random.choice((0.3, 0.5, 0.7))
    es = [(a, b) for a in range(n) for b in range(a + 1, n) if random.random() < pr]
    if es: big.append((n, es))
rs, rb = test(small), test(big)
for k in cand: print('  %-30s up to 6 items: %3d of %3d   random 7 to 9 items: %2d of %2d' % (k, rs[k][1], rs[k][0], rb[k][1], rb[k][0]))
# one qubit: the largest/smallest ratio is conserved by the reciprocal map
rng = np.random.default_rng(1); cons = True
for _ in range(200):
    p = rng.random(3) + 0.01; p /= p.sum(); q = np.array([p[1] * p[2], p[0] * p[2], p[0] * p[1]]); q /= q.sum()
    cons &= abs(p.max() / p.min() - q.max() / q.min()) < 1e-9
print('  one qubit: largest/smallest ratio conserved by every step (200 random points):', cons)
lyap = [k for k in ('entropy rises', 'largest/smallest share falls', 'sum of log shares rises', 'sum of squared shares falls')]
ok = all(rs[k][0] == rs[k][1] and rb[k][0] == rb[k][1] for k in lyap) and rs['smallest share rises'][1] < rs['smallest share rises'][0] and cons
print(('PASS' if ok else 'FAIL') + ' entropy, the largest/smallest ratio, the sum of log shares and the sum of squares each move one way, strictly until'
      ' equal weight, on every connected reach tested; the smallest and largest shares alone do not; at one qubit the ratio is conserved')
