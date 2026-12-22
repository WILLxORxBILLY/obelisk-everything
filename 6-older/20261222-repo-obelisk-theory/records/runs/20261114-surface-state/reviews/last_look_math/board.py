"""tracker #226. Last-look reviewer's own exact code (Fractions), independent of the owner's checkers.
Counts D, E, F (and A) on the whole board; components; no-trade closure; closing media with removal."""
from fractions import Fraction as Fr
import random, sys

def rref(M, ncols):
    M = [list(r) for r in M]; piv = []; r = 0
    for c in range(ncols):
        p = next((i for i in range(r, len(M)) if M[i][c] != 0), None)
        if p is None: continue
        M[r], M[p] = M[p], M[r]
        inv = 1 / M[r][c]; M[r] = [v * inv for v in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] != 0:
                f = M[i][c]; M[i] = [a - f * b for a, b in zip(M[i], M[r])]
        piv.append(c); r += 1
        if r == len(M): break
    return M[:r], piv

def nullspace(M, ncols):
    R, piv = rref(M, ncols); free = [c for c in range(ncols) if c not in piv]; out = []
    for f in free:
        v = [Fr(0)] * ncols; v[f] = Fr(1)
        for row, p in zip(R, piv): v[p] = -row[f]
        out.append(v)
    return out

def rank(M, ncols): return len(rref(M, ncols)[1]) if M else 0

def cells(n): return [(i, j) for i in range(n) for j in range(n)]
def side(x): return 'S' if x[0] == x[1] else ('O' if x[0] > x[1] else 'I')

def count(n, name):
    """columns lambda_x as dict x -> vector."""
    h = Fr(1, 2); lam = {}
    if name in 'DEF':
        m = {'D': 2 * n, 'E': 3 * n, 'F': 2 * n}[name]
        for (i, j) in cells(n):
            v = [Fr(0)] * m
            if i > j: v[i] += h; v[j] += h
            elif i < j: v[n + i] += h; v[n + j] += h
            else:
                if name == 'D': v[i] += h; v[n + i] += h
                if name == 'E': v[2 * n + i] += 1
                if name == 'F': v[i] += 1
            lam[(i, j)] = v
    elif name == 'A':   # row and column sums of each side, surface with the outside
        m = 4 * n
        for (i, j) in cells(n):
            v = [Fr(0)] * m
            if i >= j: v[i] += 1; v[n + j] += 1
            else: v[2 * n + i] += 1; v[3 * n + j] += 1
            lam[(i, j)] = v
    return lam

def matrix(n, lam):
    C = cells(n); m = len(lam[C[0]])
    return [[lam[x][r] for x in C] for r in range(m)], C

def components(n, name):
    K, C = matrix(n, count(n, name)); N = len(C)
    R, piv = rref(K, N)
    parent = list(range(N))
    def find(a):
        while parent[a] != a: parent[a] = parent[parent[a]]; a = parent[a]
        return a
    for f in [c for c in range(N) if c not in piv]:
        for row, p in zip(R, piv):           # fundamental circuit of f: f and the basis columns with non-zero coefficient
            if row[f] != 0: parent[find(p)] = find(f)
    groups = {}
    for t in range(N): groups.setdefault(find(t), []).append(C[t])
    out = []
    for g in groups.values():
        idx = [C.index(x) for x in g]
        sub = [[K[r][t] for t in idx] for r in range(len(K))]
        nul = len(g) - rank(sub, len(g))
        kind = 'coloop' if nul == 0 else ('single circuit' if nul == 1 else 'rich')
        out.append((sorted(g), kind))
    return out, K, C

def closes_no_trade(K, C, tau):
    """sum_x tau_x e_x k_x is a function of K e  <=>  K diag(tau) c = 0 for every c in ker K."""
    N = len(C)
    for c in nullspace(K, N):
        if any(sum(K[r][t] * tau[C[t]] * c[t] for t in range(N)) != 0 for r in range(len(K))): return False
    return True

def links(n):
    out = []
    for (i, j) in cells(n):
        for (a, b) in ((i + 1, j), (i - 1, j), (i, j + 1), (i, j - 1)):
            if 0 <= a < n and 0 <= b < n: out.append(((i, j), (a, b)))
    return out

def closing_media_with_removal(n, name):
    """All (rates on links, removal per cell) with K Q c = 0 for every c in ker K; returns (vars, basis)."""
    lam = count(n, name); K, C = matrix(n, lam); N = len(C); m = len(K)
    ker = nullspace(K, N); L = links(n)
    V = [('r',) + l for l in L] + [('k', x) for x in C]
    cols = []
    for v in V:
        col = []
        for c in ker:
            cx = dict(zip(C, c)); out = [Fr(0)] * m
            if v[0] == 'r':
                x, y = v[1], v[2]           # amount c_x moves from x to y at unit rate
                for r in range(m): out[r] += cx[x] * (lam[y][r] - lam[x][r])
            else:
                x = v[1]
                for r in range(m): out[r] -= cx[x] * lam[x][r]
            col.extend(out)
        cols.append(col)
    rows = [[cols[a][b] for a in range(len(V))] for b in range(len(cols[0]))]
    return V, nullspace(rows, len(V))
