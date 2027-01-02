"""Two-cast walk (persistent random walk on the two cast directions), removal, and both.

Lattice model (definitions are in RESULT.md, section "Exact statements"):
  a place at cast length d (in cells) holds amount p_D heading down and p_X = 1 - p_D heading
  across. Each step moves one cell in the current heading; between consecutive steps the heading
  switches with chance a. K = number of down steps among the d steps. The amount lands on the
  surface after exactly d steps, at strip index k = K (k = 0: the across cast point, landing
  height h; k = d: the down cast point, landing height 1 - r). Removal: each step keeps a share
  q = exp(-gamma) of what moves.

Run:  cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python walk.py
"""
import numpy as np
from math import comb, exp, log, sqrt, pi
from scipy.special import ive  # exponentially scaled modified Bessel I_v

np.set_printoptions(precision=6, suppress=True)


# ---------------------------------------------------------------- exact distribution, two ways
def dist_dp(d, a, pD=0.5, gamma=0.0):
    """Forward recursion on (k = down steps so far, heading). Returns arrivals by k (length d+1)."""
    q = exp(-gamma)
    # state after step 1
    D = np.zeros(d + 1); X = np.zeros(d + 1)
    D[1] = pD * q; X[0] = (1 - pD) * q
    for _ in range(d - 1):
        # switch (or not), then move one cell, then removal
        nD_head = (1 - a) * D + a * X        # heading down for the next step
        nX_head = (1 - a) * X + a * D        # heading across for the next step
        D = np.zeros(d + 1); X = np.zeros(d + 1)
        D[1:] = nD_head[:-1] * q             # a down step raises k by 1
        X[:] = nX_head * q                   # an across step leaves k unchanged
    return D + X


def dist_closed(d, a, pD=0.5):
    """Closed form: sum over the number of runs (see RESULT.md, Proposition 1)."""
    pX = 1 - pD
    P = np.zeros(d + 1)
    b = 1 - a
    def C(n, m):
        return comb(n, m) if (n >= 0 and 0 <= m <= n) else 0
    for k in range(d + 1):
        n = d - k  # across steps
        tot = 0.0
        if k == d:
            tot += pD * b ** (d - 1)
        if k == 0:
            tot += pX * b ** (d - 1)
        if 0 < k < d:
            for j in range(1, d + 1):
                # start D, end X: j D-runs, j X-runs, 2j-1 switches
                s = 2 * j - 1
                if s <= d - 1:
                    tot += pD * C(k - 1, j - 1) * C(n - 1, j - 1) * a ** s * b ** (d - 1 - s)
                    tot += pX * C(n - 1, j - 1) * C(k - 1, j - 1) * a ** s * b ** (d - 1 - s)
                # start D, end D: j+1 D-runs, j X-runs, 2j switches
                s = 2 * j
                if s <= d - 1:
                    tot += pD * C(k - 1, j) * C(n - 1, j - 1) * a ** s * b ** (d - 1 - s)
                    tot += pX * C(n - 1, j) * C(k - 1, j - 1) * a ** s * b ** (d - 1 - s)
        P[k] = tot
    return P


def var_formula(d, a):
    rho = 1 - 2 * a
    if abs(1 - rho) < 1e-15:
        return d * d / 4
    return 0.25 * (d * (1 + rho) / (1 - rho) - 2 * rho * (1 - rho ** d) / (1 - rho) ** 2)


def mean_formula(d, a, pD):
    rho = 1 - 2 * a
    return d / 2 + (pD - 0.5) * ((1 - rho ** d) / (1 - rho) if a > 0 else d)


print("=" * 78)
print("1. Exact distribution: forward recursion vs closed form")
worst = 0.0
for d in [1, 2, 3, 4, 7, 16, 33, 64]:
    for a in [0.0, 0.05, 0.1, 0.3, 0.5, 0.9, 1.0]:
        for pD in [0.5, 0.2, 1.0]:
            P1 = dist_dp(d, a, pD); P2 = dist_closed(d, a, pD)
            worst = max(worst, np.abs(P1 - P2).max(), abs(P1.sum() - 1))
            k = np.arange(d + 1)
            m = (k * P1).sum(); v = (k * k * P1).sum() - m * m
            worst = max(worst, abs(m - mean_formula(d, a, pD)))
            if pD == 0.5:
                worst = max(worst, abs(v - var_formula(d, a)))
            worst = max(worst, abs(P1[0] + P1[d] - ((1 - a) ** (d - 1) if d > 1 else 1.0)))
