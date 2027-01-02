# Theorem H (a), (b): state-vector tests (explicit four-replica contraction, no Theorem 1), own constructions.
import numpy as np
from x2lib import *
rng = np.random.default_rng(31415)
def partial_isometry(a, b, r):
    U = randO(a, rng); V = randO(b, rng); S = np.zeros((a, b)); S[range(r), range(r)] = 1.0
    return U @ S @ V.T
res = {'a_zero': [], 'a_pos': [], 'a_near': [], 'b_zero': [], 'b_pos': [], 'redundant': 0.0}
for (mA, mB) in [(1, 1), (1, 2), (2, 1), (2, 2), (1, 3), (3, 1)]:
    a, b = 2 * mA, 2 * mB; M = 2 * (mA + mB); m = (mA, mB, mA + mB)
    if M > 8: continue
    for t in range(6):
        # (a) zero set: Y partial isometry (any rank, odd allowed), W arbitrary contraction supported on ker P
        r = int(rng.integers(0, min(a, b) + 1)); Y = partial_isometry(a, b, r); P = Y.T @ Y
        Th = rng.normal(size=(b, b)); Th = Th - Th.T; Th = Th / max(np.linalg.norm(Th, 2), 1e-12) * rng.uniform(0, 1)
        Q = np.eye(b) - P; W = Q @ Th @ Q
        G = np.block([[np.zeros((a, a)), Y], [-Y.T, W]]); assert np.linalg.norm(G, 2) <= 1 + 1e-12
        res['a_zero'].append(gm2_vec(state_from_gamma(purify(G), M, rng), m))
        # redundancy: for any contraction with P a projector, W P = 0 is forced (Y^T Y + W^T W <= I)
        # (a) positive: generic Y (singular values in (0,1)), generic W, rescaled into the ball
        Y2 = rng.normal(size=(a, b)); W2 = rng.normal(size=(b, b)); W2 = W2 - W2.T
        G2 = np.block([[np.zeros((a, a)), Y2], [-Y2.T, W2]]); G2 = G2 / np.linalg.norm(G2, 2) * rng.uniform(0.3, 0.999)
        res['a_pos'].append(gm2_vec(state_from_gamma(purify(G2), M, rng), m))
        # (a) near the zero set: P with one eigenvalue 1 - eps
        if r >= 1:
            eps = 10 ** rng.uniform(-4, -2); Yn = Y.copy(); U_, s_, Vt_ = np.linalg.svd(Yn); s_[0] = np.sqrt(1 - eps)
            Yn = U_[:, :len(s_)] @ np.diag(s_) @ Vt_[:len(s_), :]
            Gn = np.block([[np.zeros((a, a)), Yn], [-Yn.T, W]])
            if np.linalg.norm(Gn, 2) <= 1:
                res['a_near'].append((eps, gm2_vec(state_from_gamma(purify(Gn), M, rng), m)))
        # (b) Prop B stratum zero set: W = 0, S projector: Y maps range(S) isometrically into ker X, Y = 0 on ker S
        r2 = int(rng.integers(0, min(a, b) + 1)); OA = randO(a, rng); OB = randO(b, rng)
        X = np.zeros((a, a))
        if a - r2 >= 2:
            Xs = rng.normal(size=(a - r2, a - r2)); Xs = Xs - Xs.T; X[r2:, r2:] = Xs / np.linalg.norm(Xs, 2) * rng.uniform(0, 1)
        Yb = np.zeros((a, b)); Yb[range(r2), range(r2)] = 1.0
        Gb = np.block([[OA @ X @ OA.T, OA @ Yb @ OB.T], [-(OA @ Yb @ OB.T).T, np.zeros((b, b))]])
        res['b_zero'].append(gm2_vec(state_from_gamma(purify(Gb), M, rng), m))
# redundancy check over random contractions with a projector P: max |W P| must be 0
mx = 0
for t in range(2000):
    a, b = 2 * rng.integers(1, 4), 2 * rng.integers(1, 4); r = int(rng.integers(1, min(a, b) + 1))
    Y = partial_isometry(a, b, r); X = rng.normal(size=(a, a)); X = X - X.T; W = rng.normal(size=(b, b)); W = W - W.T
    X *= rng.uniform(0, 2) / max(np.linalg.norm(X, 2), 1e-12); W *= rng.uniform(0, 2) / max(np.linalg.norm(W, 2), 1e-12)
    G = np.block([[X, Y], [-Y.T, W]])
    if np.linalg.norm(G, 2) <= 1 + 1e-12: mx = max(mx, np.linalg.norm(W @ Y.T @ Y))
print('(a) zero set (P projector, W on ker P): %d states, max |GM2| = %.2e' % (len(res['a_zero']), max(abs(v) for v in res['a_zero'])))
print('(a) generic X=0 states: %d states, min GM2 = %.4f' % (len(res['a_pos']), min(res['a_pos'])))
print('(a) near zero set, P eigenvalue 1-eps: %d states, min GM2/eps = %.3e, max GM2/eps = %.3e' % (len(res['a_near']), min(g / e for e, g in res['a_near']), max(g / e for e, g in res['a_near'])))
print('(b) zero set (W = 0, S projector): %d states, max |GM2| = %.2e' % (len(res['b_zero']), max(abs(v) for v in res['b_zero'])))
print('redundancy: over random contractions whose Y^T Y is a projector, max ||W Y^T Y|| = %.1e (WP = 0 is forced)' % mx)
