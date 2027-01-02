# tracker #190. Agent-written (alpha-trion for session e13cf057, 2026-11-12). Exact small cases only.
# Checks, in exact fractions, the explicit form proved in Lean (OutAndBack.fitP_explicit) against
# the far-corner recursion of before_brief.py, and the readings-only condition Good
# (OutAndBack.exists_pos_iff_good) on random positive patterns.
from fractions import Fraction as F
import random
def readings(n, e):
    dn = [sum(e[(i, j)] for j in range(i + 1)) for i in range(n)]
    ac = [sum(e[(i, j)] for i in range(j, n)) for j in range(n)]
    return dn, ac
def fit(n, dn, ac):
    alpha = [None] * n; beta = [None] * n; B = F(1); A = F(0)
    for i in range(n - 1, -1, -1):
        alpha[i] = dn[i] / B; A += alpha[i]; beta[i] = ac[i] / A; B -= beta[i]
    return alpha, beta
def Dt(w, i): return sum(w[i:])
def P(u, v, i): return Dt(u, i) - Dt(v, i + 1)
def Q(u, v, i): return Dt(u, i) - Dt(v, i)
def explicit(n, u, v, i, j):
    r = u[i] * v[j] / P(u, v, j)
    for m in range(j + 1, i + 1): r *= Q(u, v, m) / P(u, v, m)
    return r
random.seed(11); ok = True
for n in (1, 2, 3, 5, 8):
    for t in range(30):
        e = {(i, j): F(random.randint(1, 30), random.randint(1, 9)) for i in range(n) for j in range(i + 1)}
        u, v = readings(n, e); a, b = fit(n, u, v)
        ok &= all(a[i] * b[j] == explicit(n, u, v, i, j) for i in range(n) for j in range(i + 1))
        ok &= all(Q(u, v, i) > 0 for i in range(1, n)) and sum(u) == sum(v)
print("explicit form equals the far-corner recursion, and Good holds, on 150 random positive patterns:", ok)
