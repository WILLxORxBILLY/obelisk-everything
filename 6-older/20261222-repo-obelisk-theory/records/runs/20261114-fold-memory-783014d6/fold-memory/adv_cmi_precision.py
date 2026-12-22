"""Adversary test for Theorem 4 (sec. 7): are the CMI slopes real or float artefacts?
Recompute the stationary CMI of the lattice cone in 50-digit decimal arithmetic (independent
matrix exponential by scaling and squaring), and extend the vertical-rate range.
Agent-written, adversary pass, 2026-11-14; scratch only."""
from decimal import Decimal as D, getcontext
import itertools
import math
import numpy as np
from scipy.linalg import expm

getcontext().prec = 60


def lattice(Mlev, kh, kv):
    cells = [(i, j) for i in range(-Mlev, Mlev + 1) for j in range(abs(i), Mlev + 1)]
    idx = {c: k for k, c in enumerate(cells)}
    n = len(cells)
    G = [[D(0)] * n for _ in range(n)]

    def rate(s, t, r):
        G[idx[t]][idx[s]] += r; G[idx[s]][idx[s]] -= r
    for (i, j) in cells:
        if (i + 1, j) in idx:
            rate((i, j), (i + 1, j), kh); rate((i + 1, j), (i, j), kh)
        if (i, j + 1) in idx:
            rate((i, j), (i, j + 1), kv); rate((i, j + 1), (i, j), kv)
    f = [i + Mlev for (i, j) in cells]
    return G, f, 2 * Mlev + 1


def mm(A, B):
    n, k, m = len(A), len(B), len(B[0])
    return [[sum(A[i][l] * B[l][j] for l in range(k)) for j in range(m)] for i in range(n)]


def dexpm(A, t):
    n = len(A)
    nrm = max(sum(abs(A[i][j]) for j in range(n)) for i in range(n)) * t
    s = max(0, int(math.ceil(math.log2(float(nrm)))) + 8)
    X = [[A[i][j] * t / D(2) ** s for j in range(n)] for i in range(n)]
    E = [[D(1) if i == j else D(0) for j in range(n)] for i in range(n)]
    term = [row[:] for row in E]
    for k in range(1, 40):
        term = mm(term, X)
        term = [[x / k for x in row] for row in term]
        E = [[E[i][j] + term[i][j] for j in range(n)] for i in range(n)]
    for _ in range(s):
        E = mm(E, E)
    return E


def mv(A, v):
    return [sum(A[i][j] * v[j] for j in range(len(v))) for i in range(len(A))]


def joint(Ph, f, m, pi, k):
    vecs = {(a,): [pi[x] if f[x] == a else D(0) for x in range(len(pi))] for a in range(m)}
    for _ in range(k - 1):
        new = {}
        for key, v in vecs.items():
            w = mv(Ph, v)
            for c in range(m):
                new[key + (c,)] = [w[x] if f[x] == c else D(0) for x in range(len(w))]
        vecs = new
    return {key: sum(v) for key, v in vecs.items()}


def cmi(J, m, npast, nfut):
    """I(future ; past | present) with keys (past..., present, future...)."""
    pres = {}; pp = {}; pf = {}
    for key, p in J.items():
        a, b, c = key[:npast], key[npast], key[npast + 1:]
        pres[b] = pres.get(b, D(0)) + p
        pp[(a, b)] = pp.get((a, b), D(0)) + p
        pf[(b, c)] = pf.get((b, c), D(0)) + p
    tot = D(0)
    for key, p in J.items():
        a, b, c = key[:npast], key[npast], key[npast + 1:]
        if p > 0:
            tot += p * (p * pres[b] / (pp[(a, b)] * pf[(b, c)])).ln()
    return tot


def float_cmi3(Mlev, kv):
    """The report's own float pipeline (joint3 + cmi3 equivalent), for comparison."""
    G, f, m = lattice(Mlev, D(1), D(kv))
    Gf = np.array([[float(x) for x in row] for row in G])
    n = len(f); pi = np.full(n, 1 / n)
    P = np.zeros((m, n)); P[f, np.arange(n)] = 1
    Ph = expm(Gf)
    J = np.zeros((m, m, m))
    for a in range(m):
        v1 = Ph @ (P[a] * pi)
        for b in range(m):
            J[a, b, :] = P @ (Ph @ (P[b] * v1))
    Pb, Pab, Pbc = J.sum((0, 2)), J.sum(2), J.sum(0)
    tot = 0.0
    for a in range(m):
        for b in range(m):
            r = J[a, b] / Pab[a, b] / (Pbc[b] / Pb[b]); d = r - 1
            tot += Pab[a, b] * float(((Pbc[b] / Pb[b]) * ((1 + d) * np.log1p(d) - d)).sum())
    return tot


for Mlev, kvs in ((1, [8, 16, 32, 64, 128, 256, 512, 1024, 4096]), (2, [8, 32, 128, 256, 512])):
    out = []
    for kv in kvs:
        G, f, m = lattice(Mlev, D(1), D(kv))
        n = len(f); pi = [D(1) / n] * n
        Ph = dexpm(G, D(1))
        c = cmi(joint(Ph, f, m, pi, 3), m, 1, 1)
        out.append(float(c))
        print(f"M = {Mlev}, kv = {kv}: CMI (60-digit) {float(c):.6e}   float pipeline {float_cmi3(Mlev, kv):.6e}")
    print("  local slopes:", np.round(np.diff(np.log(out)) / np.diff(np.log(kvs)), 3))

# H4: two past and two future steps on the four-cell cone
kvs = [16, 32, 64, 128, 256, 512, 1024]
out = []
for kv in kvs:
    G, f, m = lattice(1, D(1), D(kv))
    Ph = dexpm(G, D(1))
    c = cmi(joint(Ph, f, m, [D(1) / 4] * 4, 5), m, 2, 2)
    out.append(float(c))
    print(f"H4 window 2|1|2, kv = {kv}: CMI (60-digit) {float(c):.6e}")
print("  local slopes:", np.round(np.diff(np.log(out)) / np.diff(np.log(kvs)), 3))
print("  fitted slope on 16..128 (the report's range):", round(np.polyfit(np.log(kvs[:4]), np.log(out[:4]), 1)[0], 3))
