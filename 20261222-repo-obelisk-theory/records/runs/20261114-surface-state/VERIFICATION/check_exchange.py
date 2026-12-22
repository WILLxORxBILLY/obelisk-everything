"""Class 1 (neighbouring places exchange): statements S1 to S6 and S11, exactly.  tracker #226.

Agent-written 2026-11-14.  Candidate mathematics about stated encodings; adopts nothing.

For each reading the condition "the reading is a state" is linear in the rates of the medium.
The script solves it exactly, for every n in range, and compares the solution space with the
family the statement gives: same dimension and same space.  It then checks the stated law of the
reading, the consequences, and a set of planted errors, each of which must make its check fail.

Run:  python -B check_exchange.py [nmax]      (nmax defaults to 7; exit code 0 only if all pass)
"""
import random
import sys
from fractions import Fraction as F

import numpy as np
from scipy.optimize import linprog

from exact import nullspace, rank, matvec, same_span
from lattice import (places, variables, generator, medium, two_points, flat_shadow, down, across,
                     is_state, law_matrix, closing_space, hidden_for_ever, Tally)

NMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 7
random.seed(20261114)


def rnd():
    return F(random.randint(1, 9), random.randint(1, 9))


# ---------------------------------------------------------------- families (as generator vectors)

def family_two_points(n, w, error=None):
    """S1: p_k (k=0..n-2), q_k (k=1..n-1), theta_j (j=0..n-2).  `error` plants a mistake."""
    V = variables(n, False)
    surf_up = F(1) / w if error != 'whole_cells' else F(1)
    surf_dn = F(1) / (1 - w) if error != 'whole_cells' else F(1)
    th_dn = (1 - w) if error != 'contact_sign' else -(1 - w)
    gens = []
    for k in range(n - 1):                                   # p_k
        def f(v, k=k):
            _, (i, j), lab, _ = v
            if lab == 'i+' and i == k:
                return surf_up if i == j else 1
            if lab == 'j+' and j == k:
                return 1
            return 0
        gens.append([F(f(v)) for v in V])
    for k in range(1, n):                                    # q_k
        def f(v, k=k):
            _, (i, j), lab, _ = v
            if lab == 'i-' and i == k:
                return 1
            if lab == 'j-' and j == k:
                return surf_dn if i == j else 1
            return 0
        gens.append([F(f(v)) for v in V])
    for t in range(n - 1):                                   # theta_t at the place (t+1, t)
        def f(v, t=t):
            _, (i, j), lab, _ = v
            if (i, j) != (t + 1, t):
                return 0
            return th_dn if lab == 'i-' else (w if lab == 'j+' else 0)
        gens.append([F(f(v)) for v in V])
    return V, gens


def family_flat_shadow(n, error=None):
    """S4: P_c (c=0..n-1), Q_c (c=1..n), kappa0, theta_a (a=0..n-2); removal allowed."""
    V = variables(n, True)
    sh = 0 if error == 'no_shift' else 1                     # the down cell uses the profile shifted by one
    gens = []
    for c in range(n):                                       # P_c
        def f(v, c=c):
            kind, (i, j), lab, _ = v
            if kind == 'r':
                if lab == 'i+' and i + sh == c:
                    return 1
                if lab == 'j+' and j == c:
                    return 1
                return 0
            return 1 if (i == j and j == c) else 0           # removal of the one-band place (c, c)
        gens.append([F(f(v)) for v in V])
    for c in range(1, n + 1):                                # Q_c
        def f(v, c=c):
            kind, (i, j), lab, _ = v
            if kind == 'r':
                if lab == 'i-' and i + sh == c:
                    return 1
                if lab == 'j-' and j == c:
                    return 1
                return 0
            if error == 'removal_half':
                return 0
            return 1 if (i == j and j + 1 == c) else 0
        gens.append([F(f(v)) for v in V])
    gens.append([F(1 if v[0] == 'k' else 0) for v in V])     # kappa0
    for t in range(n - 1):                                   # theta_t at the place (t+1, t)
        def f(v, t=t):
            kind, (i, j), lab, _ = v
            if (i, j) != (t + 1, t):
                return 0
            if kind == 'r':
                return 1 if lab in ('i-', 'j+') else 0
            return 1 if error == 'theta_sign' else -1
        gens.append([F(f(v)) for v in V])
    return V, gens


