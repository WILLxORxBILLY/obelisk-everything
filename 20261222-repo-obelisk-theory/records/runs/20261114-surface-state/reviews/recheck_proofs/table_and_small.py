# tracker #226. Recheck: Proposition 9(i) and (iv) on the triangle (exact); Theorem 1b's closing
# dimensions with removal (n = 2..7); the level-count remark of 1.5 (n = 3..6); theta_0 = 1 at n = 2.
# Own code from STATEMENTS.md definitions.
import sys
from fractions import Fraction as Fr
from random import Random
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from rr import rank, nullspace, matmul, transpose

rng = Random(7)

def tri(n):
    places = [(i, j) for i in range(n) for j in range(i + 1)]
    idx = {x: k for k, x in enumerate(places)}
    links = []
    for (i, j) in places:
        for (a, b) in ((i + 1, j), (i - 1, j), (i, j + 1), (i, j - 1)):
            if 0 <= b <= a <= n - 1:
                links.append(((i, j), (a, b)))
    return places, idx, links

def Qmat(places, idx, links, r, kappa=None):
    N = len(places)
    Q = [[Fr(0)] * N for _ in range(N)]
    for (x, y), rate in zip(links, r):
        Q[idx[y]][idx[x]] += rate
        Q[idx[x]][idx[x]] -= rate
    if kappa is not None:
        for x in places:
            Q[idx[x]][idx[x]] -= kappa[idx[x]]
    return Q

def Tw(n, places, w):
    return [[w * int(i == k) + (1 - w) * int(j == k) for (i, j) in places] for k in range(n)]

def thm1_rates(n, links, p, q, th, w):
    r = []
    for (x, y) in links:
        (i, j), (a, b) = x, y
        if i == j:
            r.append(p[i] / w if (a, b) == (i + 1, i) else q[i] / (1 - w))
        elif i == j + 1 and (a, b) == (j, j):
            r.append(q[j + 1] + (1 - w) * th[j])
        elif i == j + 1 and (a, b) == (j + 1, j + 1):
            r.append(p[j] + w * th[j])
        elif a == i + 1: r.append(p[i])
        elif a == i - 1: r.append(q[i])
        elif b == j + 1: r.append(p[j])
        else: r.append(q[j])
    return r

# ---- Proposition 9 (i) and (iv)
for n in range(2, 7):
    places, idx, links = tri(n)
    p = [Fr(rng.randint(1, 9), rng.randint(1, 4)) for _ in range(n - 1)] + [Fr(0)]
    q = [Fr(0)] + [Fr(rng.randint(1, 9), rng.randint(1, 4)) for _ in range(n - 1)]
    th = [Fr(rng.randint(-5, 5), 3) for _ in range(n - 1)]
    for use_th in (False, True):
        thv = th if use_th else [Fr(0)] * (n - 1)
        r = thm1_rates(n, links, p, q, thv, Fr(1, 2))
        Q = Qmat(places, idx, links, r)
        e = [Fr(rng.randint(-9, 9), rng.randint(1, 3)) for _ in places]
        de = [sum(Q[a][b] * e[b] for b in range(len(places))) for a in range(len(places))]
        def table(v):
            E = [[Fr(0)] * n for _ in range(n)]
            for (i, j), val in zip(places, v):
                if i == j: E[i][i] = val
                else: E[i][j] = E[j][i] = val / 2
            return E
        E, dE = table(e), table(de)
        Lc = [[Fr(0)] * n for _ in range(n)]     # script L = L^T, the one-line law on patterns
        for k in range(n):
            Lc[k][k] = -(p[k] + q[k])
            if k + 1 < n: Lc[k + 1][k] = p[k]
            if k - 1 >= 0: Lc[k - 1][k] = q[k]
        rhs = [[x + y for x, y in zip(r1, r2)] for r1, r2 in zip(matmul(Lc, E), matmul(E, transpose(Lc)))]
        if use_th:
            for j in range(n - 1):
                c = thv[j] / 2 * e[idx[(j + 1, j)]]
                rhs[j][j] += c; rhs[j + 1][j + 1] += c; rhs[j][j + 1] -= c; rhs[j + 1][j] -= c
        print(f"n={n} theta={'random' if use_th else 0}: dE/dt = L E + E L^T"
              f"{' + contact' if use_th else ''} exactly: {dE == rhs}")

