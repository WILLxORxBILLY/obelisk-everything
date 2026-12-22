# tracker #226. Recheck of S13 and S14 (the whole board) from the definitions in STATEMENTS.md.
# Own code: the solution space of "the reading is a state" (Q keeps ker of the reading) is computed
# exactly, the stated family is built from the statement, and the two are compared as spaces.
import sys
from fractions import Fraction as Fr
from random import Random
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from rr import rank, nullspace, matmul, transpose

def board(n):
    cells = [(i, j) for i in range(n) for j in range(n)]
    idx = {c: k for k, c in enumerate(cells)}
    links = []
    for (i, j) in cells:
        for (a, b) in ((i + 1, j), (i - 1, j), (i, j + 1), (i, j - 1)):
            if 0 <= a < n and 0 <= b < n:
                links.append(((i, j), (a, b)))
    return cells, idx, links

def readings(n, cells, which):
    rows = []
    if which in ('pair',):
        for k in range(n):
            rows.append([Fr(1) if c[0] == k else Fr(0) for c in cells])   # row_k
        for k in range(n):
            rows.append([Fr(1) if c[1] == k else Fr(0) for c in cells])   # col_k
    elif which == 'T':
        for k in range(n):
            rows.append([Fr(int(c[0] == k) + int(c[1] == k), 2) for c in cells])
    return rows

def Qmat(n, cells, idx, links, r):
    N = len(cells)
    Q = [[Fr(0)] * N for _ in range(N)]
    for (x, y), rate in zip(links, r):
        Q[idx[y]][idx[x]] += rate
        Q[idx[x]][idx[x]] -= rate
    return Q

def condition_rows(n, cells, idx, links, Lam):
    N = len(cells)
    K = nullspace(Lam, N)            # basis of ker Lam (as list of vectors)
    m = len(Lam)
    eqs = []                         # one equation per (reading row a, kernel vector b); columns = links
    cols = []
    for (x, y) in links:
        dl = [Lam[a][idx[y]] - Lam[a][idx[x]] for a in range(m)]
        kx = [kv[idx[x]] for kv in K]
        cols.append([dl[a] * kx[b] for a in range(m) for b in range(len(K))])
    return [list(r) for r in zip(*cols)], K

def check_member(n, cells, idx, links, Lam, K, r):
    Q = Qmat(n, cells, idx, links, r)
    LQ = matmul(Lam, Q)
    return all(sum(LQ[a][t] * kv[t] for t in range(len(cells))) == 0 for a in range(len(Lam)) for kv in K)

def family_S13(n, links):
    # parameters: a+_i (i=0..n-2), a-_i (1..n-1), b+_j (0..n-2), b-_j (1..n-1)
    params = [('a+', i) for i in range(n - 1)] + [('a-', i) for i in range(1, n)] + \
             [('b+', j) for j in range(n - 1)] + [('b-', j) for j in range(1, n)]
    vecs = []
    for P in params:
        v = []
        for (x, y) in links:
            (i, j), (a, b) = x, y
            if a == i + 1: key = ('a+', i)
            elif a == i - 1: key = ('a-', i)
            elif b == j + 1: key = ('b+', j)
            else: key = ('b-', j)
            v.append(Fr(int(key == P)))
        vecs.append(v)
    return vecs

def family_S14(n, links):
    # p_0..p_{n-2}, q_1..q_{n-1}; surface shares s_k (k=0..n-2), t_k (k=1..n-1);
    # contacts th_j at (j+1,j), ph_j at (j,j+1), j=0..n-2.  Rates as in STATEMENTS.md S14.
    names = [('p', k) for k in range(n - 1)] + [('q', k) for k in range(1, n)] + \
            [('s', k) for k in range(n - 1)] + [('t', k) for k in range(1, n)] + \
            [('th', j) for j in range(n - 1)] + [('ph', j) for j in range(n - 1)]
    def rate_expr(x, y):
        (i, j), (a, b) = x, y
        P = lambda k: {('p', k): 1} if k <= n - 2 else {}
        Qq = lambda k: {('q', k): 1} if k >= 1 else {}
        def add(*ds):
            out = {}
            for d, s in ds:
                for kk, vv in d.items():
                    out[kk] = out.get(kk, 0) + s * vv
            return out
        if abs(i - j) >= 2:
            if a == i + 1: return P(i)
            if a == i - 1: return Qq(i)
            if b == j + 1: return P(j)
            return Qq(j)
        if i == j:
            k = i
            if (a, b) == (k + 1, k): return add((P(k), 1), ({('s', k): 1}, 1))
            if (a, b) == (k, k + 1): return add((P(k), 1), ({('s', k): 1}, -1))
            if (a, b) == (k - 1, k): return add((Qq(k), 1), ({('t', k): 1}, 1))
            if (a, b) == (k, k - 1): return add((Qq(k), 1), ({('t', k): 1}, -1))
        if i == j + 1:                     # cell (j+1, j), j = i-1
            jj = j
            if (a, b) == (jj + 2, jj): return P(jj + 1)
            if (a, b) == (jj + 1, jj - 1): return Qq(jj)
            if (a, b) == (jj, jj): return add((Qq(jj + 1), 1), ({('th', jj): 1}, 1))
            if (a, b) == (jj + 1, jj + 1): return add((P(jj), 1), ({('th', jj): 1}, 1))
        if j == i + 1:                     # cell (jj, jj+1), jj = i
            jj = i
            if (a, b) == (jj, jj + 2): return P(jj + 1)
            if (a, b) == (jj - 1, jj + 1): return Qq(jj)
            if (a, b) == (jj, jj): return add((Qq(jj + 1), 1), ({('ph', jj): 1}, 1))
            if (a, b) == (jj + 1, jj + 1): return add((P(jj), 1), ({('ph', jj): 1}, 1))
        raise RuntimeError((x, y))
    exprs = [rate_expr(x, y) for (x, y) in links]
    return [[Fr(e.get(nm, 0)) for e in exprs] for nm in names], names, exprs

