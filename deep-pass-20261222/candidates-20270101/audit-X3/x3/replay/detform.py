import numpy as np
from fastgauss import build, rotate, gm2
def covariance(psi, maj, M):
    # Gamma_ab = i <g_a g_b> for a != b (real antisymmetric); pure Gaussian states have Gamma^2 = -I
    def app(a, v):
        perm, ph = maj[a]; out = np.empty_like(v); out[perm] = ph * v; return out
    G = np.zeros((2 * M, 2 * M))
    for a in range(2 * M):
        ga = app(a, psi)
        for b in range(2 * M):
            if a == b: continue
            G[a, b] = np.real(1j * np.vdot(psi, app(a, app(b, psi))))
    return G
def ratio_det(Gab, mA, mB):
    # manuscript Theorem 1 determinant, divided by purities: ratio = Z / (E_A E_B E_C)
    N = 2 * (mA + mB); PA = np.diag([1.0] * (2 * mA) + [0.0] * (2 * mB)); PB = np.eye(N) - PA
    Q = np.block([[np.eye(N) - PA @ Gab, -PB @ Gab], [-PB @ Gab, np.eye(N) + PA @ Gab]])
    GAA = Gab[:2 * mA, :2 * mA]; GBB = Gab[2 * mA:, 2 * mA:]
    den = np.sqrt(np.linalg.det(np.eye(2 * mA) - GAA @ GAA) * np.linalg.det(np.eye(2 * mB) - GBB @ GBB) * np.linalg.det(np.eye(N) - Gab @ Gab))
    return np.linalg.det(Q) / den
if __name__ == '__main__':
    rng = np.random.default_rng(3)
    for M, part in ((3, (1, 1, 1)), (4, (2, 1, 1)), (5, (2, 2, 1)), (6, (2, 2, 2)), (6, (1, 3, 2)), (6, (3, 1, 2))):
        maj, pairs, pp, apply = build(M); worst = 0
        for t in range(25):
            v = np.zeros(2**M, complex); v[0 if t % 2 == 0 else 2**(M - 1)] = 1
            psi = rotate(v, rng.uniform(-np.pi, np.pi, len(pairs)), pp)
            G = covariance(psi, maj, M)
            assert np.allclose(G @ G, -np.eye(2 * M), atol=1e-9)
            mA, mB, mC = part
            Gab = G[:2 * (mA + mB), :2 * (mA + mB)]
            r = ratio_det(Gab, mA, mB)
            worst = max(worst, abs(-0.5 * np.log(r) - gm2(psi, part)))
        print('M=%d part=%s  max |GM2(det formula) - GM2(state-vector contraction)| over 25 states = %.2e' % (M, part, worst), flush=True)