def family_across(n, error=None):
    """S5 (conserving): every rate on a link that changes the down cell is free; the across cell
    never increases; its rate of decrease depends on j only."""
    V = variables(n, False)
    gens = []
    for t, v in enumerate(V):
        if v[2] in ('i+', 'i-') or (error == 'allow_up' and v[2] == 'j+'):
            g = [F(0)] * len(V)
            g[t] = F(1)
            gens.append(g)
    for k in range(1, n):
        gens.append([F(1 if (v[2] == 'j-' and v[1][1] == k) else 0) for v in V])
    return V, gens


# ---------------------------------------------------------------- exact sign certificates

def nonneg_members(basis, nv):
    """Does span(basis) contain a non-zero vector with every entry >= 0?  Decided exactly.

    Returns ('none', u) with an exact strictly positive u orthogonal to the span (so that a
    non-negative member v has u.v = 0 and hence v = 0), or ('some', v) with an exact non-negative
    non-zero member, or ('undecided', None).
    """
    if not basis:
        return 'none', [F(1)] * nv
    B = np.array([[float(x) for x in b] for b in basis]).T          # nv x d
    d = B.shape[1]
    res = linprog(-B.sum(axis=0), A_ub=np.vstack([-B, B.sum(axis=0)[None, :]]),
                  b_ub=np.concatenate([np.zeros(nv), [1.0]]), bounds=[(None, None)] * d, method='highs')
    if res.success and -res.fun > 1e-7:
        c = [F(float(x)).limit_denominator(10 ** 6) for x in res.x]
        v = [sum(c[b] * basis[b][k] for b in range(d)) for k in range(nv)]
        m = min(v)
        if m < 0:                                                   # push back inside, exactly, if possible
            return 'undecided', None
        return ('some', v) if any(x > 0 for x in v) else ('undecided', None)
    N = nullspace(basis, nv)                                        # exact basis of the orthogonal complement
    if not N:
        return 'undecided', None
    Nf = np.array([[float(x) for x in r] for r in N]).T             # nv x q
    q = Nf.shape[1]
    # maximise s subject to (N y)_k >= s for all k, |y| <= 1
    cobj = np.zeros(q + 1); cobj[-1] = -1.0
    A = np.hstack([-Nf, np.ones((nv, 1))])
    res = linprog(cobj, A_ub=A, b_ub=np.zeros(nv), bounds=[(-1, 1)] * q + [(None, 1)], method='highs')
    if not res.success or res.x[-1] <= 1e-9:
        return 'undecided', None
    y = [F(float(x)).limit_denominator(10 ** 6) for x in res.x[:q]]
    u = [sum(y[i] * N[i][k] for i in range(q)) for k in range(nv)]
    if min(u) > 0 and all(sum(a * b for a, b in zip(u, bvec)) == 0 for bvec in basis):
        return 'none', u
    return 'undecided', None


def restrict(basis, rows, nv):
    """Exact basis of {v in span(basis) : rows . v = 0}."""
    if not basis:
        return []
    M = [[sum(r[k] * b[k] for k in range(nv) if r[k] != 0) for b in basis] for r in rows]
    C = nullspace(M, len(basis))
    return [[sum(c[b] * basis[b][k] for b in range(len(basis))) for k in range(nv)] for c in C]


def rest_rows(n, V, pi):
    """Rows over the rate variables saying that the pattern pi is at rest (Q pi = 0)."""
    P = places(n)
    cols = []
    for t in range(len(V)):
        unit = [F(0)] * len(V)
        unit[t] = F(1)
        cols.append(matvec(generator(n, V, unit), [pi[x] for x in P]))
    return [[cols[c][r] for c in range(len(V))] for r in range(len(P))]


