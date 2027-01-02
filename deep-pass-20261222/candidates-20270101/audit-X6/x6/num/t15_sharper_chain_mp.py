"""T15 (exploratory): adversarial minimization of the sharper-chain ratio R1 = [Tr(1-S^-1 Q) + Tr(1-S_B^-1 Q_B) + Tr P_J]/Tr(P-P^2) and of the
weaker R2 (with (3) inside S^-1) on X = 0, minimizers recomputed at 60 digits from the same parameters. Own code."""
import numpy as np, sys, mpmath as mp
sys.path.insert(0, '.')
from fg import *
from fgx import mp_block
from scipy.optimize import minimize
from t14_helpers import chain, build_det
rng = np.random.default_rng(53)
def mp_chain(v, nA, nB, dps=60):
    with mp.workdps(dps):
        a, b = 2*nA, 2*nB; n2 = a + b
        Ym = v[:a*b].reshape(a, b); Wm = np.zeros((b, b)); iu = np.triu_indices(b, 1); Wm[iu] = v[a*b:]; Wm = Wm - Wm.T
        G = mp.matrix(np.block([[np.zeros((a, a)), Ym], [-Ym.T, Wm]]).tolist())
        s = max(mp.svd_r(G, compute_uv=False))
        if s > 1: G = G / s
        I = mp.eye(n2); y = I - G; Nn = mp.inverse(y); J = y.T * y; O = 2*Nn - I; D = I - G.T * G
        blk = lambda M, r0, r1, c0, c1: mp_block(M, r0, r1, c0, c1)
        yA, yB, JA, JB = blk(y, 0, a, 0, a), blk(y, a, n2, a, n2), blk(J, 0, a, 0, a), blk(J, a, n2, a, n2)
        OA, OB, OBA, OAB = blk(O, 0, a, 0, a), blk(O, a, n2, a, n2), blk(O, a, n2, 0, a), blk(O, 0, a, a, n2)
        Q = (mp.eye(a) + OA.T*OA)/2; QB = (mp.eye(b) + OB.T*OB)/2
        S = yA*mp.inverse(JA)*yA.T; SB = yB*mp.inverse(JB)*yB.T
        tr = lambda M: mp.fsum(M[i, i] for i in range(M.rows))
        t1 = tr(mp.eye(a) - mp.inverse(S)*Q); t2 = tr(mp.eye(b) - mp.inverse(SB)*QB)
        t3 = tr(mp.inverse(JB)*blk(J, a, n2, 0, a)*mp.inverse(JA)*blk(J, 0, a, a, n2))
        t1w = tr(mp.inverse(S)*OBA.T*blk(D, a, n2, a, n2)*OBA)/4; t2w = tr(mp.inverse(SB)*OAB.T*blk(D, 0, a, 0, a)*OAB)/4
        Yb = blk(G, 0, a, a, n2); P = Yb.T*Yb; tp = tr(P - P*P)
        return (t1+t2+t3)/tp, (t1w+t2w+t3)/tp, tp
for (nA, nB) in [(1,1),(1,2),(2,2),(2,3),(3,3)]:
    a, b = 2*nA, 2*nB; dim = a*b + b*(b-1)//2
    for which in (0, 1):
        best = (np.inf, None)
        for r in range(10):
            try:
                res = minimize(lambda v: chain(build_det(v, nA, nB), nA)[which], rng.standard_normal(dim)*rng.uniform(0.3, 2), method='L-BFGS-B', options=dict(maxiter=300))
                if res.fun < best[0]: best = (res.fun, res.x.copy())
            except Exception:
                pass
        r1, r2, tp = mp_chain(best[1], nA, nB)
        print('(%d,%d) %s: float min %.8f | mp60 at minimizer: R1 = %s, R2 = %s, Tr(P-P^2) = %s' % (nA, nB, ['R1 sharper chain', 'R2 with (3) inside'][which], best[0], mp.nstr(r1, 10), mp.nstr(r2, 10), mp.nstr(tp, 4)), flush=True)
