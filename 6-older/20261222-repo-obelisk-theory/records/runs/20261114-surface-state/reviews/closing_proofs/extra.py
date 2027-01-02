# tracker #226. Two extra exact checks: (1) corollary (a)'s closed law with a contact term theta != 0
# and kappa = 0; (2) corollary (e) at n = 3: a closing trade-and-answer law with a non-zero
# admissible trade and ALL paces positive (one constant added to every tau keeps closure).
from fractions import Fraction as Fr
import trade as T
from closing import closing_space

n = 4
cells, moves = T.lattice(n); lam = T.land_S(n)
P = {a: T.rq() for a in range(n)}; Q = {a: T.rq() for a in range(1, n + 1)}
th = {j: T.rq(-3, 3) for j in range(n - 1)}; k0 = T.rq(0, 5)
seed = {x: (T.rq(-3, 3), T.rq(-3, 3), T.rq(-3, 3)) for x in cells}
tr = T.shadow_trade(n, P, Q, th)
def tau(x, y):
    _, Pp = tr(y); i, j = x
    return k0 if i >= j + 2 else (k0 - th[j] if i == j + 1 else k0 + Pp[j] + Q[j + 1])
f = lambda x, u, y: T.g_nonlin(x, y, seed) - tau(x, y) * u
ok = True
for _ in range(4):
    e = {c: T.rq(-9, 9, 5) for c in cells}
    y = T.Kmul(lam, e, n); _, Pp = tr(y)
    lhs = T.Kmul(lam, T.rhs(e, lambda yy: tr(yy)[0], {}, f, lam, n), n)
    G = [sum((T.g_nonlin(x, y, seed) * lam[x][a] for x in cells), Fr(0)) for a in range(n)]
    Sx = lambda a: y[a] if 0 <= a < n else Fr(0)
    law = [Pp[a] * (Sx(a - 1) - Sx(a)) + Q[a + 1] * (Sx(a + 1) - Sx(a)) - k0 * Sx(a) + G[a] for a in range(n)]
    ok &= lhs == law
print("(a) n=4, kappa=0, theta random: closed law dS_a/dt = P_a(S_{a-1}-S_a)+Q_{a+1}(S_{a+1}-S_a)-k0 S_a+sum g_x k_x(a) holds:", ok)

# (e) n = 3: rebuild the admissible trade found by trade.cor_e and test closure with positive paces
n = 3
cells, moves = T.lattice(n); lamT = T.land_T(n, Fr(1, 2))
B, labels = closing_space(cells, moves, lamT, True)
rho = lambda i: 2 * i + 1; t = Fr(1, 2)
pi = {(i, j): (Fr(rho(i)) if i > j else t * rho(i)) for (i, j) in cells}
U = len(labels); li = {l: u for u, l in enumerate(labels)}
rows = []
for x in cells:
    row = [Fr(0)] * U
    for (a, b) in moves:
        if b == x: row[li[('r', a, b)]] += pi[a]
        if a == x: row[li[('r', a, b)]] -= pi[x]
    rows.append(row)
from xla import nullspace
A = nullspace([[sum((r[u] * b[u] for u in range(U)), Fr(0)) for b in B] for r in rows], len(B))
members = [[sum((a[i] * B[i][u] for i in range(len(B))), Fr(0)) for u in range(U)] for a in A]
# search small integer combinations for an admissible non-zero trade
import itertools
found = None
for coefs in itertools.product(range(-3, 4), repeat=len(members)):
    mem = [sum((c * m[u] for c, m in zip(coefs, members)), Fr(0)) for u in range(U)]
    rates = [mem[u] for u, l in enumerate(labels) if l[0] == 'r']
    if all(r >= 0 for r in rates) and any(r > 0 for r in rates):
        found = mem; break
print("(e) n=3 rho=2i+1, t=1/2: admissible non-zero trade in the space (integer search):", found is not None)
if found:
    rates = {(l[1], l[2]): found[u] for u, l in enumerate(labels) if l[0] == 'r'}
    taus = {l[1]: found[u] for u, l in enumerate(labels) if l[0] == 'k'}
    shift = 1 - min(taus.values()) if min(taus.values()) <= 0 else 0
    taus = {x: v + shift for x, v in taus.items()}
    keeps = all(sum((rates[(a, b)] * pi[a] for (a, b) in rates if b == x), Fr(0)) - sum((rates[(a, b)] * pi[x] for (a, b) in rates if a == x), Fr(0)) == 0 for x in cells)
    seed = {x: (T.rq(-3, 3), T.rq(-3, 3), T.rq(-3, 3)) for x in cells}
    cl = T.closed_test(cells, lamT, n, lambda y: rates, {}, lambda x, u, y: T.g_nonlin(x, y, seed) - taus[x] * u)
    print("   paces (all positive after one common shift):", {str(x): str(v) for x, v in taus.items()})
    print("   trade keeps pi at rest:", keeps, "; summary closed with these positive paces and non-linear answers:", cl,
          "; number of positive rates:", sum(v > 0 for v in rates.values()))
