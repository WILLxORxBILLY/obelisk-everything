# Independent model for the "readings" lens. Built from the SPEC only.
import math

class Lat:
    def __init__(s, n, Rmax, share='file'):
        s.n = n; I = int(round(Rmax * n)); s.I = I
        s.places = []
        for i in range(I):
            for j in range(min(i, n - 1) + 1):
                s.places.append((i, j))
        s.idx = {p: q for q, p in enumerate(s.places)}
        N = len(s.places); s.N = N
        def sh(i, j):
            if j < i: return 1.0
            return 0.5 if share == 'file' else 0.5 + 1.0 / (12 * (i + 0.5))
        s.sh = [sh(i, j) for (i, j) in s.places]
        s.a = [s.sh[q] * (i + 0.5) / n ** 3 for q, (i, j) in enumerate(s.places)]
        s.d = [(i - j) / n for (i, j) in s.places]
        s.core = [i < n for (i, j) in s.places]
        # moves: list of (src, dst, rate, kind) kind: 'rin' radius inward, 'rout', 'ddown', 'dup'
        s.moves = []
        for (i, j) in s.places:
            x = s.idx[(i, j)]
            if (i + 1, j) in s.idx:
                y = s.idx[(i + 1, j)]
                P = 2 * (i + 1) / (2 * i + 1); Q = 2 * (i + 1) / (2 * i + 3)
                s.moves.append((x, y, P / s.sh[x], 'rout'))
                s.moves.append((y, x, Q / s.sh[y], 'rin'))
            if (i, j + 1) in s.idx:
                y = s.idx[(i, j + 1)]
                s.moves.append((x, y, 1 / s.sh[x], 'ddown'))
                s.moves.append((y, x, 1 / s.sh[y], 'dup'))
        s.omega = [(k + 0.5) / n ** 2 for k in range(n)]
        s.surf = [s.idx[(k, k)] for k in range(n)]

    def setM(s, split='even'):
        n = s.n
        s.M = [None] * s.N
        for q, (i, j) in enumerate(s.places):
            if i >= n: s.M[q] = []; continue
            if i == j: s.M[q] = [(i, 1.0)]
            elif split == 'even': s.M[q] = [(i, 0.5), (j, 0.5)]
            elif split == 'down': s.M[q] = [(i, 1.0)]
            else: s.M[q] = [(j, 1.0)]
        s.reach = [0.0] * n
        for q in range(s.N):
            for k, w in s.M[q]: s.reach[k] += s.a[q] * w

def clamp(x): return 0.0 if x < 0 else (1.0 if x > 1 else x)

def bvals(L, u, sig, join, alpha=1.0, replyfac=1.0):
    n = L.n
    r = [clamp(x) for x in sig]
    if join == 2:
        arr = [alpha * u[L.surf[k]] / L.omega[k] for k in range(n)]
    else:
        S = [0.0] * n
        for q in range(L.N):
            for k, w in L.M[q]: S[k] += w * u[q]
        arr = [S[k] / L.omega[k] for k in range(n)]
    sent = [replyfac * r[k] * arr[k] * L.omega[k] / L.reach[k] for k in range(n)]
    b = [0.0] * L.N
    for q in range(L.N):
        t = 0.0
        for k, w in L.M[q]: t += w * sent[k]
        b[q] = t
    return r, arr, b

def gf(b, gamma): return gamma * b / (1 + b) if b > 0 else 0.0

def rhs(L, u, sig, P):
    join = P['join']; gamma = P['gamma']; tau = P.get('tau', 1.0)
    kap = P.get('kappa', 1.0); lam = P.get('lam', 0.75); mu = P.get('mu', 0.0)
    alpha = P.get('alpha', 1.0)
    r, arr, b = bvals(L, u, sig, join, alpha, P.get('replyfac', 1.0))
    du = [0.0] * L.N
    if join == 3:
        theta = P['theta']; which = P.get('which', 'both'); on = P.get('always', False)
        gg = [(gamma if on else gf(b[q], gamma)) if L.core[q] else 0.0 for q in range(L.N)]
    for (x, y, rate, kind) in L.moves:
        if join == 3 and L.core[x]:
            if (kind == 'rin' and which in ('both', 'across')) or (kind == 'ddown' and which in ('both', 'down')):
                rate = rate * (1 + theta * gg[x])
        f = rate * u[x]
        du[x] -= f; du[y] += f
    made = 0.0; take = 0.0
    for q in range(L.N):
        du[q] -= mu * u[q]
        if L.core[q] and join in (1, 2):
            s_ = tau * L.a[q] * gf(b[q], gamma); made += s_
            du[q] += s_
            if join == 1: du[q] -= tau * u[q]
    if join == 2:
        for k in range(L.n):
            T = (1 - r[k]) * alpha * u[L.surf[k]]
            du[L.surf[k]] -= T; take += T
    dsig = [kap * (1 - r[k]) * arr[k] - lam * sig[k] for k in range(L.n)]
    return du, dsig, made, take

def measures(L, u):
    U = sum(u); Uc = sum(u[q] for q in range(L.N) if L.core[q])
    G = sum(L.d[q] * u[q] for q in range(L.N))
    Gc = sum(L.d[q] * u[q] for q in range(L.N) if L.core[q])
    n = L.n; lam = 0.0
    for j in range(n):
        x = L.idx.get((n - 1, j)); y = L.idx.get((n, j))
        if x is None or y is None: continue
        i = n - 1
        P = 2 * (i + 1) / (2 * i + 1); Q = 2 * (i + 1) / (2 * i + 3)
        lam += P / L.sh[x] * u[x] - Q / L.sh[y] * u[y]
    return dict(U=U, Uc=Uc, M=G / U if U else 0, Mc=Gc / Uc if Uc else 0, Lam=lam)

def run(L, u, sig, P, m_end, h, report=None, tol=None):
    m = 0.0; steps = int(round(m_end / h)); out = []
    rep = sorted(report or [])
    ri = 0
    for s_ in range(steps):
        du, ds, made, take = rhs(L, u, sig, P)
        u = [u[q] + h * du[q] for q in range(L.N)]
        sig = [sig[k] + h * ds[k] for k in range(L.n)]
        m += h
        while ri < len(rep) and m >= rep[ri] - 1e-9:
            out.append((rep[ri], measures(L, u))); ri += 1
        if tol is not None and s_ % 200 == 0:
            if max(abs(x) for x in du) < tol and max(abs(x) for x in ds) < tol: break
    return u, sig, out
