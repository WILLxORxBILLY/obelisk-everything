# Fast pure fermionic Gaussian states on M modes: Givens rotations exp(theta/2 g_a g_b) applied to a state vector.
# Independent of the manuscript's covariance-determinant formula: GM2 is computed by the ordinary four-replica
# tensor contraction (realignment form) of the Jordan-Wigner state vector, parties = contiguous mode blocks.
import numpy as np
def build(M):
    n = 2**M
    xs = np.arange(n)
    bits = ((xs[:, None] >> (M - 1 - np.arange(M))[None, :]) & 1)  # bits[x, j] = occupation of mode j (mode 0 most significant)
    maj = []
    for j in range(M):
        flip = 1 << (M - 1 - j)
        sgn = (-1.0) ** bits[:, :j].sum(axis=1)
        maj.append((xs ^ flip, sgn.astype(complex)))                      # X_j with JW string
        maj.append((xs ^ flip, sgn * 1j * (-1.0) ** bits[:, j]))           # Y_j with JW string
    def apply(a, v):
        perm, ph = maj[a]; out = np.empty_like(v); out[perm] = ph * v; return out
    pairs = [(a, b) for a in range(2 * M) for b in range(a + 1, 2 * M)]
    # precompute g_a g_b as (perm, phase): (g_a g_b v)[perm[x]] = phase[x] v[x]
    pp = []
    for a, b in pairs:
        pb, hb = maj[b]; pa, ha = maj[a]
        perm = pa[pb]; ph = ha[pb] * hb
        pp.append((perm, ph))
    return maj, pairs, pp, apply
def rotate(v, theta, pp):
    for (perm, ph), t in zip(pp, theta):
        if t == 0.0: continue
        w = np.empty_like(v); w[perm] = ph * v
        v = np.cos(t / 2) * v + np.sin(t / 2) * w
    return v
def gm2(psi, part):
    nA, nB, nC = part
    T = psi.reshape(2**nA, 2**nB, 2**nC)
    rAB = np.einsum('abc,xyc->abxy', T, T.conj())
    R = rAB.transpose(0, 2, 1, 3).reshape(4**nA, 4**nB)
    Mm = R @ R.conj().T; Z = np.real(np.vdot(Mm, Mm))
    rA = np.einsum('abc,xbc->ax', T, T.conj()); rB = np.einsum('abc,ayc->by', T, T.conj()); rC = np.einsum('abc,abz->cz', T, T.conj())
    E = [np.real(np.vdot(r, r)) for r in (rA, rB, rC)]
    return -0.5 * np.log(Z / (E[0] * E[1] * E[2]))