def balance_rows(n, V, pi):
    """Rows saying pi is in detailed balance on every link."""
    idx = {(v[1], v[3]): t for t, v in enumerate(V) if v[0] == 'r'}
    rows = []
    for (x, y), t in idx.items():
        if x < y:
            row = [F(0)] * len(V)
            row[t] = pi[x]
            row[idx[(y, x)]] = -pi[y]
            rows.append(row)
    return rows


# ---------------------------------------------------------------- the checks

def fold_rate(n, p, q, w=F(1, 2), theta=None, surf=None):
    """The medium of S1 with given numbers (lists indexed by cell)."""
    th = theta or [F(0)] * n
    su, sd = (F(1) / w, F(1) / (1 - w)) if surf is None else surf

    def rate(x, lab):
        i, j = x
        if i == j:
            return su * p[i] if lab == 'i+' else sd * q[j]
        if lab == 'i+':
            return p[i]
        if lab == 'j-':
            return q[j]
        if i >= j + 2:
            return q[i] if lab == 'i-' else p[j]
        return q[j + 1] + (1 - w) * th[j] if lab == 'i-' else p[j] + w * th[j]
    return rate


def s1(T):
    print("S1  Two points: the closing media are exactly the stated family")
    for w in (F(1, 2), F(1, 3), F(3, 4)):
        for n in range(2, NMAX + 1):
            V, basis = closing_space(n, two_points(n, w), False)
            _, gens = family_two_points(n, w)
            T.check(f"S1 w={w} n={n}: solution space = family, dimension 3(n-1)",
                    same_span(basis, gens, len(V)) and len(basis) == 3 * (n - 1), f"dim {len(basis)}")
    for w in (F(1, 2), F(2, 5)):
        for n in range(2, min(NMAX, 6) + 1):
            p = [rnd() for _ in range(n - 1)] + [F(0)]
            q = [F(0)] + [rnd() for _ in range(n - 1)]
            th = [F(random.randint(-3, 3), 11) for _ in range(n - 1)]
            Q = medium(n, fold_rate(n, p, q, w, th))
            M = law_matrix(two_points(n, w), Q)
            ok = all(M[k][l] == (p[l] if l == k - 1 else q[l] if l == k + 1 else -(p[k] + q[k]) if l == k else 0)
                     for k in range(n) for l in range(n))
            T.check(f"S1 w={w} n={n}: the reading's law is the one-line law with rates p, q", ok)
    n, w = 5, F(1, 2)
    V, basis = closing_space(n, two_points(n, w), False)
    for err in ('whole_cells', 'contact_sign'):
        _, gens = family_two_points(n, w, err)
        T.planted(f"S1 family with {err}", same_span(basis, gens, len(V)))


