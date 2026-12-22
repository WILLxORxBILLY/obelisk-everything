# tracker #226. Theorem 13 (S16) and corollaries (a), (b), (d), (e), checked with the reviewer's own
# exact code, written from STATEMENTS.md (not the owner's check_trade_and_answer.py).
import random, sys
from fractions import Fraction as Fr
import numpy as np
from scipy.optimize import linprog
from closing import closing_space, board, count_D, count_E, count_F
from xla import rank, nullspace, rref

R = random.Random(226)
def rq(lo=1, hi=9, den=4):
    return Fr(R.randint(lo, hi), R.randint(1, den))

# ---------------- the records' lattice ----------------
def lattice(n):
    cells = [(i, j) for i in range(n) for j in range(i + 1)]
    S = set(cells)
    moves = []
    for (i, j) in cells:
        for y in ((i + 1, j), (i - 1, j), (i, j + 1), (i, j - 1)):
            if y in S:
                moves.append(((i, j), y))
    return cells, moves

def land_T(n, w):
    return {(i, j): [Fr(w) * (k == i) + (1 - Fr(w)) * (k == j) for k in range(n)] for i in range(n) for j in range(i + 1)}

def land_S(n):
    return {(i, j): [Fr(int(j <= k <= i)) for k in range(n)] for i in range(n) for j in range(i + 1)}

def Kmul(lam, e, n):
    return [sum((lam[x][k] * e[x] for x in e), Fr(0)) for k in range(n)]

def kernel_basis(lam, cells, m):
    rows = [[lam[c][a] for c in cells] for a in range(m)]
    return nullspace(rows, len(cells))

def rhs(e, rates_fn, kappa, f, lam, m):
    """right side Q(Ke) e + f(e, Ke); rates_fn(y) -> dict move -> rate; kappa: dict (trade removal); f(x,u,y)."""
    y = Kmul(lam, e, m)
    rates = rates_fn(y)
    d = {x: Fr(0) for x in e}
    for (x, z), r in rates.items():
        d[z] += r * e[x]; d[x] -= r * e[x]
    for x in e:
        d[x] += -kappa.get(x, 0) * e[x] + f(x, e[x], y)
    return d

def closed_test(cells, lam, m, rates_fn, kappa, f, trials=6):
    """exact test of closure: K(rhs) equal at e and at e + (kernel vector), random rational e."""
    N = kernel_basis(lam, cells, m)
    for _ in range(trials):
        e = {c: rq(-9, 9, 5) for c in cells}
        coef = [rq(-5, 5, 3) for _ in N]
        e2 = {c: e[c] + sum((a * v[t] for a, v in zip(coef, N)), Fr(0)) for t, c in enumerate(cells)}
        a = Kmul(lam, rhs(e, rates_fn, kappa, f, lam, m), m)
        b = Kmul(lam, rhs(e2, rates_fn, kappa, f, lam, m), m)
        if a != b:
            return False
    return True

def g_nonlin(x, y, seed):
    # an answer's free part, not linear in the reading
    c1, c2, c3 = seed[x]
    return c1 * y[0] * y[0] + c2 * y[-1] * y[0] * y[-1] + c3

# ---------- validation of closing.py against S1, S1b, S4 dimensions ----------
def validate():
    out = []
    for n in range(2, 7):
        cells, moves = lattice(n)
        B, L = closing_space(cells, moves, land_T(n, Fr(1, 2)), False)
        B2, L2 = closing_space(cells, moves, land_T(n, Fr(1, 3)), True)
        B3, L3 = closing_space(cells, moves, land_S(n), True)
        out.append((n, rank(B, len(L)), rank(B2, len(L2)), rank(B3, len(L3))))
    return out

# ---------- corollary (a): flat Shadow ----------
def shadow_trade(n, P, Q, th):
    """Theorem 2 rates (kappa of the trade separate). P[0..n-1], Q[1..n], th[0..n-2]."""
    def rates(y):
        s = (y[0] * y[0]) / 7  # rates may depend on the reading: scale every P and Q by (1 + s)? no: add s to P_1 only
        Pp = dict(P); Pp[1] = P[1] + s if 1 in P else None
        r = {}
        for i in range(n):
            for j in range(i + 1):
                x = (i, j)
                if i + 1 <= n - 1: r[(x, (i + 1, j))] = Pp[i + 1]
                if j >= 1: r[(x, (i, j - 1))] = Q[j]
                if i >= j + 2:
                    r[(x, (i - 1, j))] = Q[i + 1]; r[(x, (i, j + 1))] = Pp[j]
                elif i == j + 1:
                    r[(x, (j, j))] = Q[j + 2] + th[j]; r[(x, (j + 1, j + 1))] = Pp[j] + th[j]
        return r, Pp
    return rates

