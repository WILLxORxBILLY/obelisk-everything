import numpy as np, mpmath as mp
from fgx import mp_gm2_S
def mp_polar(Gf, dps=60):
    with mp.workdps(dps):
        G = mp.matrix(Gf.tolist()); G = (G - G.T) / 2
        M = G.T * G
        E, Q = mp.eigsy(M)
        Minvh = Q * mp.diag([1/mp.sqrt(e) for e in E]) * Q.T
        return G * Minvh
def recheck(Gf, nA, nB, dps=60):
    Gm = mp_polar(Gf, dps)
    gm2, S, orth = mp_gm2_S(Gm, nA, nB, dps)
    return gm2, S, orth