def s1_removal(T):
    print("S1b Two points when removal is allowed: only a removal that is the same at every place")
    want = {2: 5, 3: 9, 4: 12, 5: 14}
    for n in range(2, NMAX + 1):
        for w in ((F(1, 2), F(1, 3)) if n <= 6 else (F(1, 2),)):
            V, basis = closing_space(n, two_points(n, w), True)
            Vc, gens_c = family_two_points(n, w)
            # lift the conserving family to the variables with removal, and add the uniform removal
            pos = {v: t for t, v in enumerate(V)}
            gens = []
            for g in gens_c:
                row = [F(0)] * len(V)
                for v, val in zip(Vc, g):
                    row[pos[v]] = val
                gens.append(row)
            gens.append([F(1 if v[0] == 'k' else 0) for v in V])
            if n >= 6:
                T.check(f"S1b w={w} n={n}: with removal allowed the closing media are the conserving family plus one uniform "
                        f"removal rate (dimension 3(n-1)+1)", same_span(basis, gens, len(V)) and len(basis) == 3 * (n - 1) + 1,
                        f"dim {len(basis)}")
            else:
                T.check(f"S1b w={w} n={n}: small lattice, extra solutions exist (dimension {want[n]}, of which 3(n-1)+1 = "
                        f"{3 * (n - 1) + 1} are the family)", len(basis) == want[n] and rank(basis + gens, len(V)) == len(basis),
                        f"dim {len(basis)}")
    # a removal confined to the surface row never closes Two points (n >= 6), even alongside the fold
    n = 6
    p = [rnd() for _ in range(n - 1)] + [F(0)]
    q = [F(0)] + [rnd() for _ in range(n - 1)]
    Q = medium(n, fold_rate(n, p, q), lambda x: F(1, 3) if x[0] == x[1] else F(0))
    T.check("S1b n=6: the fold with an added removal on the surface row only is NOT a state for Two points",
            not is_state(two_points(n), Q))
    Q = medium(n, fold_rate(n, p, q), lambda x: F(1, 3))
    T.check("S1b n=6: the fold with the same removal at every place IS a state for Two points", is_state(two_points(n), Q))
    T.planted("S1b with the claim 'Two points stays a state when the surface row alone removes' (n=6)",
              is_state(two_points(n), medium(n, fold_rate(n, p, q), lambda x: F(1, 3) if x[0] == x[1] else F(0))))


def s2_s3(T):
    print("S2  even split and half cells; S3  the 45 degree condition")

    def c072(n, pd, qd, pa, qa, al, be):
        def rate(x, lab):
            i, j = x
            if i == j:
                return al * pd[i] if lab == 'i+' else be * qa[j]
            return {'i+': pd[i], 'i-': qd[i], 'j+': pa[j], 'j-': qa[j]}[lab]
        return medium(n, rate)

    for n in range(3, min(NMAX, 6) + 1):
        pd = [rnd() for _ in range(n)]
        qd = [rnd() for _ in range(n)]
        bump = lambda v, k: [x + (F(1, 7) if t == k else 0) for t, x in enumerate(v)]
        cases = [("one profile, half cells, even split", pd, qd, 2, 2, F(1, 2), True),
                 ("one profile, whole cells, even split", pd, qd, 1, 1, F(1, 2), False),
                 ("one profile, whole cells, split 1/3", pd, qd, 1, 1, F(1, 3), False),
                 ("one profile, alpha=3, beta=3/2, split 1/3", pd, qd, 3, F(3, 2), F(1, 3), True),
                 ("one profile, alpha=3, beta=3/2, even split", pd, qd, 3, F(3, 2), F(1, 2), False),
                 ("one profile, half cells, split 1/3", pd, qd, 2, 2, F(1, 3), False),
                 ("across forward rates differ at one link", bump(pd, 1), qd, 2, 2, F(1, 2), False),
                 ("across back rates differ at one link", pd, bump(qd, 1), 2, 2, F(1, 2), False),
                 ("alpha slightly off", pd, qd, F(21, 10), 2, F(1, 2), False)]
        for name, pa, qa, al, be, w, expect in cases:
            got = is_state(two_points(n, w), c072(n, pd, qd, pa, qa, F(al), F(be)))
            T.check(f"S2 n={n}: {name}: state={expect}", got == expect)
        # whole cells: no split at all
        V = variables(n, False)
        ok = True
        for w in (F(1, 5), F(1, 3), F(1, 2), F(2, 3), F(4, 5)):
            ok &= not is_state(two_points(n, w), c072(n, pd, qd, pd, qd, F(1), F(1)))
        T.check(f"S2 n={n}: whole cells, five splits tried, none a state", ok)
        # detailed balance exactly when alpha == beta
        for al, be, expect in ((2, 2, True), (1, 1, True), (3, F(3, 2), False)):
            Q = c072(n, pd, qd, pd, qd, F(al), F(be))
            P = places(n)
            mu = [F(1)]
            for k in range(n - 1):
                mu.append(mu[-1] * pd[k] / qd[k + 1])
            pi = {x: (mu[x[0]] * mu[x[1]] if x[0] > x[1] else mu[x[0]] ** 2 / F(al)) for x in P}
            idx = {x: t for t, x in enumerate(P)}
            bal = all(pi[x] * Q[idx[y]][idx[x]] == pi[y] * Q[idx[x]][idx[y]] for x in P for y in P if x != y)
            # is there ANY positive pattern in detailed balance?  on a connected lattice it is unique up to scale
            T.check(f"S2 n={n}: alpha={al}, beta={be}: a positive pattern in detailed balance exists={expect}",
                    bal == expect)
    T.planted("S2 with the claim 'whole cells and the even split give a state' (n=4)",
              is_state(two_points(4), c072(4, [F(1)] * 4, [F(1)] * 4, [F(1)] * 4, [F(1)] * 4, F(1), F(1))))
    T.check("records' remark: whole cells, every rate one, n=2, even split IS a state (by a law of another form)",
            is_state(two_points(2), c072(2, [F(1)] * 2, [F(1)] * 2, [F(1)] * 2, [F(1)] * 2, F(1), F(1))))
    for n in range(2, min(NMAX, 6) + 1):
        one = [F(1)] * n
        ok = True
        for s, expect in ((F(1), True), (F(2), False), (F(1, 2), False), (F(99, 100), False)):
            ok &= (is_state(two_points(n), c072(n, one, one, [s] * n, [s] * n, F(2), F(2))) == expect)
        T.check(f"S3 n={n}: across rate s against down rate 1: a state exactly at s=1", ok)