def cor_a(n):
    cells, moves = lattice(n); lam = land_S(n)
    P = {a: rq() for a in range(n)}; Q = {a: rq() for a in range(1, n + 1)}
    seed = {x: (rq(-3, 3), rq(-3, 3), rq(-3, 3)) for x in cells}
    res = {}
    for label, th in (('theta=0', {j: Fr(0) for j in range(n - 1)}), ('theta random', {j: rq(-3, 3) for j in range(n - 1)})):
        k0 = rq(0, 5)
        tr = shadow_trade(n, P, Q, th)
        def tau_of(y, which='right'):
            _, Pp = tr(y)
            t = {}
            for (i, j) in cells:
                if i >= j + 2: t[(i, j)] = k0
                elif i == j + 1: t[(i, j)] = k0 - th[j]
                else: t[(i, j)] = k0 + Pp[j] + Q[j + 1] if which == 'right' else k0
            return t
        for which in ('right', 'one pace', 'wrong sign'):
            def f(x, u, y, which=which):
                t = tau_of(y, 'right')
                if which == 'one pace': t = {c: k0 for c in cells}
                if which == 'wrong sign':
                    _, Pp = tr(y); i, j = x
                    if i == j: t = dict(t); t[x] = k0 - Pp[j] - Q[j + 1]
                return g_nonlin(x, y, seed) - t[x] * u
            res[(label, which)] = closed_test(cells, lam, n, lambda y: tr(y)[0], {}, f)
        # curved answer at one place
        def fc(x, u, y):
            t = tau_of(y)
            return g_nonlin(x, y, seed) - t[x] * u + (u * u if x == (n - 1, 0) else 0)
        res[(label, 'curved at one place')] = closed_test(cells, lam, n, lambda y: tr(y)[0], {}, fc)
    # the closed law, theta = 0
    th = {j: Fr(0) for j in range(n - 1)}; k0 = rq(0, 5); tr = shadow_trade(n, P, Q, th)
    def f0(x, u, y):
        _, Pp = tr(y); i, j = x
        t = k0 + (Pp[j] + Q[j + 1] if i == j else 0)
        return g_nonlin(x, y, seed) - t * u
    ok = True
    for _ in range(4):
        e = {c: rq(-9, 9, 5) for c in cells}
        y = Kmul(lam, e, n); _, Pp = tr(y)
        lhs = Kmul(lam, rhs(e, lambda yy: tr(yy)[0], {}, f0, lam, n), n)
        G = [sum((g_nonlin(x, y, seed) * lam[x][a] for x in cells), Fr(0)) for a in range(n)]
        Sx = lambda a: y[a] if 0 <= a < n else Fr(0)
        law = [Pp[a] * (Sx(a - 1) - Sx(a)) + Q[a + 1] * (Sx(a + 1) - Sx(a)) - k0 * Sx(a) + G[a] for a in range(n)]
        ok &= (lhs == law)
    res['closed law as stated (theta=0)'] = ok
    return res

# ---------- corollary (b): Two points ----------
def tp_trade(n, w, p, q, th, pdep=True):
    w = Fr(w)
    def rates(y):
        pp = dict(p)
        if pdep: pp[0] = p[0] + (y[0] * y[0]) / 5
        r = {}
        for i in range(n):
            for j in range(i + 1):
                x = (i, j)
                if i == j:
                    if i + 1 <= n - 1: r[(x, (i + 1, i))] = pp[i] / w
                    if i >= 1: r[(x, (i, i - 1))] = q[i] / (1 - w)
                else:
                    if i + 1 <= n - 1: r[(x, (i + 1, j))] = pp[i]
                    if j >= 1: r[(x, (i, j - 1))] = q[j]
                    if i >= j + 2:
                        r[(x, (i - 1, j))] = q[i]; r[(x, (i, j + 1))] = pp[j]
                    else:
                        r[(x, (j, j))] = q[j + 1] + (1 - w) * th[j]; r[(x, (j + 1, j + 1))] = pp[j] + w * th[j]
        return r
    return rates

