"""T02: Theorem 2 step by step on random pure states (own code): identity (2), (3), the inequality after (3), (4), (5), (6), (a).
Each inequality is reported as its smallest slack (should be >= 0 up to rounding)."""
import numpy as np, sys
sys.path.insert(0, '.')
from fg import *
rng = np.random.default_rng(7)
parts = [(1,1,1),(1,1,2),(1,2,1),(2,1,1),(1,2,2),(2,2,2),(1,2,3),(2,3,1),(3,1,2),(2,2,4),(3,3,3),(1,4,2),(4,2,3),(3,3,6),(5,4,3)]
worst = {}
def rec(k, v):
    worst[k] = min(worst.get(k, np.inf), v)
def psd_min(M):
    return np.linalg.eigvalsh((M + M.T) / 2).min()
n_all = 0
for p in parts:
    nA, nB, nC = p; N = sum(p); a, b = 2*nA, 2*nB; n2 = a + b
    for t in range(400):
        G = rand_pure(N, rng)
        if t % 4 == 1:   # scale the AB block towards small correlation and re-purify (C gets 2n Majoranas)
            s = rng.uniform(0.01, 1)
            G = purify(G[:n2, :n2] * s); nCp = n2 // 2
        elif t % 4 == 2:  # near pure AB: push singular values towards 1
            Gab = G[:n2, :n2]; Uu, sv, Vt = np.linalg.svd(Gab)
            G = purify(Gab / max(sv.max(), 1e-9) * rng.uniform(0.9, 1.0)); nCp = n2 // 2
        else:
            nCp = nC
        Gab = G[:n2, :n2]
        I = np.eye(n2); y = I - Gab; Nn = np.linalg.inv(y); J = y.T @ y; O = 2*Nn - I
        K = G[:n2, n2:]
        KA, KB = K[:a], K[a:]
        OA, OB = O[:a, :a], O[a:, a:]
        OBA, OAB = O[a:, :a], O[:a, a:]
        yA, yB = y[:a, :a], y[a:, a:]
        JA, JB = J[:a, :a], J[a:, a:]
        Q = 0.5*(np.eye(a) + OA.T @ OA); QB = 0.5*(np.eye(b) + OB.T @ OB)
        q = np.linalg.det(Q)
        rec('q_A_eq_q_B (rel)', -abs(q - np.linalg.det(QB)) / q)
        gm2 = gm2_cov(G, nA, nB)
        # identity (2)
        t1 = np.log(np.linalg.det(yA)**2 / (q*np.linalg.det(JA))); t2 = np.log(np.linalg.det(yB)**2/(q*np.linalg.det(JB))); t3 = np.log(np.linalg.det(JA)*np.linalg.det(JB)/np.linalg.det(J))
        rec('(2) identity', -abs(4*gm2 - (t1+t2+t3)))
        rec('KK^T = 2 - J', -np.abs(K @ K.T - (2*I - J)).max())
        # (3): 1 >= S >= Q + 1/4 OBA^T KB KB^T OBA
        S = yA @ np.linalg.inv(JA) @ yA.T
        rec('(3) 1 - S psd', psd_min(np.eye(a) - S))
        rec('(3) S - Q - ... psd', psd_min(S - Q - 0.25 * OBA.T @ KB @ KB.T @ OBA))
        # first term >= 1/4 |KB^T OBA|^2
        rec('term1 >= 1/4|KB^T OBA|^2', t1 - 0.25*sq(KB.T @ OBA))
        rec('term2 >= 1/4|KA^T OAB|^2', t2 - 0.25*sq(KA.T @ OAB))
        rec('(4)', t3 - 0.25*sq(KA @ KB.T))
        rhs5 = sq(KA @ KB.T) + sq(KB.T @ OBA) + sq(KA.T @ OAB)
        rec('(5)', 16*gm2 - rhs5)
        sig = np.diag([1.]*a + [-1.]*b)
        comm = lambda M: M @ sig - sig @ M
        l6 = sq(K.T @ comm(O)); m6a = 4*sq(K.T @ Nn @ comm(Gab) @ Nn); m6b = 2*sq(K.T @ Nn @ comm(Gab)); r6 = sq(K.T @ comm(Gab))
        rec('(6) equality 1 (rel)', -abs(l6 - m6a)/(1+l6)); rec('(6) ineq 2', m6a - m6b); rec('(6) ineq 3', m6b - r6)
        Sfull = rhs_S(G, nA, nB, nCp if G.shape[0] != 2*N else nC)
        rec('S from G == S from Gab', -abs(Sfull - rhs_S_from_Gab(Gab, nA)))
        rec('(a) 16GM2 - S', 16*gm2 - Sfull)
        if Sfull > 1e-12: rec('(a) ratio 16GM2/S - 1', 16*gm2/Sfull - 1)
        n_all += 1
print('covariances tested:', n_all)
for k, v in worst.items():
    print('%-28s min slack %.3e' % (k, v))
