"""S1, S4, S5: exact closing spaces vs the stated families (tracker #226 blind review)."""
import sys, random
from fractions import Fraction as F
from lib import *

def fam_S1(n, w, p, q, th):
    """p[0..n-2], q[1..n-1] (dict), th[0..n-2]. Returns dict of rates per S1 (a)-(d)."""
    w = F(w); r = {}
    for (i, j) in places(n):
        x = (i, j)
        for y in moves(x, n):
            if i == j:
                k = i
                if y == (k + 1, k): r[('r', x, y)] = p[k] / w
                elif y == (k, k - 1): r[('r', x, y)] = q[k] / (1 - w)
                else: raise Exception(('surface move', x, y))
            else:
                if y == (i + 1, j): val = p[i]
                elif y == (i, j - 1): val = q[j]
                elif i >= j + 2 and y == (i - 1, j): val = q[i]
                elif i >= j + 2 and y == (i, j + 1): val = p[j]
                elif i == j + 1 and y == (j, j): val = q[j + 1] + (1 - w) * th[j]
                elif i == j + 1 and y == (j + 1, j + 1): val = p[j] + w * th[j]
                else: raise Exception(('unassigned', x, y))
                r[('r', x, y)] = val
    return r

def S1_check(n, w):
    U = unknowns(n, removal=False)
    Lam = read_T(n, w)
    sol = closing_space(n, Lam, U)
    # family basis
    fam = []
    names = [('p', k) for k in range(n - 1)] + [('q', k) for k in range(1, n)] + [('th', k) for k in range(n - 1)]
    for nm in names:
        p = {k: F(0) for k in range(n)}; q = {k: F(0) for k in range(n + 1)}; th = {k: F(0) for k in range(n)}
        {'p': p, 'q': q, 'th': th}[nm[0]][nm[1]] = F(1)
        r = fam_S1(n, w, p, q, th)
        fam.append([r.get(u, F(0)) for u in U])
    famrank = rank(fam)
    eq = same_space(sol, fam)
    # law check on a random member
    rng = random.Random(n * 100 + int(w * 97))
    p = {k: rand_frac(rng) for k in range(n)}; q = {k: rand_frac(rng) for k in range(n + 1)}
    th = {k: rand_frac(rng, -5, 5) for k in range(n)}
    p[n - 1] = F(0); q[0] = F(0)
    r = fam_S1(n, w, p, q, th)
    A = generator(n, r)
    M, ok = law_matrix(Lam, A)
    Mst = [[F(0)] * n for _ in range(n)]
    for k in range(n):
        if k - 1 >= 0: Mst[k][k - 1] = p[k - 1]
        if k + 1 <= n - 1: Mst[k][k + 1] = q[k + 1]
        Mst[k][k] = -(p[k] + q[k])
    return dict(n=n, w=w, sol_dim=len(sol), fam_rank=famrank, claimed=3 * (n - 1),
                same_space=eq, law_closes=ok, law_matches=(M == Mst))

def fam_S4(n, P, Q, k0, th):
    r = {}
    for (i, j) in places(n):
        x = (i, j)
        for y in moves(x, n):
            if y == (i + 1, j): v = P[i + 1]
            elif y == (i, j - 1): v = Q[j]
            elif i >= j + 2 and y == (i - 1, j): v = Q[i + 1]
            elif i >= j + 2 and y == (i, j + 1): v = P[j]
            elif i == j + 1 and y == (j, j): v = Q[j + 2] + th[j]
            elif i == j + 1 and y == (j + 1, j + 1): v = P[j] + th[j]
            else: raise Exception(('unassigned', x, y))
            r[('r', x, y)] = v
        if i >= j + 2: r[('k', x)] = k0
        elif i == j + 1: r[('k', x)] = k0 - th[j]
        else: r[('k', x)] = k0 + P[j] + Q[j + 1]
    return r

