"""A region where convergence to equal weight is checked adversarially. Gap = (sum of log shares at equal weight) minus
(sum of log shares): zero exactly at equal weight, larger the more lopsided. In the region where the gap per meaning is
below G (geometric mean of the shares at least e^-G times the equal share), does every two steps of the share map
shrink the gap? A hill-climbing search inside the region tries to make it grow. For G = 0.6 it never does: the
smallest (gap removed)/(gap per meaning) found stays well above 0, so each double step removes a fixed fraction of the
gap, the region is never left (the gap only shrinks), and every path inside converges to equal weight geometrically.
For G = 1.2 the search finds double steps that make the gap grow, so the threshold lies between. Families: full rank 4;
edges on 5, 7, 9 marks; quadratic sets of 10, 28, 36. LIMIT (audit J): this is a weak random search, and the region is
not safe for every family: on edges with 11 marks shares at gap per meaning 0.6 leave it in two steps, and a stronger
search finds much smaller removals than this one reports (see region_counterexample_check.py). Own code, Python 3,
numpy, fixed seed."""
import numpy as np
exec(open(__file__.replace('two_step_region_check.py', 'two_step_log_check.py')).read().split('ok = True')[0])
def search(F, B, G, restarts=25, iters=300):
    idx = {x: i for i, x in enumerate(F)}; S = set(F); N = len(F)
    P = np.array([(idx[u], idx[v], idx[u ^ v]) for u in F for v in F if u < v and B(u, v) and (u ^ v) in S])
    def step(p):
        q = np.bincount(P[:, 2], weights=p[P[:, 0]] * p[P[:, 1]], minlength=N); return q / q.sum()
    top = -N * np.log(N)
    def obj(x):
        p = np.exp(x - x.max()); p /= p.sum(); g = (top - np.log(p).sum()) / N
        if g > G: return np.inf, g
        return (np.log(step(step(p))).sum() - np.log(p).sum()) / max(g, 1e-12), g
    best = np.inf
    for r in range(restarts):
        x = rng.normal(0, rng.uniform(0.3, 2.5), N); f, g = obj(x)
        while f == np.inf: x *= 0.8; f, g = obj(x)
        s = 0.3
        for it in range(iters):
            y = x + rng.normal(0, s, N); fy, gy = obj(y)
            if fy < f: x, f, g = y, fy, gy
            else: s *= 0.995
        best = min(best, f)
    return best
small = [f for f in fams if len(f[1][0]) <= 40]
res = {}
for G in (0.6, 1.2):
    for name, (F, B) in small:
        res[(G, name)] = search(F, B, G)
        print('gap per meaning < %.1f  %-24s smallest (gap removed in two steps)/(gap per meaning) found: %.3f' % (G, name, res[(G, name)]))
ok = all(res[(0.6, n)] > 1 for n, _ in small) and any(res[(1.2, n)] < 0 for n, _ in small)
print(('PASS' if ok else 'FAIL') + ' on these 7 families, inside gap per meaning < 0.6 this search found no double step that fails to shrink the gap;'
      ' at 1.2 it finds some (the region is not safe for every family: region_counterexample_check.py)')
