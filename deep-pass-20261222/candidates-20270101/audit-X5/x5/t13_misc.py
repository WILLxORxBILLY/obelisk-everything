"""(a) invariances G(D Th D) = G(Th), G(-Th) = G(Th); (b) the 2x2 maximum drop G(P,0) - min_W G(P,W) and additivity."""
import numpy as np
from common import *
from opt import g2_of_x, g2_min
rng = np.random.default_rng(1913)
e1 = 0; e2 = 0
for _ in range(2000):
    n = 2 * int(rng.integers(1, 6)); p = rng.uniform(0, 1, n); Th = rand_antisym(n, rng, norm=rng.uniform(0, 1))
    D = np.diag(rng.choice([-1.0, 1.0], n))
    e1 = max(e1, abs(Gdiag(p, D @ Th @ D) - Gdiag(p, Th))); e2 = max(e2, abs(Gdiag(p, -Th) - Gdiag(p, Th)))
print(f'(a) |G(D Th D) - G(Th)| <= {e1:.1e} (diagonal signs D);  |G(-Th) - G(Th)| <= {e2:.1e}')
best = 0; arg = None
for p in np.linspace(0, 1, 801):
    for q in np.linspace(0, p, 401):
        v, x = g2_min(p, q); d = g2_of_x(p, q, 0.0) - v
        if d > best: best, arg = d, (p, q, x, (1 - p) * (1 - q))
print(f'(b) largest 2x2 drop G(P,0) - min_W G(P,W) = {best:.5f} at p = {arg[0]:.4f}, q = {arg[1]:.4f} (|theta| = 1)')
p, q = arg[0], arg[1]
for m in (1, 3, 5):
    pp = np.array([p, q] * m); Th = np.kron(np.eye(m), np.array([[0., 1.], [-1., 0.]]))
    print(f'    {m} copies (n = {2 * m}): drop = {Gdiag(pp, 0 * Th) - Gdiag(pp, Th):.5f}  (additive; unbounded as n grows)')