def cor_b(n, w):
    cells, moves = lattice(n); lam = land_T(n, w)
    p = {k: rq() for k in range(n - 1)}; q = {k: rq() for k in range(1, n)}; th = {j: rq(-2, 2) for j in range(n - 1)}
    seed = {x: (rq(-3, 3), rq(-3, 3), rq(-3, 3)) for x in cells}
    tr = tp_trade(n, w, p, q, th)
    tau = rq(0, 5)
    one = closed_test(cells, lam, n, tr, {}, lambda x, u, y: g_nonlin(x, y, seed) - tau * u)
    odd = {}
    for x0 in [(n - 1, 0), (n - 1, n - 1), (1, 0)]:
        odd[x0] = closed_test(cells, lam, n, tr, {}, lambda x, u, y, x0=x0: g_nonlin(x, y, seed) - (tau + (1 if x == x0 else 0)) * u)
    # trade with its own removal kappa, tau chosen so that kappa + tau is constant
    kap = {x: rq(0, 4) for x in cells}; c0 = Fr(5)
    comp = closed_test(cells, lam, n, tr, kap, lambda x, u, y: g_nonlin(x, y, seed) - (c0 - kap[x]) * u)
    return one, odd, comp

# ---------- corollary (d): components of D, E, F taken as landings ----------
def components(cells, lam, m):
    # matroid components from fundamental circuits of a greedy basis
    basis = []
    for c in cells:
        if rank([lam[b] for b in basis] + [lam[c]], m) > len(basis):
            basis.append(c)
    parent = {c: c for c in cells}
    def find(a):
        while parent[a] != a: a = parent[a]
        return a
    def union(a, b): parent[find(a)] = find(b)
    for c in cells:
        if c in basis: continue
        # fundamental circuit: solve lam[c] = sum beta_b lam[b]
        rows = [[lam[b][a] for b in basis] + [lam[c][a]] for a in range(m)]
        Rr, piv = rref(rows, len(basis) + 1)
        sol = {basis[pc]: Rr[i][-1] for i, pc in enumerate(piv)}
        circ = [b for b, v in sol.items() if v != 0]
        if not circ:  # loop (lam[c] = 0)
            continue
        for b in circ: union(c, b)
    comps = {}
    for c in cells: comps.setdefault(find(c), []).append(c)
    out = []
    for C in comps.values():
        nul = len(C) - rank([lam[c] for c in C], m)
        out.append((C, nul))
    return out

def cor_d(n):
    cells, moves = board(n)
    res = {}
    seed = {x: (rq(-3, 3), rq(-3, 3), rq(-3, 3)) for x in cells}
    def side(c): return 'S' if c[0] == c[1] else ('O' if c[0] > c[1] else 'I')
    for name, cnt in (('D', count_D), ('E', count_E), ('F', count_F)):
        lam = cnt(n); m = len(lam[(0, 0)])
        comps = components(cells, lam, m)
        desc = sorted(((len(C), nul, ''.join(sorted(set(side(c) for c in C)))) for C, nul in comps), reverse=True)
        tO, tI = Fr(2), Fr(7)
        def pace(x):
            s = side(x)
            if s == 'O': return tO
            if s == 'I': return tI
            # surface: E reads it by itself (own pace); F lands it on the outside's tally; D on both
            return {'E': Fr(11), 'F': tO, 'D': tO}[name]
        two = closed_test(cells, lam, m, lambda y: {}, {}, lambda x, u, y: g_nonlin(x, y, seed) - pace(x) * u)
        res[name] = (desc, two)
    return res

