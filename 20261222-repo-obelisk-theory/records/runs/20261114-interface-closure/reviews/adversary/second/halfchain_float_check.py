"""Second look, tracker #226: float evidence on the half-chain question of REMAINING item 2 for N = 7, 8, 9
(n = 8, 9, 10).  Finds positive rates in [0.2, 5] by least squares (as halfchain_search.py), then reports the
singular values of the normalised Krylov matrix of the half's total and the eigenvalues of W.  Not exact."""
import sys, os, numpy as np
from scipy.optimize import least_squares
sys.argv = sys.argv[:1] + ['3']
src = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'halfchain_search.py')).read().split('rng = np.random')[0]
for N in (7, 8, 9):
    g = {'__name__': 'x', '__file__': os.path.abspath(__file__)}
    exec(src.replace('N = int(sys.argv[1])', f'N = {N}'), g)
    rng = np.random.default_rng(0); best = None
    for s in range(400):
        x0 = rng.uniform(np.log(0.3), np.log(3), len(g['names']))
        res = least_squares(g['resid'], x0, bounds=(np.log(0.2), np.log(5)), xtol=1e-15, ftol=1e-15, gtol=1e-15)
        if best is None or res.cost < best.cost: best = res
        if best.cost < 1e-27: break
    r = np.exp(best.x); W = g['Wcol'](r); k = g['k']
    h = np.ones(N); rows = []
    for j in range(N): rows.append(h / np.linalg.norm(h)); h = h @ W
    sv = np.linalg.svd(np.array(rows), compute_uv=False)
    print(f'N={N} (n={N+1}), target order {k}: residual {best.cost:.1e}; rates min {r.min():.3f} max {r.max():.3f}; '
          f'singular values of the Krylov matrix: ' + ' '.join(f'{x:.1e}' for x in sv))
    print('   rates:', {f'{t}{m}': round(v, 6) for (t, m), v in zip(g['names'], r)})
