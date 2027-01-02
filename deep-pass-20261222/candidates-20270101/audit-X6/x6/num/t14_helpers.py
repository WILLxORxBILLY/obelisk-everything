import numpy as np
from fg import *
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

def build_det(v, nA, nB):
    a, b = 2*nA, 2*nB; Ym = v[:a*b].reshape(a, b)
    Wm = np.zeros((b, b)); iu = np.triu_indices(b, 1); Wm[iu] = v[a*b:]; Wm = Wm - Wm.T
    G = np.block([[np.zeros((a, a)), Ym], [-Ym.T, Wm]]); s = np.linalg.norm(G, 2)
    return G / s if s > 1 else G
