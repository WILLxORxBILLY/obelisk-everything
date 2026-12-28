"""Candidate for a convergence proof: the sum of log shares (N times the log of their geometric mean, largest exactly at
equal weight) over two steps of the share map, from arbitrary shares with every meaning present. Result in random
sampling: it rose over every two steps except from very lopsided shares. That threshold is an artifact of sampling: a
targeted search (audit J) finds falls from shares with a largest/smallest ratio of only 44 (edges on 9 marks), checked
exactly in region_counterexample_check.py. So it is not a universal quantity for a proof. This script uses floats only. Tested on
full families (ranks 4, 6, 8), edges on 5, 7, 9 marks, and the quadratic sets of 10, 28, 36, 120 and 136 meanings:
many random starts, some very lopsided, some near equal weight. Also: one step at a time it does not always rise; at
one qubit two steps are the identity, so it is exactly conserved there. And from every such start the map ends at
equal weight. Own code, Python 3, numpy. The map is the newest-items share map of the session-built round process (PREMISE-LEDGER.md
S0 to S6), not the register's traces (SEQUENTIAL-TRACES.md)."""
import itertools, numpy as np
rng = np.random.default_rng(20261226)
def Bk(k): return lambda u, v: sum(((u >> 2*i) & 1) * ((v >> 2*i+1) & 1) + ((u >> 2*i+1) & 1) * ((v >> 2*i) & 1) for i in range(k)) & 1
def full(k): return list(range(1, 4 ** k)), Bk(k)
def edges(d):
    F = [sum(1 << x for x in e) for e in itertools.combinations(range(d), 2)]
    return F, (lambda u, v: 1 if bin(u & v).count('1') == 1 else 0)
def quad(k, elliptic):
    B = Bk(k)
    def Q(x):
        q = sum(((x >> 2*i) & 1) * ((x >> 2*i+1) & 1) for i in range(k))
        if elliptic: q += (x & 1) + ((x >> 1) & 1)
        return q & 1
    return [x for x in range(1, 4 ** k) if Q(x)], B
fams = [('full rank 4', full(2)), ('full rank 6', full(3)), ('full rank 8', full(4)), ('edges 5 marks', edges(5)), ('edges 7 marks', edges(7)),
        ('edges 9 marks', edges(9)), ('quadratic 10 (rank 4)', quad(2, 1)), ('quadratic 28 (rank 6)', quad(3, 0)), ('quadratic 36 (rank 6)', quad(3, 1)),
        ('quadratic 120 (rank 8)', quad(4, 0)), ('quadratic 136 (rank 8)', quad(4, 1))]
ok = True
for name, (F, B) in fams:
    idx = {x: i for i, x in enumerate(F)}; S = set(F); N = len(F)
    P = np.array([(idx[u], idx[v], idx[u ^ v]) for u in F for v in F if u < v and B(u, v) and (u ^ v) in S])
    def step(p):
        q = np.bincount(P[:, 2], weights=p[P[:, 0]] * p[P[:, 1]], minlength=N); return q / q.sum()
    starts = 400 if N < 100 else 60
    wrong2 = wrong1 = tot = 0; worst = 0.0; low = float('inf')
    for t in range(starts):
        kind = t % 3
        if kind == 0: p = rng.dirichlet(np.ones(N) * rng.choice([0.05, 0.2, 1, 5]))
        elif kind == 1: p = np.ones(N) / N * np.exp(rng.normal(0, 0.01, N))
        else: p = np.exp(rng.normal(0, 3, N))
        p = np.maximum(p, 1e-14); p /= p.sum()
        for s in range(12):
            q1 = step(p); q2 = step(q1); tot += 1
            L0, L1, L2 = np.log(p).sum(), np.log(q1).sum(), np.log(q2).sum()
            spread = p.max() / p.min() - 1
            if L2 < L0 - 1e-12 or (spread > 1e-6 and not L2 > L0): wrong2 += 1; low = min(low, spread + 1)
            if L1 < L0 - 1e-12: wrong1 += 1
            p = q2
        for s in range(150): p = step(p)
        worst = max(worst, abs(p * N - 1).max())
    # (corrected Dec 28, audit L2-34) the PASS condition used to require also low >= 5e3, i.e. that falls occur only from
    # largest/smallest ratios of at least 5,000. That certified a threshold that a targeted search breaks at 44
    # (region_counterexample_check.py). The ratio is now only reported, not tested.
    ok &= worst < 1e-8
    print('%-24s %5d double steps: two-step sum of logs fell %d times%s (one step at a time: %d); worst final departure from equal weight %.1e'
          % (name, tot, wrong2, '' if not wrong2 else ', only from largest/smallest >= %.0e' % low, wrong1, worst))
p = rng.dirichlet(np.ones(3), 200); cons = True
for a, b, c in p:
    q = np.array([b * c, a * c, a * b]); q /= q.sum(); r = np.array([q[1] * q[2], q[0] * q[2], q[0] * q[1]]); r /= r.sum()
    cons &= abs(np.log(r).sum() - np.log([a, b, c]).sum()) < 1e-9
print('one qubit: two steps return the same shares, so the sum of logs is exactly conserved (200 random points):', cons)
print(('PASS' if ok and cons else 'FAIL') + ' every start tested, however lopsided, ended at equal weight on every family tested (the PASS tests only this'
      ' and the one-qubit conservation). Not tested: where the two-step sum of log shares falls; random sampling found falls only from'
      ' lopsided shares, but this is no threshold: a targeted search finds falls from ratio 44 (region_counterexample_check.py)')
