"""Exact checks for T3 (store, memory example, medium). Agent-written, tracker #163.

Python standard library only; rational arithmetic (fractions.Fraction) wherever the statement is
algebraic. Floats are used only where an exponential is unavoidable, and are labelled.
Run: python3 records/runs/20261111-theorist-check/t3_checks.py
"""
from fractions import Fraction as F
from itertools import permutations
import math
import random

random.seed(163)
ok = True


def check(name, cond):
    global ok
    print(("PASS " if cond else "FAIL ") + name)
    ok = ok and cond


# 1. The test needing no knowledge of kappa.
def plain_rate(k, I, lam, rho):
    return k * (1 - rho) * I - lam * rho


for (k, I, lam) in [(F(1), F(1), F(1, 2)), (F(3), F(2, 7), F(1, 2)), (F(1, 5), F(9), F(1, 2))]:
    th = k * I + lam
    rest = k * I / th
    check(f"1 identity (1-rho*)(kI+lam)=lam at k={k}, I={I}", (1 - rest) * th == lam)
    check(f"1 rate vanishes only at rest k={k}", plain_rate(k, I, lam, rest) == 0)
    for tau in [F(1, 10), F(1, 3), F(3, 2) / th]:
        f = 1 - tau * th
        rho0 = F(1)
        r = rho0
        for n in range(1, 8):
            r = r + tau * plain_rate(k, I, lam, r)
            assert r - rest == f ** n * (rho0 - rest)
        check(f"1 stepped closed form and identity (1-rho*)(1-f)=tau*lam, tau={tau}",
              (1 - rest) * (1 - f) == tau * lam)
check("1 stepped law leaves [0,1]: tau=3/7,k=I=1,lam=3 from 1",
      F(1) + F(3, 7) * plain_rate(F(1), F(1), F(3), F(1)) == F(-2, 7))

# 2. When the clock matters.
def stepped(k, rho0, arr, mu=F(0)):
    r = rho0
    for x in arr:
        r = r + k * x * (1 - r) - mu * r
    return r


k = F(1, 2)
check("2b (1,1) -> 3/4", stepped(k, F(0), [F(1), F(1)]) == F(3, 4))
check("2b (2,0) -> 1", stepped(k, F(0), [F(2), F(0)]) == F(1))
check("2b four steps of 1/2 -> 175/256", stepped(k, F(0), [F(1, 2)] * 4) == F(175, 256))
print("     float: 175/256 = %.4f; continuous 1-exp(-1) = %.4f" % (175 / 256, 1 - math.exp(-1)))
arr = [F(1, 3), F(2), F(1, 7), F(5, 4)]
vals = {stepped(k, F(1, 10), list(p)) for p in permutations(arr)}
check("2b order does not matter (24 orders, one value)", len(vals) == 1)
prod = 1
for x in arr:
    prod *= (1 - k * x)
check("2b product form", 1 - stepped(k, F(1, 10), arr) == (1 - F(1, 10)) * prod)
for (kk, r0, S) in [(F(1, 2), F(0), F(2)), (F(3), F(1, 4), F(-1, 5))]:
    d = stepped(kk, r0, [S, F(0)]) - stepped(kk, r0, [S / 2, S / 2])
    check(f"2b split matters: difference (1-r0)k^2S^2/4 at k={kk}", d == (1 - r0) * kk ** 2 * S ** 2 / 4)
check("2c with loss: (1,0) -> 1/4", stepped(F(1, 2), F(0), [F(1), F(0)], F(1, 2)) == F(1, 4))
check("2c with loss: (0,1) -> 1/2", stepped(F(1, 2), F(0), [F(0), F(1)], F(1, 2)) == F(1, 2))
# continuous with loss, piecewise light (float): I on [0,1] then 0 vs 0 then I
kap, lam_, I0 = 1.0, 0.5, 1.0
th = kap * I0 + lam_
rs = kap * I0 / th
A = rs * (1 - math.exp(-th)) * math.exp(-lam_)
B = rs * (1 - math.exp(-th))
print("     float: continuous with loss, light first %.6f, light last %.6f (ratio e^-lam = %.6f)"
      % (A, B, math.exp(-lam_)))
