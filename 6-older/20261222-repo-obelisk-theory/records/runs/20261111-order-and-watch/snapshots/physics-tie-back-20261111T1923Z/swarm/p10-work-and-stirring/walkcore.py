"""Two-cast walk resolved by (cell, heading) -- identical to joint() in work.py (p10)."""
import numpy as np
from math import exp


def joint(d, a, pD=0.5, gamma=0.0):
    q = exp(-gamma)
    D = np.zeros(d + 1); X = np.zeros(d + 1)
    D[1] = pD * q; X[0] = (1 - pD) * q
    for _ in range(d - 1):
        nD = (1 - a) * D + a * X
        nX = (1 - a) * X + a * D
        D = np.zeros(d + 1); X = np.zeros(d + 1)
        D[1:] = nD[:-1] * q
        X[:] = nX * q
    return D, X