print(f"max discrepancy (dist, total mass, mean, variance, cast-point share): {worst:.2e}")


def dist_compact(d, a):
    """Even split, compact form: for 0<k<d, n=d-k,
    P(k) = sum_j C(k-1,j-1) C(n-1,j-1) [a^(2j-1) b^(d-2j) + a^(2j) b^(d-2j-1) (d-2j)/(2j)]."""
    b = 1 - a
    P = np.zeros(d + 1)
    P[0] = P[d] = 0.5 * b ** (d - 1)
    for k in range(1, d):
        n = d - k
        s = 0.0
        for j in range(1, min(k, n) + 1):
            c = comb(k - 1, j - 1) * comb(n - 1, j - 1)
            t1 = a ** (2 * j - 1) * b ** (d - 2 * j)
            t2 = (a ** (2 * j) * b ** (d - 2 * j - 1) * (d - 2 * j) / (2 * j)) if d - 2 * j > 0 else 0.0
            s += c * (t1 + t2)
        P[k] = s
    return P


worst = 0.0
for d in [2, 3, 4, 9, 16, 40, 64]:
    for a in [0.01, 0.1, 0.3, 0.5, 0.8]:
        worst = max(worst, np.abs(dist_compact(d, a) - dist_dp(d, a)).max())
print(f"compact even-split form vs recursion, max discrepancy: {worst:.2e}")

print("=" * 78)
print("2. Session table, a = 0.1, even split (pD = 1/2)")
a = 0.1
print(f"{'d':>4} {'cast pts':>9} {'(1-a)^(d-1)':>12} | middle-half share under four readings")
print(f"{'':>4} {'':>9} {'':>12} | {'d/4<=k<=3d/4':>13} {'d/4<k<3d/4':>11} {'cell-ctr':>9} {'continuous':>10}")
for d in [4, 16, 64]:
    P = dist_dp(d, a)
    k = np.arange(d + 1)
    cast = P[0] + P[d]
    incl = P[(k >= d / 4) & (k <= 3 * d / 4)].sum()
    excl = P[(k > d / 4) & (k < 3 * d / 4)].sum()
    # cell k occupies [k, k+1)/(d+1) of the strip; middle = centre in [1/4, 3/4]
    ctr = (k + 0.5) / (d + 1)
    cc = P[(ctr >= 0.25) & (ctr <= 0.75)].sum()
    # continuous reading: spread each interior cell's mass uniformly over [k-1/2, k+1/2]/d
    cont = 0.0
    for kk in range(d + 1):
        lo, hi = (kk - 0.5) / d, (kk + 0.5) / d
        ov = max(0.0, min(hi, 0.75) - max(lo, 0.25)) / (hi - lo)
        cont += P[kk] * ov
    print(f"{d:>4} {cast:>9.4f} {(1-a)**(d-1):>12.4f} | {incl:>13.4f} {excl:>11.4f} {cc:>9.4f} {cont:>10.4f}")
print("session reported: d=4: 73% / 27%; d=16: 21% / 52%; d=64: 0.1% / 84%")

print("=" * 78)
print("3. Continuum limit: cell size eps, d = L/eps, a = beta*eps; xi = K/d")
def cont_density(xi, lam):
    """Density of xi in (0,1) for lam = beta*L, even split. Atoms e^{-lam}/2 at xi = 0 and 1."""
    tau = xi * (1 - xi)
    z = 2 * lam * np.sqrt(tau)
    # f = lam e^{-lam} [I0(z) + lam I1(z)/z]; use ive to avoid overflow: I_v(z) = ive(v,z) e^{z}
    return lam * np.exp(z - lam) * (ive(0, z) + lam * ive(1, z) / z)

for lam in [0.4, 1.6, 6.4]:
    xs = np.linspace(0, 1, 200001)[1:-1]
    f = cont_density(xs, lam)
    integ = np.trapezoid(f, xs)
    mid = np.trapezoid(f[(xs >= .25) & (xs <= .75)], xs[(xs >= .25) & (xs <= .75)])
    print(f"lam={lam:4.1f}: continuous part integrates to {integ:.6f}; 1 - e^-lam = {1-exp(-lam):.6f};"
          f" atoms {exp(-lam):.4f}; middle half {mid:.4f}")
print("discrete -> continuum convergence (lam = beta L = 1.6), sup |d*P[k] - f(k/d)| over interior k:")
for d in [16, 64, 256, 1024, 4096]:
    a_ = 1.6 / d
    P = dist_dp(d, a_)
    k = np.arange(1, d)
    err = np.abs(d * P[1:-1] - cont_density(k / d, 1.6)).max()
    print(f"   d={d:5d}  a={a_:.5f}  atoms {P[0]+P[d]:.5f} (e^-1.6 = {exp(-1.6):.5f})  sup err {err:.4f}")
