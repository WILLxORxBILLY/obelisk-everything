# How GM2 scales away from the Theorem H(a) zero set, for the doc's distance delta = ||P-P^2||_F + ||WP||_F
import numpy as np
from x2lib import *
rng = np.random.default_rng(7)
rows = []
for eps in (1e-1, 3e-2, 1e-2, 3e-3, 1e-3):
    # one A mode, one B mode... use (mA, mB) = (1, 1): Y = diag(s, s') with s^2 = 1 - eps on one channel
    for kind in ('W off range(P)', 'W couples range(P) at the allowed limit'):
        a = b = 2
        s = np.sqrt(1 - eps); Y = np.diag([s, 0.0])       # P = diag(1-eps, 0)
        if kind.startswith('W off'):
            W = np.zeros((2, 2))
        else:
            w = np.sqrt(eps) * 0.999                     # Y^T Y + W^T W <= I allows |w| <= sqrt(eps)
            W = np.array([[0, w], [-w, 0]])
        G = np.block([[np.zeros((a, a)), Y], [-Y.T, W]])
        assert np.linalg.norm(G, 2) <= 1 + 1e-12
        P = Y.T @ Y; delta = np.linalg.norm(P - P @ P) + np.linalg.norm(W @ P)
        g = gm2_formula(G, 1, 1)
        g_sv = gm2_vec(state_from_gamma(purify(G), 4, rng), (1, 1, 2))
        rows.append((kind, eps, delta, g, g_sv))
for kind, eps, delta, g, gsv in rows:
    print('%-42s eps=%.0e  delta=%.3e  GM2=%.3e (state vector %.3e)  GM2/delta=%.3f  GM2/delta^2=%.3f' % (kind, eps, delta, g, gsv, g / delta, g / delta**2))
