"""f5: T1 in rate form, the form the records' Lean encoding can state without a matrix
exponential (tracker #203).

The records define the rate netFlow and the Euler step flowStep, not exp(tM). The rate of H
along the records' rate is  dH = sum_ij Udot_ij log(U_ij / (m_i m_j))  (U normalised, Udot =
fold(netFlow halfRate v)/total; the terms from m cancel because sum Udot = 0). Checks:
  A. under item 5's law, dH <= 0 at every positive pattern tried (random, adversarial), and
     dH = 0 exactly at folded products; dH against a central difference of exp(tM).
  B. under the broken laws, dH > 0 at some positive patterns (so the rate form is where the fold
     is used), while dH = 0 at folded products (creation is second order).
  C. the records' step: H(tau) - H(0) - tau dH is O(tau^2), and its coefficient is what makes
     the step raise H near products and at patterns with tiny amounts.
Adopts nothing.
"""
import math
import random
import sys
from fractions import Fraction as F
import numpy as np
from scipy.linalg import expm
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from cone_lib import *
print("tracker #203 falsifier: " + __file__.rsplit("/", 1)[-1] + " (agent-written 2026-11-13, adopts nothing)")

random.seed(5203)


def rr(lo=1, hi=6):
    return F(random.randint(lo, hi), random.randint(lo, hi))


def folded_product(m, n):
    return [m[d] * m[a] * (1 if d == a else 2) for (d, a) in places(n)]


def dH_rate(v, R, n):
    """Exact Udot and U, float logs."""
    T = sum(v, F(0))
    U = [x / T for x in fold(v, n)]
    Ud = [x / T for x in fold(netFlow(R, v), n)]
    m = rowTot(U, n)
    s = 0.0
    for i in range(n):
        for j in range(n):
            s += float(Ud[i * n + j]) * math.log(float(U[i * n + j] / (m[i] * m[j])))
    return s


def starts(n):
    P = places(n)
    out = [('random', [F(random.randint(1, 99)) for _ in P]) for _ in range(8)]
    out.append(('wall-heavy', [F(1000 * random.randint(1, 9)) if d == a else F(random.randint(1, 9)) for (d, a) in P]))
    out.append(('wall-light', [F(random.randint(1, 9), 1000) if d == a else F(random.randint(1, 9)) for (d, a) in P]))
    out.append(('edge of positivity', [F(1, 10 ** 9) if random.random() < 0.35 else F(random.randint(1, 9)) for _ in P]))
    out.append(('point mass', [F(1) if (d, a) == (n - 1, 0) else F(1, 10 ** 6) for (d, a) in P]))
    m = [F(random.randint(1, 9)) for _ in range(n)]
    fp = folded_product(m, n)
    out.append(('near folded product 1e-3', [x * (1 + F(random.randint(-1000, 1000), 10 ** 6)) for x in fp]))
    out.append(('cone product', [F(random.randint(1, 9)) * F(random.randint(1, 9)) for _ in P]))
    return out, fp


print("A. item 5's law: the rate of H along the records' rate")
worst = -1e300
nonprod_min = 1e300
for n in range(3, 9):
    for draw in range(3):
        p = [rr() for _ in range(n - 1)]
        q = [rr() for _ in range(n - 1)]
        R = halfRate(p, q, n)
        M = to_np(generator(R))
        A = fold_matrix(n)
        S, fp = starts(n)
        for name, v in S:
            r = dH_rate(v, R, n)
            worst = max(worst, r)
            nonprod_min = min(nonprod_min, -r)
        r_fp = dH_rate(fp, R, n)
        v0 = np.array([float(x) for x in S[0][1]])
        h = 1e-5
        fd = (H_from_U(A @ (expm(h * M) @ v0), n) - H_from_U(A @ (expm(-h * M) @ v0), n)) / (2 * h)
        print(f"  n={n} draw={draw}: largest dH over {len(S)} starts {max(dH_rate(v, R, n) for _, v in S):+.4e}; "
              f"at a folded product {r_fp:+.1e}; random start dH {dH_rate(S[0][1], R, n):+.6e} vs central difference of exp {fd:+.6e}")
print(f"  over all: largest dH {worst:+.4e} (should be <= 0); smallest |dH| at a start that is not a folded product {nonprod_min:.3e}")

print("\nB. broken laws: dH can be positive")
for n in range(3, 8):
    p = [rr() for _ in range(n - 1)]
    q = [rr() for _ in range(n - 1)]
    pA = [rr() for _ in range(n - 1)]
    qA = [rr() for _ in range(n - 1)]
    for lname, R in [('L1 half cells, two profiles', halfRate4(p, q, pA, qA, n)),
                     ('L2 whole cells, one profile', wallRate(p, q, p, q, n)),
                     ('L3 whole cells, two profiles', wallRate(p, q, pA, qA, n))]:
        S, fp = starts(n)
        rates = [dH_rate(v, R, n) for _, v in S]
        print(f"  n={n} {lname}: dH > 0 at {sum(r > 1e-12 for r in rates)}/{len(rates)} starts (largest {max(rates):+.3e}); "
              f"at a folded product {dH_rate(fp, R, n):+.1e}")

print("\nC. records' step: H(tau) - H(0) - tau dH = c2 tau^2 + ...")
for n in [4, 6]:
    p = [rr() for _ in range(n - 1)]
    q = [rr() for _ in range(n - 1)]
    R = halfRate(p, q, n)
    out = max(sum(R[i][j] for j in range(len(R)) if j != i) for i in range(len(R)))
    S, fp = starts(n)
    for name, v in [S[0], S[-4], S[-3], ('folded product', fp)]:
        H0 = H_unfold(v, n)
        r = dH_rate(v, R, n)
        cs = []
        for fac in [F(1, 10), F(1, 100), F(1, 1000)]:
            tau = fac / out
            H1 = H_unfold(flowStep(tau, R, v), n)
            cs.append((float(tau), (H1 - H0 - float(tau) * r) / float(tau) ** 2, H1 - H0))
        print(f"  n={n} {name:26s}: dH {r:+.3e}; (H(tau)-H0-tau dH)/tau^2 at tau = " +
              ', '.join(f"{t:.2e}: {c:+.3e} (H change {d:+.2e})" for t, c, d in cs))