# ---- Theorem 1b: closing dimension with removal; and conserving
for n in range(2, 8):
    places, idx, links = tri(n)
    for w in (Fr(1, 2), Fr(1, 3)):
        Lam = Tw(n, places, w)
        K = nullspace(Lam, len(places))
        cols = []
        for (x, y) in links:
            dl = [Lam[a][idx[y]] - Lam[a][idx[x]] for a in range(n)]
            cols.append([dl[a] * kv[idx[x]] for a in range(n) for kv in K])
        cons = len(links) - rank([list(t) for t in zip(*cols)], len(links))
        for x in places:   # removal unknown at x: column of Lam E_x K with E_x = -e_x e_x^T
            cols.append([-Lam[a][idx[x]] * kv[idx[x]] for a in range(n) for kv in K])
        rem = len(cols) - rank([list(t) for t in zip(*cols)], len(cols))
        print(f"n={n} w={w}: T^w closing dim conserving={cons} (3(n-1)={3*(n-1)}), with removal={rem}")

# ---- level count of 1.5: rho constant, t = 1/2, closing (T^{1/2}) and pi at rest; dimension
for n in range(3, 7):
    places, idx, links = tri(n)
    w = Fr(1, 2)
    Lam = Tw(n, places, w)
    K = nullspace(Lam, len(places))
    pi = [Fr(1, 2) if i == j else Fr(1) for (i, j) in places]
    cols = []
    for (x, y) in links:
        dl = [Lam[a][idx[y]] - Lam[a][idx[x]] for a in range(n)]
        col = [dl[a] * kv[idx[x]] for a in range(n) for kv in K]
        rest = [Fr(0)] * len(places)       # (Q pi) as linear in this rate
        rest[idx[y]] += pi[idx[x]]; rest[idx[x]] -= pi[idx[x]]
        cols.append(col + rest)
    d = len(links) - rank([list(t) for t in zip(*cols)], len(links))
    # a non-negative member: p_k = q_{k+1} = 1, theta = 0, is pi at rest?
    p = [Fr(1)] * (n - 1) + [Fr(0)]; q = [Fr(0)] + [Fr(1)] * (n - 1)
    r = thm1_rates(n, links, p, q, [Fr(0)] * (n - 1), w)
    Q = Qmat(places, idx, links, r)
    atrest = all(sum(Q[a][b] * pi[b] for b in range(len(places))) == 0 for a in range(len(places)))
    print(f"n={n} flat count rho=1, t=1/2: closing media keeping it at rest, dim={d} (n-1={n-1});"
          f" the all-ones fold (half cells) keeps it at rest: {atrest}")

# ---- theta_0 at n = 2, whole cells, all rates one, even split
places, idx, links = tri(2)
r = [Fr(1)] * len(links)
w = Fr(1, 2)
p0 = w * 1; q1 = (1 - w) * 1
th0 = (1 - q1) / (1 - w)
print(f"n=2 whole cells all ones: p_0={p0}, q_1={q1}, theta_0 from r((1,0)->(0,0))=1: {th0}; "
      f"check r((1,0)->(1,1)) = p_0 + w theta_0 = {p0 + w * th0}")
Lam = Tw(2, places, w); K = nullspace(Lam, 3)
Q = Qmat(places, idx, links, r)
LQ = matmul(Lam, Q)
print("   and that medium is a state:", all(sum(LQ[a][t] * kv[t] for t in range(3)) == 0 for a in range(2) for kv in K))