def s4(T):
    print("S4  flat Shadow: the closing media are exactly the stated family; none conserves")
    for n in range(2, NMAX + 1):
        V, basis = closing_space(n, flat_shadow(n), True)
        _, gens = family_flat_shadow(n)
        want = 3 * n if n >= 3 else 5
        T.check(f"S4 n={n}: solution space = family, dimension {want}",
                same_span(basis, gens, len(V)) and len(basis) == want, f"dim {len(basis)}")
    for n in range(2, min(NMAX, 6) + 1):
        Pc = [rnd() for _ in range(n)]
        Qc = [None] + [rnd() for _ in range(n)]
        k0 = rnd()
        th = [F(random.randint(-3, 3), 11) for _ in range(n - 1)]

        def rate(x, lab):
            i, j = x
            if lab == 'i+':
                return Pc[i + 1]
            if lab == 'j-':
                return Qc[j]
            if i >= j + 2:
                return Qc[i + 1] if lab == 'i-' else Pc[j]
            return Qc[j + 2] + th[j] if lab == 'i-' else Pc[j] + th[j]

        def removal(x):
            i, j = x
            return k0 if i >= j + 2 else (k0 - th[j] if i == j + 1 else k0 + Pc[j] + Qc[j + 1])
        M = law_matrix(flat_shadow(n), medium(n, rate, removal))
        ok = all(M[a][l] == (Pc[a] if l == a - 1 else Qc[a + 1] if l == a + 1 else -(Pc[a] + Qc[a + 1] + k0) if l == a else 0)
                 for a in range(n) for l in range(n))
        T.check(f"S4 n={n}: the reading's law is dS_a/dt = P_a(S_(a-1)-S_a) + Q_(a+1)(S_(a+1)-S_a) - kappa0 S_a", ok)
    for n in range(2, NMAX + 1):
        V, basis = closing_space(n, flat_shadow(n), False)
        verdict, cert = nonneg_members(basis, len(V))
        T.check(f"S4(a) n={n}: no non-zero admissible conserving medium (real solution space has dimension {len(basis)}; "
                f"exact positive certificate)", verdict == 'none')
    n = 5
    V, basis = closing_space(n, flat_shadow(n), True)
    for err in ('no_shift', 'removal_half', 'theta_sign'):
        _, gens = family_flat_shadow(n, err)
        T.planted(f"S4 family with {err}", same_span(basis, gens, len(V)))
    V, basis = closing_space(4, two_points(4), False)
    T.planted("S4(a) certificate routine run on Two points (which does have admissible conserving media)",
              nonneg_members(basis, len(V))[0] == 'none')