def law_ok(n, cells, idx, links, Lam, r, M):
    # check Lam Q = M Lam
    Q = Qmat(n, cells, idx, links, r)
    return matmul(Lam, Q) == matmul(M, Lam)

def main():
    rng = Random(20261114)
    for n in range(2, 7):
        cells, idx, links = board(n)
        for which in ('pair', 'T'):
            Lam = readings(n, cells, which)
            C, K = condition_rows(n, cells, idx, links, Lam)
            sol_dim = len(links) - rank(C, len(links))
            if which == 'pair':
                fam = family_S13(n, links)
            else:
                fam, names, exprs = family_S14(n, links)
            fam_rank = rank(fam, len(links))
            inside = all(check_member(n, cells, idx, links, Lam, K, v) for v in fam)
            print(f"n={n} {'S13 (row,col)' if which=='pair' else 'S14 T'}: links={len(links)} "
                  f"solution dim={sol_dim} family rank={fam_rank} family inside={inside} "
                  f"EQUAL={inside and fam_rank == sol_dim}")
        # S14 law with random parameters: dT/dt = L^T T with one-line rates p,q
        fam, names, exprs = family_S14(n, links)
        vals = {nm: Fr(rng.randint(1, 9), rng.randint(1, 5)) for nm in names}
        r = [sum(Fr(c) * vals[k] for k, c in e.items()) for e in exprs]
        Lam = readings(n, cells, 'T')
        p = [vals.get(('p', k), Fr(0)) for k in range(n)]
        q = [vals.get(('q', k), Fr(0)) for k in range(n)]
        M = [[Fr(0)] * n for _ in range(n)]
        for k in range(n):
            M[k][k] = -(p[k] + q[k])
            if k - 1 >= 0: M[k][k - 1] = p[k - 1]
            if k + 1 < n: M[k][k + 1] = q[k + 1]
        print(f"   S14 law dT_k/dt = p_(k-1)T_(k-1)+q_(k+1)T_(k+1)-(p_k+q_k)T_k holds: "
              f"{law_ok(n, cells, idx, links, Lam, r, M)}")
        # S14: contacts may differ on the two sides (th != ph): is that member a state?
        vals2 = dict(vals); vals2[('th', 0)] = Fr(3); vals2[('ph', 0)] = Fr(-1, 2)
        r2 = [sum(Fr(c) * vals2[k] for k, c in e.items()) for e in exprs]
        _, K = condition_rows(n, cells, idx, links, Lam)
        print(f"   S14 member with contact 3 at (1,0) and -1/2 at (0,1) is a state: "
              f"{check_member(n, cells, idx, links, Lam, K, r2)}")
        # S13 law, and edge perturbations
        LamP = readings(n, cells, 'pair')
        _, KP = condition_rows(n, cells, idx, links, LamP)
        fam13 = family_S13(n, links)
        coef = [Fr(rng.randint(1, 9), rng.randint(1, 4)) for _ in fam13]
        r13 = [sum(c * v[t] for c, v in zip(coef, fam13)) for t in range(len(links))]
        ok = check_member(n, cells, idx, links, LamP, KP, r13)
        bad = []
        for t, ((x, y)) in enumerate(links):
            if x in ((1, 0), (0, 1), (0, 0), (n - 1, n - 2), (n - 2, n - 1), (n - 1, n - 1)):
                r_bad = list(r13); r_bad[t] += 1
                bad.append(check_member(n, cells, idx, links, LamP, KP, r_bad))
        print(f"   S13 random member is a state: {ok}; perturbing one rate at a cell next to the "
              f"surface/edge corners keeps a state in {sum(bad)} of {len(bad)} cases")
        badT = []
        LamT = readings(n, cells, 'T')
        _, KT = condition_rows(n, cells, idx, links, LamT)
        for t, ((x, y)) in enumerate(links):
            if x in ((1, 0), (0, 1), (0, 0), (n - 1, n - 2), (n - 2, n - 1)):
                r_bad = list(r); r_bad[t] += 1
                badT.append(check_member(n, cells, idx, links, LamT, KT, r_bad))
        print(f"   S14: perturbing one rate at cells (0,0),(1,0),(0,1),(n-1,n-2),(n-2,n-1) keeps a "
              f"state in {sum(badT)} of {len(badT)} cases")

if __name__ == '__main__':
    main()
