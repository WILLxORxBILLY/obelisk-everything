# Theorem H (zero set) and Proposition D' (positive quadratic form): checks.
# (Importing ureduce runs its own check first; that line opens the log.)
# State vectors are built from a covariance as the top eigenvector of sum_{a<b} G_ab (i g_a g_b),
# and GM2 is then computed by the ordinary four-replica contraction (fastgauss.gm2), which does
# not use the manuscript's Theorem 1. ratio_U uses Theorem 1 (restated).
import numpy as np
from scipy.linalg import schur, sqrtm
from scipy.optimize import minimize
from fastgauss import build, gm2
from detform import covariance
from ureduce import ratio_U
rng = np.random.default_rng(2027)
J = np.array([[0.0, 1.0], [-1.0, 0.0]])
def antis_contraction(n, s=None):
    A = rng.normal(size=(n, n)); A = A - A.T
    nrm = np.linalg.norm(A, 2)
    return A / nrm * (rng.uniform(0, 1) if s is None else s) if nrm > 0 else A
def purify(Gab):
    # pure covariance on AB + C (one C mode per AB mode) with AB block Gab
    N = Gab.shape[0]; T, Z = schur(Gab, output='real')
    top = np.zeros((N, N)); off = np.zeros((N, N)); bot = np.zeros((N, N))
    for k in range(N // 2):
        nu = T[2 * k, 2 * k + 1]; s = np.sqrt(max(0.0, 1 - nu * nu))
        top[2*k:2*k+2, 2*k:2*k+2] = nu * J; off[2*k:2*k+2, 2*k:2*k+2] = s * np.eye(2); bot[2*k:2*k+2, 2*k:2*k+2] = -nu * J
    G = np.block([[top, off], [-off, bot]])
    O = np.block([[Z, np.zeros((N, N))], [np.zeros((N, N)), np.eye(N)]])
    return O @ G @ O.T
def state(G, maj, M):
    H = np.zeros((2**M, 2**M), complex)
    def mat(a):
        perm, ph = maj[a]; Mx = np.zeros((2**M, 2**M), complex); Mx[perm, np.arange(2**M)] = ph; return Mx
    mats = [mat(a) for a in range(2 * M)]
    for a in range(2 * M):
        for b in range(a + 1, 2 * M):
            if G[a, b] != 0: H += G[a, b] * 1j * mats[a] @ mats[b]
    w, V = np.linalg.eigh(H); return V[:, -1]
def partial_isometry(rows, cols, r):
    Q1, _ = np.linalg.qr(rng.normal(size=(rows, rows))); Q2, _ = np.linalg.qr(rng.normal(size=(cols, cols)))
    S = np.zeros((rows, cols)); S[range(r), range(r)] = 1.0
    return Q1 @ S @ Q2.T
def stratum_X0(mA, mB, C):
    # Cayley parametrization with X = 0: Y = C, W = D Theta D, D = (I - C^T C)^(1/2)
    D = np.real(sqrtm(np.eye(2 * mB) - C.T @ C)); Th = antis_contraction(2 * mB)
    W = D @ Th @ D; W = (W - W.T) / 2
    return np.block([[np.zeros((2 * mA, 2 * mA)), C], [-C.T, W]])
# (a) zero cases and (b) positive cases, by state vectors
worst0 = 0; minpos = np.inf; nz = npos = 0
for (mA, mB) in ((1, 1), (1, 2), (2, 1)):
    mC = mA + mB; M = mA + mB + mC; maj, pairs, pp, apply = build(M)
    for t in range(12):
        r = rng.integers(0, 2 * min(mA, mB) + 1)
        Gab = stratum_X0(mA, mB, partial_isometry(2 * mA, 2 * mB, r))
        G = purify(Gab); assert np.allclose(G @ G, -np.eye(2 * M), atol=1e-9)
        psi = state(G, maj, M); assert np.allclose(covariance(psi, maj, M), G, atol=1e-8)
        worst0 = max(worst0, abs(gm2(psi, (mA, mB, mC)))); nz += 1
        C = rng.normal(size=(2 * mA, 2 * mB)); C = C / np.linalg.norm(C, 2) * rng.uniform(0.2, 0.95)
        Gab = stratum_X0(mA, mB, C); G = purify(Gab); psi = state(G, maj, M)
        minpos = min(minpos, gm2(psi, (mA, mB, mC))); npos += 1
print('Theorem H, party A maximally mixed, state vectors: %d zero-set cases (Y^T Y a projector, W Y^T Y = 0): max |GM2| = %.2e' % (nz, worst0))
print('Theorem H, party A maximally mixed, state vectors: %d cases with singular values of Y in (0, 1): min GM2 = %.4f (> 0)' % (npos, minpos))
# (c) Proposition B stratum zero case (W = 0, S a projector), state vectors
worstB = 0; nB = 0
for (mA, mB) in ((2, 1), (1, 2)):
    mC = mA + mB; M = 2 * (mA + mB); maj, pairs, pp, apply = build(M)
    for t in range(8):
        a, b = 2 * mA, 2 * mB; r = rng.integers(1, min(a, b) + 1)
        OA, _ = np.linalg.qr(rng.normal(size=(a, a))); OB, _ = np.linalg.qr(rng.normal(size=(b, b)))
        X = np.zeros((a, a)); X[r:, r:] = antis_contraction(a - r) if a - r >= 2 else 0.0
        Y = np.zeros((a, b)); Y[range(r), range(r)] = 1.0
        Gab = np.block([[OA @ X @ OA.T, OA @ Y @ OB.T], [-(OA @ Y @ OB.T).T, np.zeros((b, b))]])
        G = purify(Gab); psi = state(G, maj, M)
        worstB = max(worstB, abs(gm2(psi, (mA, mB, mC)))); nB += 1
print('Theorem H, Proposition B stratum, state vectors: %d zero-set cases (W = 0, S a projector): max |GM2| = %.2e' % (nB, worstB))
# (d) adversarial: on the stratum X = 0, GM2 stays away from 0 when Y^T Y is away from a projector or W Y^T Y != 0
def delta(Gab, mA):
    a = 2 * mA; Y = Gab[:a, a:]; W = Gab[a:, a:]; P = Y.T @ Y
    return np.linalg.norm(P - P @ P) + np.linalg.norm(W @ P)
def unpack(p, mA, mB):
    a, b = 2 * mA, 2 * mB
    C = p[:a * b].reshape(a, b); C = C / (1 + np.linalg.norm(C, 2))
    iu = np.triu_indices(b, 1); Th = np.zeros((b, b)); Th[iu] = p[a * b:]; Th = Th - Th.T
    Th = Th / (1 + np.linalg.norm(Th, 2))
    D = np.real(sqrtm(np.eye(b) - C.T @ C)); W = D @ Th @ D; W = (W - W.T) / 2
    return np.block([[np.zeros((a, a)), C], [-C.T, W]])
for d0 in (0.05, 0.1, 0.2):
    best = np.inf; nfeas = 0
    for (mA, mB) in ((1, 1), (2, 2), (3, 2), (2, 3)):
        a, b = 2 * mA, 2 * mB; k = a * b + b * (b - 1) // 2
        for r in range(20):
            obj = lambda p: -0.5 * np.log(ratio_U(unpack(p, mA, mB), mA, mB)[0])
            con = {'type': 'ineq', 'fun': lambda p: delta(unpack(p, mA, mB), mA) - d0}
            res = minimize(obj, rng.normal(scale=2, size=k), method='SLSQP', constraints=[con], options={'maxiter': 500, 'ftol': 1e-12})
            G = unpack(res.x, mA, mB)
            if delta(G, mA) >= d0 - 1e-7:
                nfeas += 1; best = min(best, -0.5 * np.log(ratio_U(G, mA, mB)[0]))
    print('Theorem H, adversarial (SLSQP, 80 restarts, parties up to 3 modes, %d ended feasible): least GM2 with distance-from-zero-set >= %.2f: %.4f (> 0)' % (nfeas, d0, best))
# (e) Proposition D': eigenvalues of the symmetrized quadratic form equal (1 - w x)/((1 + w^2)(1 + x^2))
worstE = 0; minev = np.inf
for t in range(200):
    a, b = 2 * rng.integers(1, 4), 2 * rng.integers(1, 4)
    X = antis_contraction(a); W = antis_contraction(b)
    L = np.linalg.inv(np.eye(a) - X); Rr = np.linalg.inv(np.eye(b) + W)
    K = np.kron(Rr.T, L); ev = np.sort(np.linalg.eigvalsh((K + K.T) / 2))
    xi = np.imag(np.linalg.eigvals(X)); om = np.imag(np.linalg.eigvals(W))
    pred = np.sort([(1 - w * x) / ((1 + w * w) * (1 + x * x)) for w in om for x in xi])
    worstE = max(worstE, np.abs(ev - pred).max()); minev = min(minev, ev.min())
print("Proposition D': symmetrized form vs the formula (1 - w x)/((1 + w^2)(1 + x^2)), 200 cases: max difference %.2e; smallest eigenvalue %.4f (>= 0)" % (worstE, minev))
# (f) every two-party-decomposable state has GM2 = 0, by state vectors (no Theorem 1):
# random pure blocks A-B (shares 1 and 3), A-C (3 and 1), B-C (1 and 3), so each party has 4 Majoranas,
# then random local orthogonal rotations inside each party; also the even-share layout (2, 2) for each block.
def pure_block(n):
    O, _ = np.linalg.qr(rng.normal(size=(n, n))); J0 = np.kron(np.eye(n // 2), J)
    return O @ J0 @ O.T
worstF = 0; nF = 0
M = 6; maj, pairs, pp, apply = build(M)
for layout in (((1, 3), (3, 1), (1, 3)), ((2, 2), (2, 2), (2, 2))):
    for t in range(10):
        (ab_a, ab_b), (ac_a, ac_c), (bc_b, bc_c) = layout
        G = np.zeros((12, 12))
        A_idx = list(range(0, 4)); B_idx = list(range(4, 8)); C_idx = list(range(8, 12))
        blocks = [(A_idx[:ab_a] + B_idx[:ab_b]), (A_idx[ab_a:] + C_idx[:ac_c]), (B_idx[ab_b:] + C_idx[ac_c:])]
        for idx in blocks:
            G[np.ix_(idx, idx)] = pure_block(len(idx))
        Oloc = np.zeros((12, 12))
        for part in (A_idx, B_idx, C_idx):
            Q, _ = np.linalg.qr(rng.normal(size=(4, 4))); Oloc[np.ix_(part, part)] = Q
        G = Oloc @ G @ Oloc.T; assert np.allclose(G @ G, -np.eye(12), atol=1e-9)
        psi = state(G, maj, M); assert np.allclose(covariance(psi, maj, M), G, atol=1e-8)
        worstF = max(worstF, abs(gm2(psi, (2, 2, 2)))); nF += 1
print('Two-party-decomposable states (odd and even shares, local rotations), state vectors, (2,2,2): %d cases, max |GM2| = %.2e' % (nF, worstF))