def S4_check(n):
    U = unknowns(n, removal=True)
    Lam = read_S(n)
    sol = closing_space(n, Lam, U)
    names = [('P', k) for k in range(n)] + [('Q', k) for k in range(1, n + 1)] + [('k0', 0)] + [('th', k) for k in range(n - 1)]
    fam = []
    for nm in names:
        P = {k: F(0) for k in range(n + 1)}; Q = {k: F(0) for k in range(n + 2)}; th = {k: F(0) for k in range(n)}
        k0 = F(0)
        if nm[0] == 'k0': k0 = F(1)
        else: {'P': P, 'Q': Q, 'th': th}[nm[0]][nm[1]] = F(1)
        r = fam_S4(n, P, Q, k0, th)
        fam.append([r.get(u, F(0)) for u in U])
    famrank = rank(fam)
    eq = same_space(sol, fam)
    rng = random.Random(n)
    P = {k: rand_frac(rng, -5, 5) for k in range(n + 1)}; Q = {k: rand_frac(rng, -5, 5) for k in range(n + 2)}
    th = {k: rand_frac(rng, -5, 5) for k in range(n)}; k0 = rand_frac(rng)
    r = fam_S4(n, P, Q, k0, th)
    A = generator(n, r)
    M, ok = law_matrix(Lam, A)
    Mst = [[F(0)] * n for _ in range(n)]
    for a in range(n):
        if a - 1 >= 0: Mst[a][a - 1] += P[a]
        Mst[a][a] -= P[a]
        if a + 1 <= n - 1: Mst[a][a + 1] += Q[a + 1]
        Mst[a][a] -= Q[a + 1]
        Mst[a][a] -= k0
    # conserving subspace of the exact solution space: kappa = 0
    kidx = [a for a, u in enumerate(U) if u[0] == 'k']
    # solution space basis sol (rows); find combos with kappa coords zero
    Ck = [[s[a] for s in sol] for a in kidx]  # rows: kappa coord as function of coeffs
    coef = nullspace(Ck) if Ck else []
    cons = [[sum((c * s[a] for c, s in zip(cc, sol)), F(0)) for a in range(len(U))] for cc in coef]
    ridx = [a for a, u in enumerate(U) if u[0] == 'r']
    return dict(n=n, sol_dim=len(sol), fam_rank=famrank, claimed=(3 * n if n >= 3 else 5),
                same_space=eq, law_closes=ok, law_matches=(M == Mst), cons_dim=len(cons)), cons, ridx, U

def S5_check(n, which='ac'):
    U = unknowns(n, removal=True)
    Lam = read_ac(n) if which == 'ac' else read_dn(n)
    sol = closing_space(n, Lam, U)
    # stated family
    fam = []
    def basis_vec(d):
        return [d.get(u, F(0)) for u in U]
    for a, u in enumerate(U):
        if u[0] == 'r':
            _, x, y = u
            changes_down = (x[1] == y[1]) if which == 'ac' else (x[0] == y[0])
            if changes_down:
                fam.append(basis_vec({u: F(1)}))
    if which == 'ac':
        for j in range(1, n):
            fam.append(basis_vec({('r', (i, j), (i, j - 1)): F(1) for i in range(j, n)}))
        for j in range(n):
            fam.append(basis_vec({('k', (i, j)): F(1) for i in range(j, n)}))
    else:
        for i in range(n - 1):
            fam.append(basis_vec({('r', (i, j), (i + 1, j)): F(1) for j in range(i + 1)}))
        for i in range(n):
            fam.append(basis_vec({('k', (i, j)): F(1) for j in range(i + 1)}))
    eq = same_space(sol, fam)
    # conserving dim
    kidx = [a for a, u in enumerate(U) if u[0] == 'k']
    Ck = [[s[a] for s in sol] for a in kidx]
    cons_dim = len(nullspace(Ck))
    # law check
    rng = random.Random(7 + n)
    qh = {j: rand_frac(rng) for j in range(n + 1)}; kh = {j: rand_frac(rng) for j in range(n)}
    qh[0] = F(0); qh[n] = F(0)
    vals = {}
    for u in U:
        if u[0] == 'r':
            _, x, y = u
            if which == 'ac':
                if x[1] == y[1]: vals[u] = rand_frac(rng)
                elif y[1] == x[1] - 1: vals[u] = qh[x[1]]
            else:
                if x[0] == y[0]: vals[u] = rand_frac(rng)
                elif y[0] == x[0] + 1: vals[u] = qh[x[0] + 1]  # rate of increase from band i, indexed i+1 here
        else:
            vals[u] = kh[u[1][1] if which == 'ac' else u[1][0]]
    A = generator(n, vals)
    M, ok = law_matrix(Lam, A)
    Mst = [[F(0)] * n for _ in range(n)]
    if which == 'ac':
        for k in range(n):
            if k + 1 < n: Mst[k][k + 1] = qh[k + 1]
            Mst[k][k] = -(qh[k] + kh[k])
    return dict(n=n, which=which, sol_dim=len(sol), fam_rank=rank(fam), same_space=eq,
                cons_dim=cons_dim, claimed_cons=n * n - 1, law_closes=ok,
                law_matches=(M == Mst) if which == 'ac' else None)

if __name__ == '__main__':
    nmax = int(sys.argv[1]) if len(sys.argv) > 1 else 6
    for n in range(2, nmax + 1):
        for w in [F(1, 2), F(1, 3), F(3, 4), F(1, 7), F(9, 10)]:
            print('S1', S1_check(n, w))
    for n in range(2, nmax + 1):
        res, cons, ridx, U = S4_check(n)
        print('S4', res)
    for n in range(2, nmax + 1):
        print('S5', S5_check(n, 'ac'))
        print('S5', S5_check(n, 'dn'))
