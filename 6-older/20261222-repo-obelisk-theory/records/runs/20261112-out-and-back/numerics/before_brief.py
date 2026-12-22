# tracker #190. Agent-written (session e13cf057, 2026-11-12). The check run before the brief was written.
# On the cone's region (places (i, j), j <= i < n: down cell i, across cell j), the product pattern
# alpha(i) * beta(j) with the same two readings as a positive pattern e can be built directly, from the
# far corner inward, in exact fractions; no iterative fitting and no limit.
from fractions import Fraction as F
import random
def readings(n, e):
    dn = [sum(e[(i, j)] for j in range(i + 1)) for i in range(n)]
    ac = [sum(e[(i, j)] for i in range(j, n)) for j in range(n)]
    return dn, ac
def fit(n, dn, ac):
    # normalise the betas to add to one. Row i = n-1 holds every across cell, so alpha(n-1) = dn(n-1).
    alpha = [None] * n; beta = [None] * n
    B = F(1)            # sum of beta(j) over j <= i, for the current i
    A = F(0)            # sum of alpha(i') over i' >= the current across cell
    for i in range(n - 1, -1, -1):
        alpha[i] = dn[i] / B            # dn(i) = alpha(i) * sum_{j<=i} beta(j)
        A += alpha[i]
        beta[i] = ac[i] / A             # ac(i) = beta(i) * sum_{i'>=i} alpha(i')
        B -= beta[i]
    return alpha, beta, B
random.seed(4)
for n in (1, 2, 3, 6, 12):
    worst_ok = True
    for trial in range(40):
        e = {(i, j): F(random.randint(1, 50), random.randint(1, 20)) for i in range(n) for j in range(i + 1)}
        dn, ac = readings(n, e)
        alpha, beta, left = fit(n, dn, ac)
        f = {(i, j): alpha[i] * beta[j] for i in range(n) for j in range(i + 1)}
        dn2, ac2 = readings(n, f)
        pos = all(a > 0 for a in alpha) and all(b > 0 for b in beta)
        worst_ok = worst_ok and dn2 == dn and ac2 == ac and pos and left == 0
        # idempotent and the identity on products
        a2, b2, _ = fit(n, dn2, ac2)
        worst_ok = worst_ok and a2 == alpha and b2 == beta
    print(f"n={n}: 40 random positive patterns: the built product has the same readings, positive factors, betas adding to one, and building again changes nothing: {worst_ok}")
# readings that come from no positive pattern: the construction fails (a factor is not positive)
n = 3; dn = [F(1), F(1), F(1)]; ac = [F(1), F(1), F(1)]   # ac(2) = dn(2) would need the two other places of row 2 to be zero
try:
    alpha, beta, left = fit(n, dn, ac)
    print("readings (1,1,1),(1,1,1) on three cells: factors", [str(x) for x in alpha], [str(x) for x in beta])
except ZeroDivisionError:
    print("readings (1,1,1),(1,1,1) on three cells (not those of any positive pattern): the construction divides by zero, so no product with positive factors has them")