def s5(T):
    print("S5  a single reading: the across cell may never increase")
    for n in range(2, NMAX + 1):
        V, basis = closing_space(n, across(n), False)
        _, gens = family_across(n)
        T.check(f"S5 n={n}: solution space = family, dimension n^2-1", same_span(basis, gens, len(V)) and len(basis) == n * n - 1,
                f"dim {len(basis)}")
    for n in range(2, min(NMAX, 6) + 1):
        V, basis = closing_space(n, across(n), True)
        ok = all(b[t] == 0 for b in basis for t, v in enumerate(V) if v[0] == 'r' and v[2] == 'j+')
        # removal and the rate of decrease depend on j only
        for b in basis:
            for t, v in enumerate(V):
                for t2, v2 in enumerate(V):
                    if v[0] == v2[0] == 'k' and v[1][1] == v2[1][1] and b[t] != b[t2]:
                        ok = False
                    if v[0] == v2[0] == 'r' and v[2] == v2[2] == 'j-' and v[1][1] == v2[1][1] and b[t] != b[t2]:
                        ok = False
        T.check(f"S5 n={n}: with removal allowed, still no increase of the across cell; removal and decrease depend on j only", ok)
        qh = [F(0)] + [rnd() for _ in range(n - 1)]
        kh = [rnd() for _ in range(n)]
        free = {}

        def rate(x, lab):
            if lab == 'j+':
                return 0
            if lab == 'j-':
                return qh[x[1]]
            return free.setdefault((x, lab), rnd())
        M = law_matrix(across(n), medium(n, rate, lambda x: kh[x[1]]))
        ok = all(M[k][l] == (qh[k + 1] if l == k + 1 else -(qh[k] + kh[k]) if l == k else 0) for k in range(n) for l in range(n))
        T.check(f"S5 n={n}: the reading's law is as stated", ok)
        # mirror statement for the down reading
        V, basis = closing_space(n, down(n), False)
        ok = all(b[t] == 0 for b in basis for t, v in enumerate(V) if v[2] == 'i-') and len(basis) == n * n - 1
        T.check(f"S5 n={n}: mirror statement for the down reading (the down cell never decreases)", ok)
    V, basis = closing_space(5, across(5), False)
    _, gens = family_across(5, 'allow_up')
    T.planted("S5 family allowing the across cell to increase", same_span(basis, gens, len(V)))


