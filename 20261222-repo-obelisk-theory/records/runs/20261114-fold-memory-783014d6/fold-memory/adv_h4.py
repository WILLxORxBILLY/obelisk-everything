"""Adversary test for check H4: is the 2-past/2-future CMI of the four-cell cone a new number,
or the same as the 1-past/1-future CMI?  Agent-written, adversary pass, 2026-11-14; scratch only."""
import numpy as np
from scipy.linalg import expm


def cone1(kh, kv):
    # cells: 0 = (-1,1), 1 = (0,0) apex, 2 = (0,1), 3 = (1,1)
    G = np.zeros((4, 4))

    def r(s, t, x):
        G[t, s] += x; G[s, s] -= x
    for s, t in ((0, 2), (2, 0), (2, 3), (3, 2)):
        r(s, t, kh)
    r(1, 2, kv); r(2, 1, kv)
    P = np.zeros((3, 4)); P[[0, 1, 1, 2], [0, 1, 2, 3]] = 1
    return G, P


def joint(G, P, pi, h, k):
    Ph = expm(h * G); m = P.shape[0]
    vecs = {(a,): P[a] * pi for a in range(m)}
    for _ in range(k - 1):
        new = {}
        for key, v in vecs.items():
            w = Ph @ v
            for c in range(m):
                new[key + (c,)] = P[c] * w
        vecs = new
    J = np.zeros((m,) * k)
    for key, v in vecs.items():
        J[key] = v.sum()
    return J


def cmi(J, npast, nfut):
    m = J.shape[0]
    J = J.reshape(m ** npast, m, m ** nfut)
    Pb, Pab, Pbc = J.sum((0, 2)), J.sum(2), J.sum(0)
    t = 0.0
    for a in range(J.shape[0]):
        for b in range(m):
            if Pab[a, b] > 0:
                p = J[a, b] / Pab[a, b]; q = Pbc[b] / Pb[b]
                mask = p > 0
                t += Pab[a, b] * float((p[mask] * np.log(p[mask] / q[mask])).sum())
    return t


for kh, kv, h in ((1.0, 2.0, 1.0), (1.0, 0.5, 0.3), (0.7, 3.0, 2.0)):
    G, P = cone1(kh, kv)
    J5 = joint(G, P, np.full(4, .25), h, 5)
    J3 = joint(G, P, np.full(4, .25), h, 3)
    print(f"kh={kh}, kv={kv}, h={h}: CMI 1|1|1 = {cmi(J3, 1, 1):.10e}, CMI 2|1|2 = {cmi(J5, 2, 2):.10e}, "
          f"CMI 1|1|2 = {cmi(J5[2:].sum(0) if False else J5.sum((0,)), 1, 2):.10e}")