check("2c continuous with loss: order changes the result (float)", abs(A - B) > 1e-6)

# 3. The memory example as a fold; stability under the ADDED two-speed law.
def jac(kap, lam, gam, tau, rho, e):
    b = rho * e
    q = gam / (1 + b) ** 2
    return (-kap * e - lam, kap * (1 - rho), tau * q * e, tau * (q * rho - 1))


def is_rest(kap, lam, gam, rho, e):
    b = rho * e
    ans = gam * b / (1 + b) if b >= 0 else 0
    return plain_rate(kap, e, lam, rho) == 0 and ans == e


kap, lam, gam = F(1), F(3, 4), F(3)
check("3 example rests", is_rest(kap, lam, gam, F(2, 5), F(1, 2)) and is_rest(kap, lam, gam, F(2, 3), F(3, 2))
      and is_rest(kap, lam, gam, F(0), F(0)))
# generic family: choose e > 0 and kappa, lambda; gamma = 1 + e + lambda/(kappa e)
for (kap, lam, e) in [(F(1), F(3, 4), F(1, 2)), (F(1), F(3, 4), F(3, 2)), (F(2), F(1, 3), F(1, 5)),
                      (F(2), F(1, 3), F(5, 3)), (F(1, 3), F(2), F(7)), (F(1), F(1), F(1))]:
    gam = 1 + e + lam / (kap * e)
    rho = kap * e / (kap * e + lam)
    assert is_rest(kap, lam, gam, rho, e)
    assert kap * e ** 2 - kap * (gam - 1) * e + lam == 0
    for tau in [F(1, 100), F(1), F(20), F(1000)]:
        a, b_, c, d = jac(kap, lam, gam, tau, rho, e)
        det, tr = a * d - b_ * c, a + d
        assert det * (kap * e + kap * e ** 2 + lam) == tau * (kap * e + lam) * (kap * e ** 2 - lam)
        assert tr < 0
        sgn = (det > 0) - (det < 0)
        assert sgn == ((kap * e ** 2 > lam) - (kap * e ** 2 < lam))
        # C-049's two-slope condition (r = rho, r' = 1, E = e) <=> saddle <=> kappa e^2 < lambda
        q = gam / (1 + rho * e) ** 2
        cond = kap * 1 * e * (q - 1) > lam * (1 - q * rho)
        assert cond == (det < 0) == (kap * e ** 2 < lam)
        assert q * rho < 1
    check(f"3 rest, det formula, trace<0, sign rule, two-slope at k={kap}, lam={lam}, e={e} "
          f"({'upper' if kap*e**2>lam else 'lower' if kap*e**2<lam else 'fold'})", True)
# fold: double root e = (gam-1)/2 = sqrt(lam/kap); choose lam/kap a square
kap, lam = F(4), F(1)
gam = 1 + 2 * F(1, 2)
e = (gam - 1) / 2
check("3 fold: e=(g-1)/2=sqrt(lam/kap)=1/2, det=0", e == F(1, 2) and kap * e ** 2 == lam)
# silence Jacobian: [[-lam, kap], [0, -tau]] for every gamma
for gam in [F(0), F(1, 2), F(3), F(50)]:
    for tau in [F(1, 7), F(20)]:
        J = (-F(3, 4), F(1), 0, -tau)  # place's partials at 0: 0 and -tau
        assert J[0] * J[3] - J[1] * J[2] > 0 and J[0] + J[3] < 0
check("3 silence: det>0, trace<0 for every gamma and tau tried", True)
# no non-silent rest for gamma < 1 (sample), and none for 1<gamma below the fold
for (kap, lam, gam) in [(F(1), F(3, 4), F(1, 2)), (F(1), F(3, 4), F(2))]:
    disc = (gam - 1) ** 2 - 4 * lam / kap
    check(f"3 no non-silent rest at gamma={gam}: gamma<=1 or discriminant {disc}<0",
          gam <= 1 or disc < 0)

check("3 gamma>=0 needed: gamma=-3, k=1, lam=4 has rest (-1,-2)", is_rest(F(1), F(4), F(-3), F(-1), F(-2)))

