# Numerical check of each step of the written proof of Lemma F, and of the S3 party symmetry of GM2
import numpy as np
from scipy.linalg import expm, sqrtm
from detform import ratio_det
rng = np.random.default_rng(77)
def rand_case(n):
    A = rng.normal(size=(n, n)) * rng.uniform(0.1, 3); A = A - A.T
    Q, _ = np.linalg.qr(rng.normal(size=(n, n)))
    p = rng.uniform(0, 1, n); p[rng.random(n) < 0.3] = 0.0; p[rng.random(n) < 0.2] = 1.0
    return A, Q @ np.diag(p) @ Q.T, Q, p
worst = {k: 0.0 for k in ('step1', 'step3', 'contraction', 'NNt<=symN', 'normN', 'lemma')}
for trial in range(400):
    n = rng.integers(2, 9); A, P, Q, p = rand_case(n); I = np.eye(n); M = P + A; B = I + A
    # step 1: det(I+MM^T) = det(I+A) det(B^T + P B^-1 P)
    l = np.linalg.det(I + M @ M.T); r = np.linalg.det(B) * np.linalg.det(B.T + P @ np.linalg.solve(B, P))
    worst['step1'] = max(worst['step1'], abs(l - r) / abs(l))
    # step 3: restrict to the range of P
    keep = p > 1e-12
    if keep.sum() == 0: continue
    V = Q[:, keep]; D = np.diag(p[keep]); G = V.T @ np.linalg.solve(B, V); k = D.shape[0]; Ik = np.eye(k)
    l3 = np.linalg.det(B.T + P @ np.linalg.solve(B, P)); r3 = np.linalg.det(B) * np.linalg.det(Ik + D @ G @ D @ G.T)
    l3b = np.linalg.det(B + P); r3b = np.linalg.det(B) * np.linalg.det(Ik + D @ G)
    worst['step3'] = max(worst['step3'], abs(l3 - r3) / abs(l3), abs(l3b - r3b) / abs(l3b))
    # step 5: 2G - I is a contraction
    worst['contraction'] = max(worst['contraction'], np.linalg.norm(2 * G - Ik, 2) - 1)
    # step 6: N = D^1/2 G D^1/2 has N N^T <= sym(N) and ||N|| <= 1
    Dh = np.sqrt(D); N = Dh @ G @ Dh
    worst['NNt<=symN'] = max(worst['NNt<=symN'], np.linalg.eigvalsh(N @ N.T - (N + N.T) / 2).max())
    worst['normN'] = max(worst['normN'], np.linalg.norm(N, 2) - 1)
    # the lemma itself
    worst['lemma'] = max(worst['lemma'], np.log(np.linalg.det(I + M @ M.T)) - np.log(np.linalg.det(I + A)) - np.log(np.linalg.det(I + M)))
for k, v in worst.items(): print('%-12s worst %.3e  (identities: relative error; inequalities: largest violation, must be <= ~1e-12)' % (k, v))
# S3 symmetry of GM2 via covariances of random pure Gaussian states: all six orderings of (A,B,C)
def pure_cov(m):
    W = rng.normal(size=(2 * m, 2 * m)); W = W - W.T; O = expm(W)
    J = np.zeros((2 * m, 2 * m))
    for j in range(m): J[2 * j, 2 * j + 1] = 1; J[2 * j + 1, 2 * j] = -1
    return O @ J @ O.T
def gm2_parties(G, blocks, order):
    X, Y, Z = (blocks[i] for i in order)
    idx = X + Y
    return -0.5 * np.log(ratio_det(G[np.ix_(idx, idx)], len(X) // 2, len(Y) // 2))
import itertools
worst_s3 = 0
for trial in range(60):
    mA, mB, mC = rng.integers(1, 4, size=3); m = mA + mB + mC; G = pure_cov(m)
    blocks = [list(range(0, 2 * mA)), list(range(2 * mA, 2 * (mA + mB))), list(range(2 * (mA + mB), 2 * m))]
    vals = [gm2_parties(G, blocks, o) for o in itertools.permutations(range(3))]
    worst_s3 = max(worst_s3, max(vals) - min(vals))
print('S3 party symmetry of GM2 (60 random pure Gaussian states, all 6 orderings): largest spread %.3e' % worst_s3)
