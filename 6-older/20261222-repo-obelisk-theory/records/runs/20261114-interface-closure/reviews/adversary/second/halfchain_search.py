"""Second look, tracker #226: REMAINING item 2 / I9 (e) open case.  The chain on depths 1..N of one half
(u_m: m->m+1, d_m: m->m-1, c_m: m->m-2; d_1 and c_2 leave the half).  Search (float) for positive rates
for which the half's total obeys an equation of order ceil(N/2), then make it exact: fix the invariant
zero-total space U read off the float solution, rounded to rationals, and solve the (linear) conditions
W U <= U exactly for the rates nearest the float ones.  Prints exact rates if they come out positive."""
import sys, json, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
import numpy as np
from fractions import Fraction as F
from scipy.optimize import least_squares
N = int(sys.argv[1]); seed = int(sys.argv[2]) if len(sys.argv) > 2 else 0
k = (N + 1) // 2
names = [('u', m) for m in range(1, N)] + [('d', m) for m in range(1, N + 1)] + [('c', m) for m in range(2, N + 1)]
def target(t, m): return m + 1 if t == 'u' else (m - 1 if t == 'd' else m - 2)
def Wcol(r, num=np):
    """column action on patterns of the half: de/dt = W e (amount reaching depth <= 0 is lost)."""
    W = [[0] * N for _ in range(N)] if num is None else np.zeros((N, N))
    for (t, m), v in zip(names, r):
        W[m - 1][m - 1] -= v
        m2 = target(t, m)
        if m2 >= 1: W[m2 - 1][m - 1] += v
    return W
def resid(logr):
    W = Wcol(np.exp(logr))
    h = np.ones(N); rows = []
    for j in range(k + 1):
        rows.append(h / np.linalg.norm(h)); h = h @ W
    A = np.array(rows[:k]).T
    q, _ = np.linalg.qr(A)
    last = rows[k]
    return last - q @ (q.T @ last)
rng = np.random.default_rng(seed)
best = None
for s in range(400):
    x0 = rng.uniform(np.log(0.3), np.log(3), len(names))
    res = least_squares(resid, x0, bounds=(np.log(0.2), np.log(5)), xtol=1e-15, ftol=1e-15, gtol=1e-15)
    if best is None or res.cost < best.cost: best = res
    if best.cost < 1e-26: break
r = np.exp(best.x)
print(f'N={N}, order {k}: best float residual {best.cost:.2e}; rates in [{r.min():.3f}, {r.max():.3f}]')
if best.cost > 1e-20: sys.exit(0)
# exactify
W = Wcol(r)
h = np.ones(N); K = []
for j in range(k): K.append(h.copy()); h = h @ W
_, _, vt = np.linalg.svd(np.array(K))
Ubasis = vt[k:]                         # numeric U (N-k vectors), orthogonal to the Krylov readings
# rational echelon basis of U on the last N-k coordinates
M = np.linalg.solve(Ubasis[:, N - (N - k):].T, Ubasis.T).T if False else None
Ub = np.linalg.lstsq(Ubasis[:, k:].T, np.eye(N - k), rcond=None)[0].T @ Ubasis   # rows: e_j on last coords
U = []
for row in Ub:
    fr = [F(x).limit_denominator(10**10) for x in row[:k]] + [F(round(x)) for x in row[k:]]
    fr[0] -= sum(fr)                    # exact zero total
    U.append(fr)
# conditions: for each u in U, W(r) u lies in U.  U = rows with identity on last N-k coords, so a vector w is
# in U iff w[:k] == sum_j w[k+j] * U[j][:k].  Linear in r.
def Wu(r_exact, u):
    out = [F(0)] * N
    for (t, m), v in zip(names, r_exact):
        out[m - 1] -= v * u[m - 1]
        m2 = target(t, m)
        if m2 >= 1: out[m2 - 1] += v * u[m - 1]
    return out
rows, rhs = [], []
for u in U:
    cols = []
    for p in range(len(names)):
        e = [F(0)] * len(names); e[p] = F(1)
        w = Wu(e, u)
        cols.append([w[i] - sum(w[k + j] * U[j][i] for j in range(N - k)) for i in range(k)])
    for i in range(k):
        rows.append([cols[p][i] for p in range(len(names))]); rhs.append(F(0))
r0 = [F(x).limit_denominator(10**9) for x in r]
# nearest exact solution: r = r0 - A^T (A A^T)^+ A r0, done by Gaussian elimination on a basis of rows
from la import Basis
B = Basis(len(names))
ind = [row for row in rows if B.add(row)]
A = ind
AAt = [[sum(a * b for a, b in zip(x, y)) for y in A] for x in A]
Ar0 = [sum(a * b for a, b in zip(x, r0)) for x in A]
# solve AAt z = Ar0
n_ = len(A); Mx = [AAt[i] + [Ar0[i]] for i in range(n_)]
for c in range(n_):
    p = next(i for i in range(c, n_) if Mx[i][c] != 0); Mx[c], Mx[p] = Mx[p], Mx[c]
    Mx[c] = [x / Mx[c][c] for x in Mx[c]]
    for i in range(n_):
        if i != c and Mx[i][c] != 0:
            f_ = Mx[i][c]; Mx[i] = [a - f_ * b for a, b in zip(Mx[i], Mx[c])]
z = [Mx[i][n_] for i in range(n_)]
rex = [r0[p] - sum(A[i][p] * z[i] for i in range(n_)) for p in range(len(names))]
print('exact solution positive:', all(x > 0 for x in rex))
# exact check of the order
Wx = [[F(0)] * N for _ in range(N)]
for (t, m), v in zip(names, rex):
    Wx[m - 1][m - 1] -= v
    m2 = target(t, m)
    if m2 >= 1: Wx[m2 - 1][m - 1] += v
Bk = Basis(N); h = [F(1)] * N; dim = 0
while Bk.add(h):
    h = [sum(h[y] * Wx[y][x] for y in range(N)) for x in range(N)]
print('exact order of the half total:', len(Bk), 'target', k)
# (exact rates are not written: the rounding used here does not land on the feasible set; see halfchain_search.out)
