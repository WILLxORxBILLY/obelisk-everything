"""Where the 2 x 2 minimum over the admissible set sits (theta = 0 or |theta| = 1); interior spectra with Theta* = 0."""
import numpy as np
from opt import g2_min, g2_of_x, paired_min
from common import *
print('2x2 minimizer over the admissible set (x = w^2 in [0,(1-p)(1-q)]): "1" = |theta| = 1, "0" = theta = 0')
ps = [0.05, 0.2, 0.4, 0.5, 0.6, 0.8, 0.95]
print('p\\q ' + ' '.join(f'{q:5.2f}' for q in ps))
for p in ps:
    print(f'{p:4.2f} ' + ' '.join('  1  ' if g2_min(p, q)[1] > 0 else '  0  ' for q in ps))
for p in ([0.9, 0.85, 0.8, 0.75], [0.7, 0.65, 0.6, 0.55], [0.95, 0.95, 0.95, 0.95], [0.99, 0.98, 0.97, 0.96], [0.98, 0.02, 0.97, 0.03]):
    p = np.array(p); v, m, Th = paired_min(p); t = np.sum(p - p * p) / 4
    print(f'p = {p}: paired minimum / target = {v / t:.5f}, best matching {m}, ||Theta*|| = {np.linalg.norm(Th, 2):.3f}')
bad = 0; tot = 0; thr = None
for p in np.linspace(0.7, 0.999, 300):
    for q in np.linspace(0.7, 0.999, 300):
        v, x = g2_min(p, q); tot += 1
        if x > 0: bad += 1; thr = max(thr or 0, min(p, q))
print('grid p,q in [0.7,0.999]: cases with |theta|=1 optimal:', bad, 'of', tot, '; largest min(p,q) among them:', thr)