def s6(T):
    print("S6  round the axis: no admissible conserving medium both closes the even split and keeps a ring count at rest")
    counts = [("records' ring count, rho=2i+1, t=1/2", lambda i: F(2 * i + 1), F(1, 2)),
              ("rho=2i+1, whole surface cells t=1", lambda i: F(2 * i + 1), F(1)),
              ("rho=(i+1)^2, t=1/3", lambda i: F((i + 1) ** 2), F(1, 3)),
              ("rho=1+i/10, t=1/2", lambda i: 1 + F(i, 10), F(1, 2))]
    for n in range(3, NMAX + 1):
        P = places(n)
        V, basis = closing_space(n, two_points(n), False)
        for name, rho, t in counts:
            pi = {x: (rho(x[0]) if x[0] > x[1] else t * rho(x[0])) for x in P}
            sub = restrict(basis, rest_rows(n, V, pi), len(V))
            verdict, _ = nonneg_members(sub, len(V))
            T.check(f"S6 n={n}: {name}: only the zero medium (real solutions: dimension {len(sub)})", verdict == 'none')
    # the flat count is the contrast: there admissible closing media at rest do exist
    for n in range(3, min(NMAX, 6) + 1):
        P = places(n)
        V, basis = closing_space(n, two_points(n), False)
        pi = {x: (F(1) if x[0] > x[1] else F(1, 2)) for x in P}
        sub = restrict(basis, rest_rows(n, V, pi), len(V))
        T.check(f"S6 contrast n={n}: with the flat count admissible closing media at rest exist (real solutions: dimension n-1)",
                nonneg_members(sub, len(V))[0] == 'some' and len(sub) == n - 1, f"dim {len(sub)}")
    # n = 2 is excluded for a reason
    P = places(2)
    V, basis = closing_space(2, two_points(2), False)
    pi = {x: (F(2 * x[0] + 1) if x[0] > x[1] else F(1, 2) * F(2 * x[0] + 1)) for x in P}
    sub = restrict(basis, rest_rows(2, V, pi), len(V))
    T.check("S6 boundary: for n=2 an admissible non-zero closing medium at rest on the ring count exists (so n>=3 is needed)",
            nonneg_members(sub, len(V))[0] == 'some')
    # the hypothesis 'rho increasing' is used: a count that is not monotone can be kept at rest
    n = 4
    P = places(n)
    V, basis = closing_space(n, two_points(n), False)
    found = False
    for rho in ([1, 1, 1, 1], [2, 1, 1, 2], [1, 2, 2, 1]):
        pi = {x: (F(rho[x[0]]) if x[0] > x[1] else F(rho[x[0]], 2)) for x in P}
        if nonneg_members(restrict(basis, rest_rows(n, V, pi), len(V)), len(V))[0] == 'some':
            found = True
    T.check("S6 boundary: without 'rho strictly increasing' the conclusion can fail (a count level in i is kept at rest)", found)
    # detailed balance version, real rates
    for n in range(3, min(NMAX, 6) + 1):
        P = places(n)
        V, basis = closing_space(n, two_points(n), False)
        pi = {x: (F(2 * x[0] + 1) if x[0] > x[1] else F(2 * x[0] + 1, 2)) for x in P}
        T.check(f"S6 n={n}: no medium at all (real rates) both closes and is in detailed balance with the ring count",
                len(restrict(basis, balance_rows(n, V, pi), len(V))) == 0)


def s11(T):
    print("S11 when the reading is not a state, nothing stays hidden (computed)")
    for n in range(3, NMAX + 1):
        for label, p, q in (("random rates", [rnd() for _ in range(n)], [rnd() for _ in range(n)]),
                            ("every rate one", [F(1)] * n, [F(1)] * n)):
            Q = medium(n, fold_rate(n, p, q))
            a = hidden_for_ever(two_points(n), Q)[-1]
            b = hidden_for_ever(flat_shadow(n), Q)[-1]
            c = hidden_for_ever(across(n), Q)[-1]
            d = hidden_for_ever(down(n) + across(n), Q)[-1]
            T.check(f"S11 n={n}, {label}: hidden for ever: Two points {a} (= n(n-1)/2), flat Shadow {b}, across {c}, both readings {d}",
                    a == n * (n - 1) // 2 and b == 0 and c == 0 and d == 0)
    for n in range(3, min(NMAX, 6) + 1):
        V, basis = closing_space(n, down(n) + across(n), False)
        T.check(f"both readings together, n={n}: the conserving closing media form a space of dimension 2n+2 (recorded, not a theorem)",
                len(basis) == 2 * n + 2, f"dim {len(basis)}")
    n = 5
    Q = medium(n, fold_rate(n, [rnd() for _ in range(n)], [rnd() for _ in range(n)]))
    T.planted("S11 with the claim 'under the fold medium the flat Shadow keeps its whole kernel hidden'",
              hidden_for_ever(flat_shadow(n), Q)[-1] == n * (n - 1) // 2)


if __name__ == '__main__':
    T = Tally("check_exchange")
    s1(T)
    s1_removal(T)
    s2_s3(T)
    s4(T)
    s5(T)
    s6(T)
    s11(T)
    sys.exit(0 if T.summary() else 1)
