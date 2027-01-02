"""T14 (exploratory, not part of the audit verdict): on X = 0, does the atlas's decomposition (2) with the sharper log-det step
   log det S - log det Q >= Tr(1 - S^-1 Q)   (valid because Q + t(S-Q) <= S)
and the exact Fischer term  -log det(1-P_J) >= Tr P_J  reach the conjectured sharp bound GM2 >= Tr(P-P^2)/4?
Reports min over samples of  [Tr(1-S^-1 Q) + Tr(1-S_B^-1 Q_B) + Tr P_J] / Tr(P-P^2)  (needs >= 1 for the sharp 1/4), and the same with the
further step S - Q >= 1/4 O_BA^T K_B K_B^T O_BA kept inside S^-1. Own code."""
import numpy as np, sys
sys.path.insert(0, '.')
from fg import *
from scipy.optimize import minimize
rng = np.random.default_rng(47)
def chain(Gab, nA):
    a = 2*nA; n2 = Gab.shape[0]; b = n2 - a
    I = np.eye(n2); y = I - Gab; Nn = np.linalg.inv(y); J = y.T @ y; O = 2*Nn - I
    D = I - Gab.T @ Gab
    yA, yB = y[:a, :a], y[a:, a:]; JA, JB = J[:a, :a], J[a:, a:]
    OA, OB = O[:a, :a], O[a:, a:]
    Q = 0.5*(np.eye(a) + OA.T @ OA); QB = 0.5*(np.eye(b) + OB.T @ OB)
    S = yA @ np.linalg.inv(JA) @ yA.T; SB = yB @ np.linalg.inv(JB) @ yB.T
    t1 = np.trace(np.eye(a) - np.linalg.solve(S, Q)); t2 = np.trace(np.eye(b) - np.linalg.solve(SB, QB))
    PJ = np.linalg.inv(JB) @ J[a:, :a] @ np.linalg.inv(JA) @ J[:a, a:]
    t3 = np.trace(PJ)
    # weaker variant: S - Q replaced by its lower bound from (3)
    KBKB = D[a:, a:]; KAKA = D[:a, :a]
    OBA, OAB = O[a:, :a], O[:a, a:]
    t1w = 0.25*np.trace(np.linalg.solve(S, OBA.T @ KBKB @ OBA)); t2w = 0.25*np.trace(np.linalg.solve(SB, OAB.T @ KAKA @ OAB))
    Ym = Gab[:a, a:]; P = Ym.T @ Ym; tp = np.trace(P - P @ P)
    exact = 2*(-0.5*np.log(ratio_thm1(Gab, nA)))*2   # 4 GM2
    return (t1 + t2 + t3)/tp, (t1w + t2w + t3)/tp, exact/tp
def build(v, nA, nB):
    a, b = 2*nA, 2*nB; Ym = v[:a*b].reshape(a, b)
    Wm = np.zeros((b, b)); iu = np.triu_indices(b, 1); Wm[iu] = v[a*b:]; Wm = Wm - Wm.T
    G = np.block([[np.zeros((a, a)), Ym], [-Ym.T, Wm]]); s = np.linalg.norm(G, 2)
    return G / s * rng.uniform(0.9, 0.99999) if s > 1 else G
for (nA, nB) in [(1,1),(1,2),(2,2),(2,3),(3,3)]:
    a, b = 2*nA, 2*nB; dim = a*b + b*(b-1)//2
    mins = np.array([np.inf]*3)
    for t in range(3000):
        G = build(rng.standard_normal(dim)*rng.uniform(0.1, 3), nA, nB)
        r = np.array(chain(G, nA)); mins = np.minimum(mins, r)
    # adversarial: minimize the sharper-chain ratio
    f = lambda v: chain(build_det(v, nA, nB), nA)[0]
    def build_det(v, nA, nB):
        a, b = 2*nA, 2*nB; Ym = v[:a*b].reshape(a, b)
        Wm = np.zeros((b, b)); iu = np.triu_indices(b, 1); Wm[iu] = v[a*b:]; Wm = Wm - Wm.T
        G = np.block([[np.zeros((a, a)), Ym], [-Ym.T, Wm]]); s = np.linalg.norm(G, 2)
        return G / s if s > 1 else G
    best = np.inf
    for r in range(12):
        try:
            res = minimize(f, rng.standard_normal(dim), method='L-BFGS-B', options=dict(maxiter=300))
            best = min(best, res.fun)
        except Exception:
            pass
    print('(nA,nB)=(%d,%d): min over 3000 samples of [sharper chain, with (3) inside, exact 4GM2] / Tr(P-P^2) = %s ; adversarial min of sharper chain = %.6f' % (nA, nB, np.round(mins, 6), best), flush=True)
