# Independent state-vector test of Theorem G: GM2 >= 0 when any one party's marginal is maximally mixed
import numpy as np
from scipy.linalg import expm
from fermi import gaussian_ground, covariance, Z_explicit, purities, ratio_thmA
rng = np.random.default_rng(909)
def state_from_gamma(G, M):
    # ground state of H = (i/4) sum h_ab g_a g_b with h = +/- G has covariance +/- G; pick the matching sign
    for s in (1, -1):
        psi = gaussian_ground(M, rng, parity=None, h=s*G)
        if np.allclose(covariance(psi, M), G, atol=1e-8): return psi
    raise RuntimeError('no match')
res = {0: [], 1: [], 2: []}; worst_formula = 0
for trial in range(90):
    parts = [(1,1,1),(2,1,1),(1,2,1),(1,1,2),(2,2,1),(2,1,2),(1,2,2),(2,2,2),(3,2,1),(1,2,3)][trial % 10]
    X = trial % 3                                  # maximally mixed party
    m = list(parts); M = sum(m)
    if m[X] > M - m[X]: continue
    blocks = []; s = 0
    for k in range(3): blocks.append(list(range(2*s, 2*(s+m[k])))); s += m[k]
    others = [j for k in range(3) if k != X for j in blocks[k]]
    perm = rng.permutation(others)
    G0 = np.zeros((2*M, 2*M))
    xs = blocks[X]
    for i, a in enumerate(xs): b = perm[i]; G0[a, b] = 1; G0[b, a] = -1          # X Majoranas paired into Y u Z
    rest = list(perm[len(xs):])
    for i in range(0, len(rest), 2): a, b = rest[i], rest[i+1]; G0[a, b] = 1; G0[b, a] = -1
    Hg = np.zeros((2*M, 2*M)); idx = np.array(others)
    R = rng.normal(size=(len(others), len(others))); R = R - R.T
    Hg[np.ix_(idx, idx)] = R * rng.uniform(0.3, 2.0)
    O = expm(Hg); G = O @ G0 @ O.T
    assert np.abs(G[np.ix_(xs, xs)]).max() < 1e-12
    psi = state_from_gamma(G, M)
    dA, dB, dC = 2**m[0], 2**m[1], 2**m[2]
    Zx = np.real(Z_explicit(psi, dA, dB, dC)); E = purities(psi, dA, dB, dC)
    gm = -0.5*np.log(Zx/(E[0]*E[1]*E[2]))
    N = 2*(m[0]+m[1]); gmf = -0.5*np.log(ratio_thmA(G[:N,:N], m[0], m[1]))
    worst_formula = max(worst_formula, abs(gm - gmf))
    res[X].append(gm)
    if gm > 0.2169: print("  GM2 %.4f at partition %s with party %s maximally mixed" % (gm, parts, "ABC"[X]))
for X in range(3):
    v = np.array(res[X]); print('maximally mixed party %s: %d states, min GM2 (explicit contraction) = %.3e, max = %.3f' % ('ABC'[X], len(v), v.min(), v.max()))
print('max |explicit - Theorem A formula| = %.2e' % worst_formula)
