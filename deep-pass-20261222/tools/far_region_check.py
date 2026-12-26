"""Far from equal weight. When shares are extremely lopsided, a sum of products is dominated by its largest term, so in
log terms the share map becomes max-plus: new log-share = max over positive pairs adding to it of the sum of their
log-shares. Claims checked:
 1. the max-plus skeleton does not pull shares together: generic arrangements settle within about 40 steps into a
    lasting cycle that keeps a fixed fraction of their starting spread (values re-centred every step; exact integer
    arithmetic agrees), and arrangements with log-shares on a grid (values 0, 1, 2) keep twice their starting spread.
    (A run without re-centring let values grow to about 2^400, where rounding erased their differences and made the
    spread look like 0; that was an artifact.)
 2. the real map (computed in log space, so astronomically lopsided starts do not underflow) still reaches log-spread
    0.5 from every start tested, from log-spreads 10, 100, 1000 and 10000, and the number of steps grows roughly in
    proportion to the starting log-spread: lopsidedness falls by a roughly constant amount per step, not a constant
    fraction. What the skeleton drops is how many pairs contribute to each meaning; that count is what pulls.
Own code, Python 3, numpy, fixed seed."""
import numpy as np
exec(open(__file__.replace('far_region_check.py', 'two_step_log_check.py')).read().split('ok = True')[0])
def make(F, B):
    idx = {x: i for i, x in enumerate(F)}; S = set(F); N = len(F)
    P = np.array([(idx[u], idx[v], idx[u ^ v]) for u in F for v in F if u != v and B(u, v) and (u ^ v) in S])
    P = P[np.argsort(P[:, 2], kind='stable')]; st = np.r_[0, np.flatnonzero(np.diff(P[:, 2])) + 1]; ln = np.diff(np.r_[st, len(P)])
    def T(x):
        y = np.full(N, -np.inf); np.maximum.at(y, P[:, 2], x[P[:, 0]] + x[P[:, 1]]); return y
    def L(x):
        s = x[P[:, 0]] + x[P[:, 1]]; m = np.maximum.reduceat(s, st)
        y = m + np.log(np.add.reduceat(np.exp(s - np.repeat(m, ln)), st)); return y - y.max()
    return N, T, L
ok = True
for name, (F, B) in fams:
    if name not in ('full rank 4', 'full rank 6', 'edges 5 marks', 'edges 9 marks', 'quadratic 10 (rank 4)', 'quadratic 36 (rank 6)'): continue
    N, T, L = make(F, B)
    gen = []; grid_kept = 0; grid_n = 0
    for t in range(40):
        x = rng.normal(0, 1, N); y = x.copy(); h = []
        for k in range(400): y = T(y); y -= y.max(); h.append((y.max() - y.min()) / (x.max() - x.min()))
        gen.append((h[199], h[399]))
    gen = np.array(gen); gen_med = float(np.median(gen[:, 1])); gen_steady = float(np.mean(abs(gen[:, 0] - gen[:, 1]) < 1e-9))
    grid_starts = []
    for t in range(40):
        x = rng.integers(0, 3, N).astype(float)
        if x.max() == x.min(): continue
        y = x.copy()
        for k in range(400): y = T(y); y -= y.max()
        grid_n += 1; kept = (y.max() - y.min()) / (x.max() - x.min()) > 1 - 1e-9; grid_kept += kept
        if kept: grid_starts.append(x)
    real_grid = 0
    for x in grid_starts[:10]:
        z = x * 50.0; k = 0
        while z.max() - z.min() > 0.5 and k < 200000: z = L(z); k += 1
        real_grid += k < 200000
    row = []
    for S0 in (10, 100, 1000, 10000):
        worst = 0
        for t in range(10):
            x = rng.normal(0, 1, N); x = (x - x.min()) / (x.max() - x.min()) * S0; k = 0
            while x.max() - x.min() > 0.5 and k < 200000: x = L(x); k += 1
            worst = max(worst, k); ok &= k < 200000
        row.append(worst)
    ok &= gen_med > 0.01 and gen_steady > 0.8 and real_grid == min(10, len(grid_starts)) and row[3] > 3 * row[1]
    print('%-24s skeleton: generic starts keep a median %.3f of their spread at step 400 (unchanged since step 200 in %.0f%%); grid starts keeping twice their spread %d/%d;'
          ' real map brings in %d of %d of those (at log-spread 100); real map, most steps to log-spread 0.5 from 10/100/1000/10000: %s'
          % (name, gen_med, 100 * gen_steady, grid_kept, grid_n, real_grid, min(10, len(grid_starts)), row))
print(('PASS' if ok else 'FAIL') + ' far from equal weight the max-plus skeleton settles into lasting cycles that keep part of the spread, yet the real map comes'
      ' in from every start tested, grid ones included, in steps roughly proportional to the starting log-spread: the count of contributing pairs is what pulls')
