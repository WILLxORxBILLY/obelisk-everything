"""Third probe (n = 4, laws the same all along the surface, straight across allowed): force one exit rate of
each half to be >= 1 (necessary for irreducibility) and minimise the closure residual of
span{chi_O, chi_I, chi_S, chi_O Q}.  A probe in floating point, not a proof.  tracker #226 adversary."""
import numpy as np
from scipy.optimize import least_squares
exec(open('probe_open_straight2.py').read().split('rng = np.random.default_rng(3)')[0])
rng = np.random.default_rng(7)
exO = [(1, 0), (1, -1), (2, 0)]; exI = [(-1, 0), (-1, 1), (-2, 0)]
overall = 1e9
for a in exO:
    for b in exI:
        lo = np.zeros(len(P)); lo[P.index(a)] = 1; lo[P.index(b)] = 1
        best = None
        for s in range(120):
            r0 = np.maximum(rng.uniform(0.2, 5, len(P)), lo + 0.01)
            res = least_squares(resid, r0, bounds=(lo, 10))
            if best is None or res.cost < best.cost: best = res
        overall = min(overall, best.cost)
        print(f'exits {a} and {b} forced >= 1: best residual {best.cost:.3e}')
print('smallest over all nine:', f'{overall:.3e}')
