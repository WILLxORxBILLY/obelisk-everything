# Converse of Theorem H: every two-party-decomposable pure Gaussian state has GM2 = 0.
# Own construction: random block structures with odd shares, random local O(2m) (reflections included),
# GM2 by explicit four-replica contraction of the state vector (no Theorem 1). Also the defect T.
import numpy as np, itertools
from x2lib import *
rng = np.random.default_rng(2718)
def random_decomposable(m, rng):
    # split each party's 2m_X Majoranas among blocks AB, AC, BC and local (X only); block sizes even in total
    n = [2 * k for k in m]
    for attempt in range(1000):
        # choose shares: AB=(x1,y1), AC=(x2,z1), BC=(y2,z2), local=(xl,yl,zl) with x1+x2+xl=nA etc.
        x1 = rng.integers(0, n[0] + 1); x2 = rng.integers(0, n[0] - x1 + 1); xl = n[0] - x1 - x2
        y1 = rng.integers(0, n[1] + 1); y2 = rng.integers(0, n[1] - y1 + 1); yl = n[1] - y1 - y2
        z1 = rng.integers(0, n[2] + 1); z2 = rng.integers(0, n[2] - z1 + 1); zl = n[2] - z1 - z2
        sizes = [x1 + y1, x2 + z1, y2 + z2, xl, yl, zl]
        if all(s % 2 == 0 for s in sizes): break
    else:
        raise RuntimeError
    A = list(range(0, n[0])); B = list(range(n[0], n[0] + n[1])); C = list(range(n[0] + n[1], sum(n)))
    blocks_idx = [A[:x1] + B[:y1], A[x1:x1 + x2] + C[:z1], B[y1:y1 + y2] + C[z1:z1 + z2], A[x1 + x2:], B[y1 + y2:], C[z1 + z2:]]
    G = np.zeros((sum(n), sum(n)))
    for idx in blocks_idx:
        if len(idx): G[np.ix_(idx, idx)] = pure_block(len(idx), rng)
    Oloc = np.zeros_like(G)
    for part in (A, B, C): Oloc[np.ix_(part, part)] = randO(len(part), rng, allow_reflection=True)
    return Oloc @ G @ Oloc.T, (x1, y1, x2, z1, y2, z2)
worst = 0; worstT = 0; cnt = 0; odd = 0
for m in [(1, 1, 1), (1, 2, 1), (2, 1, 2), (2, 2, 1), (1, 2, 3), (3, 2, 1), (2, 3, 1), (2, 2, 2), (3, 1, 3)]:
    M = sum(m)
    for t in range(10):
        G, shares = random_decomposable(m, rng)
        assert np.allclose(G @ G, -np.eye(2 * M), atol=1e-9)
        psi = state_from_gamma(G, M, rng)
        g = gm2_vec(psi, m); worst = max(worst, abs(g)); worstT = max(worstT, defect_T(G, m)); cnt += 1
        if any(s % 2 for s in shares): odd += 1
print('random two-party-decomposable states: %d (with odd shares: %d), partitions up to 7 modes; max |GM2| (state vector) = %.2e; max defect T = %.1e' % (cnt, odd, worst, worstT))
