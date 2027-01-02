# Local test of Conjecture E* at decomposable points: is the Hessian kernel of GM2 (in so(2M) coordinates)
# exactly the span of (stabilizer + local rotations + rotations inside blocks)?  If larger, there are extra
# second-order-flat directions (possible zeros off the decomposable set).
import numpy as np
from scipy.linalg import expm
from x2lib import *
rng = np.random.default_rng(5)
def build_decomp(m, bl, rng):
    M = sum(m); n = [2 * k for k in m]; starts = [0, n[0], n[0] + n[1]]; ptr = [0, 0, 0]
    G = np.zeros((2 * M, 2 * M)); blist = []
    for bsh in bl:
        idx = []
        for i in range(3):
            idx += list(range(starts[i] + ptr[i], starts[i] + ptr[i] + bsh[i])); ptr[i] += bsh[i]
        G[np.ix_(idx, idx)] = pure_block(len(idx), rng); blist.append(idx)
    Oloc = np.zeros_like(G); parts = []
    for i in range(3):
        p = list(range(starts[i], starts[i] + n[i])); Oloc[np.ix_(p, p)] = randO(n[i], rng, allow_reflection=False); parts.append(p)
    return Oloc @ G @ Oloc.T, Oloc, blist, parts
def so_basis(N):
    B = []
    for i in range(N):
        for j in range(i + 1, N):
            H = np.zeros((N, N)); H[i, j] = 1; H[j, i] = -1; B.append(H)
    return B
for name, m, bl in [('generic (2,2) blocks AB,AC,BC', (2, 2, 2), [(2, 2, 0), (2, 0, 2), (0, 2, 2)]),
                    ('two triangles', (2, 2, 2), [(1, 1, 0), (0, 1, 1), (1, 0, 1), (1, 1, 0), (0, 1, 1), (1, 0, 1)]),
                    ('triangle + AB(2,2) + C local', (2, 2, 2), [(1, 1, 0), (0, 1, 1), (1, 0, 1), (2, 2, 0), (0, 0, 2)]),
                    ('AB(2,2) + BC(2,2) + A,C local', (2, 2, 2), [(2, 2, 0), (0, 2, 2), (2, 0, 0), (0, 0, 2)]),
                    ('generic blocks (2,2,1)', (2, 2, 1), [(2, 2, 0), (2, 0, 2), (0, 2, 0)])]:
    M = sum(m); N = 2 * M
    G0, Oloc, blist, parts = build_decomp(m, bl, rng)
    basis = so_basis(N); d = len(basis)
    f = lambda h: gm2_formula(expm(sum(hi * Bi for hi, Bi in zip(h, basis))) @ G0 @ expm(sum(hi * Bi for hi, Bi in zip(h, basis))).T, m[0], m[1])
    eps = 1e-3; f0 = f(np.zeros(d)); E = np.eye(d) * eps
    fp = np.array([f(E[i]) for i in range(d)]); fm = np.array([f(-E[i]) for i in range(d)])
    H = np.zeros((d, d))
    for i in range(d):
        H[i, i] = (fp[i] - 2 * f0 + fm[i]) / eps**2
        for j in range(i + 1, d):
            H[i, j] = H[j, i] = (f(E[i] + E[j]) - f(E[i] - E[j]) - f(-E[i] + E[j]) + f(-E[i] - E[j])) / (4 * eps**2)
    w = np.linalg.eigvalsh(H)
    # trivial directions: stabilizer {X: [X, G0] = 0}, local so(part), and so(block) conjugated by Oloc
    triv = []
    for Bi in basis:
        if np.linalg.norm(Bi @ G0 - G0 @ Bi) < 1e-12: pass
    # stabilizer: null space of X -> [X, G0] on so(N)
    L = np.array([(Bi @ G0 - G0 @ Bi).ravel() for Bi in basis]).T
    u, s, vt = np.linalg.svd(L); stab = vt[np.sum(s > 1e-9):]
    loc = []
    for p in parts:
        for a in range(len(p)):
            for b in range(a + 1, len(p)):
                X = np.zeros((N, N)); X[p[a], p[b]] = 1; X[p[b], p[a]] = -1; loc.append(X)
    blk = []
    party_of = {}
    for pi, p in enumerate(parts):
        for q in p: party_of[q] = pi
    unions = [idx for idx in blist]
    for i1 in range(len(blist)):
        for i2 in range(i1 + 1, len(blist)):
            U = blist[i1] + blist[i2]
            if len(set(party_of[q] for q in U)) <= 2: unions.append(U)
    for idx in unions:
        for a in range(len(idx)):
            for b in range(a + 1, len(idx)):
                X = np.zeros((N, N)); X[idx[a], idx[b]] = 1; X[idx[b], idx[a]] = -1; blk.append(Oloc @ X @ Oloc.T)
    coords = lambda X: np.array([X[i, j] for i in range(N) for j in range(i + 1, N)])
    T = np.vstack([stab] + [coords(X)[None, :] for X in loc + blk])
    rank_triv = np.linalg.matrix_rank(T, tol=1e-8)
    tol = 1e-5 * max(w.max(), 1e-12)
    nker = int(np.sum(np.abs(w) < tol))
    print('%-32s dim so(2M)=%d  Hessian kernel=%d  trivial span (stab+local+all two-party block unions)=%d  -> extra flat directions: %d ; min eig %.2e, smallest nonzero %.3e' %
          (name, d, nker, rank_triv, nker - rank_triv, w.min(), np.min(np.abs(w[np.abs(w) >= tol])) if np.any(np.abs(w) >= tol) else 0), flush=True)