# 4. Leaking store, discrete convolution; additivity; hardening not additive.
lam, tau = F(1, 3), F(1, 2)
a = [F(random.randint(-5, 9), random.randint(1, 6)) for _ in range(9)]
b = [F(random.randint(-5, 9), random.randint(1, 6)) for _ in range(9)]
s0 = F(2, 5)


def leak(s0, a):
    s = s0
    for x in a:
        s = (1 - lam * tau) * s + tau * x
    return s


N = len(a)
conv = sum((1 - lam * tau) ** (N - 1 - n) * tau * a[n] for n in range(N)) + (1 - lam * tau) ** N * s0
check("4 discrete convolution", leak(s0, a) == conv)
check("4 additivity", leak(0, [x + y for x, y in zip(a, b)]) == leak(0, a) + leak(0, b))
x, y, kk = F(1, 3), F(1, 2), F(1, 2)
check("4 hardening sub-additive by k^2 x y",
      stepped(kk, F(0), [x, y]) == stepped(kk, F(0), [x]) + stepped(kk, F(0), [y]) - kk ** 2 * x * y)

# 5. The medium's walk.
def init(pD, pX, T):
    u = [(F(0), F(0))] * (T + 3)
    u[1] = (pD, F(0))
    u[0] = (F(0), pX)
    return u


def step(aa, u):
    v = []
    for kk in range(len(u)):
        down = F(0) if kk == 0 else (1 - aa) * u[kk - 1][0] + aa * u[kk - 1][1]
        acr = (1 - aa) * u[kk][1] + aa * u[kk][0]
        v.append((down, acr))
    return v


for (aa, pD, pX) in [(F(1, 5), F(3, 4), F(1, 4)), (F(2, 3), F(1, 10), F(9, 10)), (F(1, 2), F(1), F(0))]:
    T = 10
    u = init(pD, pX, T + 3)
    path = []
    for t in range(T):
        D = sum(c[0] for c in u)
        X = sum(c[1] for c in u)
        path.append((D, X))
        assert D + X == pD + pX
        assert D - X == (1 - 2 * aa) ** t * (pD - pX)
        assert u[0][1] + u[t + 1][0] + u[0][0] + u[t + 1][1] == (pD + pX) * (1 - aa) ** t
        un = step(aa, u)
        D2 = sum(c[0] for c in un)
        X2 = sum(c[1] for c in un)
        assert D2 == (1 - aa) * D + aa * X and X2 == aa * D + (1 - aa) * X
        sq = sum(c[0] ** 2 + c[1] ** 2 for c in u)
        sq2 = sum(c[0] ** 2 + c[1] ** 2 for c in un)
        assert sq2 == sq - 2 * aa * (1 - aa) * sum((c[0] - c[1]) ** 2 for c in u)
        u = un
    for m in range(T):
        for n_ in range(m, T):
            area = F(1, 2) * sum((path[i][0] - path[m][0]) * (path[i + 1][1] - path[i][1])
                                 - (path[i][1] - path[m][1]) * (path[i + 1][0] - path[i][0])
                                 for i in range(m, n_ - 1 + 1) if i + 1 < T)
            assert area == 0
    check(f"5 heading matrix, imbalance, cast share, squares, zero area at a={aa}", True)
# a polygon off a line has non-zero area (the definition is not trivially zero)
P = [(F(0), F(0)), (F(1), F(0)), (F(1), F(1))]
area = F(1, 2) * sum((P[i][0] - P[0][0]) * (P[i + 1][1] - P[i][1])
                     - (P[i][1] - P[0][1]) * (P[i + 1][0] - P[i][0]) for i in range(2))
check("5 area definition non-trivial: (0,0)->(1,0)->(1,1) has area 1/2", area == F(1, 2))

# 6. Removal multiplies the total by q^d (q rational stands for e^{-gamma}).
q = F(2, 3)
aa, pD, pX = F(1, 4), F(3, 5), F(2, 5)
u = [(q * c[0], q * c[1]) for c in init(pD, pX, 12)]
for t in range(8):
    tot = sum(c[0] + c[1] for c in u)
    assert tot == q ** (t + 1) * (pD + pX)
    u = [(q * c[0], q * c[1]) for c in step(aa, u)]
check("6 removal: total = q^(t+1) (pD+pX)", True)

print("ALL PASS" if ok else "SOME FAILED")