print("diffusive limit: variance of xi times 4 a d / (1-a) -> 1 as d grows (fixed a = 0.1):")
for d in [16, 64, 256, 1024]:
    print(f"   d={d:5d}: {var_formula(d,0.1)/d**2 * 4*0.1*d/0.9:.4f}")

print("=" * 78)
print("4. Removal, smearing, both: accounting (pD = 1/2), per unit emitted")
gamma = 0.05
print(f"gamma = {gamma}, a = 0.1")
print(f"{'d':>4} {'medium':>9} {'total arr':>10} {'removed':>9} {'sharp arr':>10} {'sharp/total':>11} {'middle arr':>10}")
for d in [4, 16, 64]:
    for name, g, aa in [("removal", gamma, 0.0), ("smearing", 0.0, 0.1), ("both", gamma, 0.1)]:
        P = dist_dp(d, aa, 0.5, g)
        k = np.arange(d + 1)
        tot = P.sum(); sharp = P[0] + P[d]
        mid = P[(k >= d / 4) & (k <= 3 * d / 4)].sum()
        print(f"{d:>4} {name:>9} {tot:>10.5f} {1-tot:>9.5f} {sharp:>10.5f} {sharp/tot:>11.5f} {mid:>10.5f}")
# factorisation check
worst = 0.0
for d in [3, 10, 40]:
    for aa in [0.0, 0.1, 0.4]:
        for g in [0.0, 0.03, 0.2]:
            worst = max(worst, np.abs(dist_dp(d, aa, 0.3, g) - exp(-g * d) * dist_dp(d, aa, 0.3, 0.0)).max())
print(f"factorisation both = e^(-gamma d) * smearing, max discrepancy {worst:.2e}")

print("=" * 78)
print("5. Conserved and decaying quantities along the walk (d = 20, a = 0.1, pD = 0.8, gamma = 0.05)")
def trace(d, a, pD, gamma):
    q = exp(-gamma)
    D = np.zeros(d + 1); X = np.zeros(d + 1)
    D[1] = pD * q; X[0] = (1 - pD) * q
    rows = [(1, D.sum() + X.sum(), D.sum() - X.sum())]
    for t in range(2, d + 1):
        nD = (1 - a) * D + a * X; nX = (1 - a) * X + a * D
        D = np.zeros(d + 1); X = np.zeros(d + 1)
        D[1:] = nD[:-1] * q; X[:] = nX * q
        rows.append((t, D.sum() + X.sum(), D.sum() - X.sum()))
    return rows
for g in [0.0, 0.05]:
    rows = trace(20, 0.1, 0.8, g)
    devm = max(abs(m - exp(-g * t)) for t, m, _ in rows)
    devi = max(abs(i - exp(-g * t) * 0.6 * 0.8 ** (t - 1)) for t, _, i in rows)
    print(f"gamma={g}: |mass(t) - e^(-gamma t)| max {devm:.2e};  |imbalance(t) - e^(-gamma t)(2pD-1)(1-2a)^(t-1)| max {devi:.2e}")

print("=" * 78)
print("6. R9: emission needed per unit of target arrival (a = 0.1, gamma = 0.05)")
print(f"{'d':>4} | {'sharp: rem':>10} {'smear':>10} {'both':>10} | {'total: rem':>10} {'smear':>6} {'both':>8} |"
      f" {'mid cell: smear':>15} {'sqrt(2pi var)':>13}")
for d in [4, 16, 64, 256]:
    Ps = dist_dp(d, 0.1)
    mid_cell = Ps[d // 2]
    print(f"{d:>4} | {exp(gamma*d):>10.3f} {1/(0.9**(d-1)):>10.3f} {exp(gamma*d)/0.9**(d-1):>10.3f} | "
          f"{exp(gamma*d):>10.3f} {1.0:>6.2f} {exp(gamma*d):>8.3f} | {1/mid_cell:>15.3f} {sqrt(2*pi*var_formula(d,0.1)):>13.3f}")

print("=" * 78)
print("7. Other conventions for the session table (a = 0.1): switch before every step, (1-a)^d; continuum e^(-a d)")
for d in [4, 16, 64]:
    print(f"   d={d:3d}: (1-a)^d = {0.9**d:.5f};  e^(-a d) = {exp(-0.1*d):.5f}")
