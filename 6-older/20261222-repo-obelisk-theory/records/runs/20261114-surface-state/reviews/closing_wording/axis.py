"""S16 round the axis, own code: is a non-zero admissible conserving trade left? (tracker #226)"""
import numpy as np
from fractions import Fraction as Fr
from scipy.optimize import linprog
from mylin import kernel, mv
exec(open('s16.py').read().split('def rq(')[0])

def links(n):
    return [(x, lab, y) for x in places(n) for lab, y in moves(n, x)]

def space(n, K, pi):
    """unknowns: rate per link, tau per place. conditions: K state for Q - diag tau; Q pi = 0."""
    Pl = places(n); idx = {x: t for t, x in enumerate(Pl)}; L = links(n)
    N = kernel(K, len(Pl))
    U = [('r', l) for l in L] + [('t', x) for x in Pl]
    cols = []
    for u in U:
        A = [[Fr(0)] * len(Pl) for _ in Pl]
        if u[0] == 'r':
            x, _, y = u[1]; A[idx[y]][idx[x]] += 1; A[idx[x]][idx[x]] -= 1
            rest = mv(A, [pi[z] for z in Pl])
        else:
            A[idx[u[1]]][idx[u[1]]] -= 1; rest = [Fr(0)] * len(Pl)
        col = []
        for c in N: col.extend(mv(K, mv(A, c)))
        col.extend(rest)
        cols.append(col)
    rows = [[cols[c][r] for c in range(len(U))] for r in range(len(cols[0]))]
    return U, kernel(rows, len(U)), len(L)

def decide(n, K, rho, t):
    Pl = places(n)
    pi = {x: (rho(x[0]) if x[0] > x[1] else t * rho(x[0])) for x in Pl}
    U, B, nr = space(n, K, pi)
    R = [b[:nr] for b in B]
    # projection of the solution space onto the rates: span of R. Gordan: no non-zero r >= 0 in span(R)
    # iff some w > 0 with w . r = 0 for all r in span(R), i.e. w in kernel(R).
    Wb = kernel([r for r in R if any(r)], nr) if any(any(r) for r in R) else None
    if Wb is None: return 'none (no rates at all)'
    Wf = np.array([[float(v) for v in w] for w in Wb])
    m = len(Wb)
    # maximise s: w = alpha @ Wb >= s, s <= 1
    c = np.zeros(m + 1); c[-1] = -1
    A_ub = np.hstack([-Wf.T, np.ones((nr, 1))]); b_ub = np.zeros(nr)
    res = linprog(c, A_ub=A_ub, b_ub=b_ub, bounds=[(-1e3, 1e3)] * m + [(None, 1)], method='highs')
    if res.status == 0 and -res.fun > 1e-9:
        alpha = [Fr(a).limit_denominator(10**6) for a in res.x[:m]]
        w = [sum((a * v[k] for a, v in zip(alpha, Wb)), Fr(0)) for k in range(nr)]
        if all(v > 0 for v in w):
            return f'none (exact strictly positive certificate, min {float(min(w)):.3g})'
        return 'none? (certificate rounding failed)'
    # look for a non-zero r >= 0 in span(R): r = beta @ R, r >= 0, sum r = 1
    Rf = np.array([[float(v) for v in r] for r in R])
    k = len(R)
    res2 = linprog(np.zeros(k), A_ub=-Rf.T, b_ub=np.zeros(nr), A_eq=Rf.sum(axis=1).reshape(1, -1), b_eq=[1.0],
                   bounds=[(None, None)] * k, method='highs')
    if res2.status == 0:
        r = res2.x @ Rf
        tau = res2.x @ np.array([[float(v) for v in b[nr:]] for b in B])
        return f'SOME trade left (float LP): {int((r > 1e-9).sum())} positive rates; tau range [{tau.min():.3g}, {tau.max():.3g}]'
    return 'undecided'

out = []
for n in range(3, 7):
    for name, rho, t in (("rho=2i+1,t=1/2", lambda i: Fr(2 * i + 1), Fr(1, 2)), ("rho=(i+1)^2,t=1/3", lambda i: Fr((i + 1) ** 2), Fr(1, 3))):
        for rn, K in (("Two points w=1/2", twop(n)), ("flat Shadow", shadow(n))):
            s = f"n={n} {name} {rn}: {decide(n, K, rho, t)}"
            print(s, flush=True); out.append(s)
open('axis_output.txt', 'w').write('\n'.join(out) + '\n')
