import numpy as np
from fg import haar_orth, vac
def pairs_base(p, rng):
    """a random state built from pairs: random local rotations of a direct sum of blocks on two parties"""
    nA, nB, nC = p; N = sum(p); n = 2 * N
    # split each party's Majoranas between its two partners at random (odd splits allowed)
    idx = {0: list(range(0, 2*nA)), 1: list(range(2*nA, 2*nA+2*nB)), 2: list(range(2*(nA+nB), n))}
    G = np.zeros((n, n))
    while True:
        cuts = {X: rng.integers(0, len(idx[X]) + 1) for X in idx}
        share = {}
        for X in idx:
            Y1, Y2 = [Z for Z in idx if Z != X]
            share[(X, Y1)] = idx[X][:cuts[X]]; share[(X, Y2)] = idx[X][cuts[X]:]
        ok = all((len(share[(X, Y)]) + len(share[(Y, X)])) % 2 == 0 for X in idx for Y in idx if X < Y)
        if ok: break
    for X in idx:
        for Yp in idx:
            if X < Yp:
                m = share[(X, Yp)] + share[(Yp, X)]
                if m:
                    k = len(m) // 2; Q = haar_orth(len(m), rng)
                    G[np.ix_(m, m)] = Q @ vac(k) @ Q.T
    R = np.zeros((n, n))
    for X in idx:
        R[np.ix_(idx[X], idx[X])] = haar_orth(len(idx[X]), rng)
    return R @ G @ R.T
