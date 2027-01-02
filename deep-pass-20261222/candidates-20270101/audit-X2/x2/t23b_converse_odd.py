# Converse with forced odd shares (Majorana pairs split across parties, (1,3), (3,3), (3,1) shares), state vectors
import numpy as np
from x2lib import *
rng = np.random.default_rng(99)
layouts = {  # (partition, list of blocks as (shareA, shareB, shareC)), each party's shares sum to 2*m_X
    'triangle (1,1,1)':            ((1, 1, 1), [(1, 1, 0), (0, 1, 1), (1, 0, 1)]),
    'two triangles (2,2,2)':       ((2, 2, 2), [(1, 1, 0), (0, 1, 1), (1, 0, 1), (1, 1, 0), (0, 1, 1), (1, 0, 1)]),
    'AB(1,3) AC(3,1) BC(1,3)':     ((2, 2, 2), [(1, 3, 0), (3, 0, 1), (0, 1, 3)]),
    'AB(3,3) AC(1,1) BC(1,1)':     ((2, 2, 1), [(3, 3, 0), (1, 0, 1), (0, 1, 1)]),
    'AB(3,1) BC(3,3) AC(1,1)':     ((2, 2, 2), [(3, 1, 0), (0, 3, 3), (1, 0, 1)]),
    'AB(1,1) BC(3,1) AC(3,5)':     ((2, 2, 3), [(1, 1, 0), (0, 3, 1), (3, 0, 5)]),
    'triangle + AB(2,2) + Clocal': ((2, 2, 2), [(1, 1, 0), (0, 1, 1), (1, 0, 1), (2, 2, 0), (0, 0, 2)]),
}
worst = 0; cnt = 0
for name, (m, bl) in layouts.items():
    M = sum(m); n = [2 * k for k in m]
    assert all(sum(b[i] for b in bl) == n[i] for i in range(3)), name
    wl = 0
    for t in range(6):
        starts = [0, n[0], n[0] + n[1]]; ptr = [0, 0, 0]; G = np.zeros((2 * M, 2 * M))
        for bsh in bl:
            idx = []
            for i in range(3):
                idx += list(range(starts[i] + ptr[i], starts[i] + ptr[i] + bsh[i])); ptr[i] += bsh[i]
            G[np.ix_(idx, idx)] = pure_block(len(idx), rng)
        Oloc = np.zeros_like(G)
        for i in range(3):
            p = list(range(starts[i], starts[i] + n[i])); Oloc[np.ix_(p, p)] = randO(n[i], rng)
        G = Oloc @ G @ Oloc.T
        g = gm2_vec(state_from_gamma(G, M, rng), m); wl = max(wl, abs(g)); cnt += 1
    worst = max(worst, wl)
    print('%-30s partition %s: 6 random instances, max |GM2| = %.2e' % (name, m, wl), flush=True)
print('total %d, max |GM2| = %.2e' % (cnt, worst))