# ---------- corollary (e): round the axis ----------
def cor_e(n, rho, t):
    cells, moves = lattice(n); lam = land_T(n, Fr(1, 2))
    B, labels = closing_space(cells, moves, lam, True)   # trade rates + removal (= the paces tau)
    pi = {(i, j): (Fr(rho(i)) if i > j else Fr(t) * Fr(rho(i))) for (i, j) in cells}
    U = len(labels); li = {l: u for u, l in enumerate(labels)}
    # trade keeps the total and keeps pi at rest: (Q pi)(x) = 0, rates only
    rows = []
    for x in cells:
        row = [Fr(0)] * U
        for (a, b) in moves:
            if b == x: row[li[('r', a, b)]] += pi[a]
            if a == x: row[li[('r', a, b)]] -= pi[x]
        rows.append(row)
    # parameters alpha: member = sum alpha_i B_i; impose rows . member = 0
    Mrows = [[sum((r[u] * b[u] for u in range(U)), Fr(0)) for b in B] for r in rows]
    A = nullspace(Mrows, len(B))
    members = [[sum((a[i] * B[i][u] for i in range(len(B))), Fr(0)) for u in range(U)] for a in A]
    rate_u = [u for u, l in enumerate(labels) if l[0] == 'r']
    Rm = [[mem[u] for mem in members] for u in rate_u]  # rates as functions of params
    dimV = len(members)
    if dimV == 0 or rank(Rm, dimV) == 0:
        return 'no trade at all in the space', dimV
    # Stiemke: w > 0 with w^T Rm = 0  <=> no params with rates >= 0, not all zero
    Lft = nullspace([[Rm[u][i] for u in range(len(rate_u))] for i in range(dimV)], len(rate_u))
    if Lft:
        Lf = np.array([[float(v) for v in vec] for vec in Lft])  # k x nrates
        k = Lf.shape[0]
        res = linprog(np.zeros(k), A_ub=-Lf.T, b_ub=-np.ones(len(rate_u)), bounds=[(None, None)] * k, method='highs')
        if res.status == 0:
            beta = [Fr(v).limit_denominator(10**6) for v in res.x]
            w = [sum((b * Lft[i][u] for i, b in enumerate(beta)), Fr(0)) for u in range(len(rate_u))]
            if all(v > 0 for v in w):
                return 'trade forced to zero (exact strictly positive certificate)', dimV
    # otherwise exhibit a non-zero admissible trade
    Rf = np.array([[float(v) for v in row] for row in Rm])
    res = linprog(-np.ones(len(rate_u)) @ Rf, A_ub=np.vstack([-Rf, np.ones(len(rate_u)) @ Rf]),
                  b_ub=np.concatenate([np.zeros(len(rate_u)), [1.0]]), bounds=[(None, None)] * dimV, method='highs')
    if res.status != 0:
        return 'LP failed', dimV
    vals = Rf @ res.x
    Z = [u for u in range(len(rate_u)) if abs(vals[u]) < 1e-9]
    Pz = [u for u in range(len(rate_u)) if vals[u] > 1e-9]
    sub = nullspace([Rm[u] for u in Z], dimV) if Z else [[Fr(int(i == j)) for i in range(dimV)] for j in range(dimV)]
    Sb = np.array([[float(v) for v in s] for s in sub])  # s x dimV
    G = Rf[Pz] @ Sb.T
    # maximise margin
    nvar = len(sub) + 1
    c = np.zeros(nvar); c[-1] = -1
    Aub = np.hstack([-G, np.ones((len(Pz), 1))]); bub = np.zeros(len(Pz))
    res2 = linprog(c, A_ub=Aub, b_ub=bub, bounds=[(-10, 10)] * len(sub) + [(None, 1)], method='highs')
    gam = [Fr(v).limit_denominator(10**4) for v in res2.x[:-1]]
    alpha = [sum((gm * sub[s][i] for s, gm in enumerate(gam)), Fr(0)) for i in range(dimV)]
    rates = [sum((Rm[u][i] * alpha[i] for i in range(dimV)), Fr(0)) for u in range(len(rate_u))]
    mem = [sum((alpha[i] * members[i][u] for i in range(dimV)), Fr(0)) for u in range(U)]
    taus = sorted(set(mem[li[('k', c)]] for c in cells))
    ok = all(r >= 0 for r in rates) and any(r > 0 for r in rates)
    return (f"non-zero admissible trade exists (exact: rates >= 0 {all(r >= 0 for r in rates)}, "
            f"{sum(r > 0 for r in rates)} positive rates; distinct paces {len(taus)}: {[str(v) for v in taus][:6]})" if ok
            else 'could not make exact'), dimV

if __name__ == '__main__':
    print("validation of closing.py on the records' lattice (n, dim T^1/2 conserving, dim T^1/3 with removal, dim Shadow with removal):")
    for row in validate():
        print("  ", row, " expected", (row[0], 3 * (row[0] - 1), {2: 5, 3: 9, 4: 12, 5: 14}.get(row[0], 3 * (row[0] - 1) + 1), 3 * row[0] if row[0] >= 3 else 5))
    for n in (3, 4, 5, 6):
        print(f"(a) n={n}:", cor_a(n), flush=True)
    for n in (3, 4, 5, 6):
        for w in (Fr(1, 2), Fr(1, 3)):
            one, odd, comp = cor_b(n, w)
            print(f"(b) n={n} w={w}: one pace closes {one}; one place with a second pace closes {odd}; trade with removal kappa and kappa+tau constant closes {comp}", flush=True)
    for n in (5,):
        for k, v in cor_d(n).items():
            print(f"(d) n={n} count {k}: components (size, nullity, sides) {v[0]}; two paces (outside 2, inside 7, surface as stated) closed: {v[1]}", flush=True)
    for n in (3, 4, 5, 6):
        for rho, t, lab in ((lambda i: 2 * i + 1, Fr(1, 2), 'rho=2i+1,t=1/2'), (lambda i: (i + 1) ** 2, Fr(1, 3), 'rho=(i+1)^2,t=1/3')):
            print(f"(e) n={n} {lab}:", cor_e(n, rho, t), flush=True)
