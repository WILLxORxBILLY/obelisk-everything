"""Statement F2: amounts that arrive late cannot be forecast by a small state without oscillation.

tracker #226 (third part).  Agent-written 2026-11-14.  Floating point.  Candidate mathematics about the records'
encoding; adopts nothing.

F2 (a) (general).  Let g(t) be one side's amount at time t from some pattern of total amount 1, and suppose
g(t1) - g(t2) >= Delta for some 0 < t1 < t2.  Let an autonomous linear state of r numbers whose law has only real
rates of decay or growth (no oscillation) forecast g within eps on [0, t1 + t2].  Then
        2r - 1  >=  (Delta - 2 eps) t1 / ((1 + eps) (t2 - t1)).
It rests on the inequality of Borwein and Erdelyi for sums of exponentials with real exponents: for
f = a_0 + sum_{j=1..n} a_j exp(l_j t) and a < y < b,  |f'(y)| <= (2n - 1) / min(y - a, b - y) * max_[a,b] |f|.

F2 (b) (laws with steady transport toward the surface row).  Totals a toward and b away at every depth of the
outside, a > b >= 0; N depths; a unit amount at depth m; s > 0 with delta = s sqrt((a+b)/((a-b) m)) <= 1/2;
t1 = (1 - delta) m/(a-b), t2 = (1 + delta) m/(a-b); eta_0 = the largest amount found on the outside, at any time of
the horizon, from a unit amount on the surface row; pi_0 = the share of the surface row in the pattern at rest.  Then
        g(t) >= 1 - 1/s^2 - (b/a)^(N-m)  for t <= t1,      g(t) <= eta_0 + (1 + delta)/s^2  for t >= t2,      eta_0 <= 1 - pi_0.

Run:  python -B check_delay.py
"""
import math
import sys

import numpy as np

from finite import Tally, chain, readings, max_rate, trajectories


def be_ratio(lams, coef, a0, grid=4001):
    """max over y in (0, 1) of |f'(y)| min(y, 1-y) / max_[0,1] |f|  for f = a0 + sum coef_j exp(lams_j t)."""
    t = np.linspace(0.0, 1.0, grid)
    E = np.exp(np.outer(t, lams))
    f = a0 + E @ coef
    df = E @ (coef * lams)
    top = np.max(np.abs(f))
    return float(np.max(np.abs(df) * np.minimum(t, 1 - t)) / top)


def cheb_sum(n, h):
    """A sum of n exponentials and a constant that is the Chebyshev polynomial of degree n in exp(h t), on [0, 1]."""
    # T_n(u), u = (2 x - 1 - e^h) / (e^h - 1), x = e^{h t}: a polynomial of degree n in x
    from numpy.polynomial import chebyshev, polynomial
    c = chebyshev.cheb2poly([0] * n + [1])                   # T_n in powers of u
    eh = math.exp(h)
    lin = np.array([-(1 + eh) / (eh - 1), 2 / (eh - 1)])     # u as a polynomial in x
    p = np.zeros(1)
    for k in range(n, -1, -1):
        p = polynomial.polyadd(polynomial.polymul(p, lin), [c[k]])
    return np.array([j * h for j in range(1, n + 1)]), p[1:], p[0]


def inward(N, a=2.0, b=1.0, so=1.0, si=1.0):
    return chain(N, a, b, a, b, so, si)


def lemma_bound(g, times, eps):
    """sup over t1 < t2 with t1 + t2 <= last time of (g(t1) - g(t2) - 2 eps) t1 / ((1 + eps)(t2 - t1)): the lower bound
    of F2 (a) on 2r - 1, from a computed trajectory."""
    best = 0.0
    idx = np.arange(len(times))
    for i in idx[1::4]:
        t1 = times[i]
        js = idx[(times > t1) & (times <= times[-1] - t1)]
        if len(js) == 0:
            continue
        vals = (g[i] - g[js] - 2 * eps) * t1 / ((1 + eps) * (times[js] - t1))
        best = max(best, float(np.max(vals)))
    return best


def main():
    T = Tally("check_delay")
    rng = np.random.default_rng(20261114)
    print("the inequality of Borwein and Erdelyi, tried on sums of real exponentials")
    worst = {}
    for n in (1, 2, 3, 5, 8):
        w = 0.0
        for trial in range(400):
            lams = rng.uniform(-6, 6, n) * rng.choice([0.2, 1.0, 3.0])
            w = max(w, be_ratio(lams, rng.normal(size=n), rng.normal()))
        for h in (0.3, 1.0, 2.0):
            lams, coef, a0 = cheb_sum(n, h)
            w = max(w, be_ratio(lams, coef, a0))
        worst[n] = w
    T.check("n = 1, 2, 3, 5, 8: for 400 random sums and three Chebyshev-like sums each, |f'(y)| min(y, 1-y) / max|f| never exceeds 2n - 1",
            all(worst[n] <= 2 * n - 1 + 1e-9 for n in worst), str({n: round(v, 2) for n, v in worst.items()}))
    print("F2 (b): the two estimates for a unit amount at depth m, against the computed amounts")
    ok = True
    rows = []
    for N, m, s in ((150, 120, 3.0), (300, 290, 3.0), (250, 200, 4.0), (250, 240, 4.0), (400, 380, 5.0)):
        a, b = 2.0, 1.0
        W = inward(N, a, b)
        delta = s * math.sqrt((a + b) / ((a - b) * m))
        t1, t2 = (1 - delta) * m / (a - b), (1 + delta) * m / (a - b)
        steps = 2000
        Y = trajectories(W, readings(N), t2 * 1.5, steps)
        g = Y[:, 0, N + m]
        times = np.linspace(0, t2 * 1.5, steps + 1)
        g1 = float(np.min(g[times <= t1]))
        late = float(np.max(g[times >= t2]))
        eta0 = float(np.max(Y[:, 0, N]))                       # from a unit amount on the surface row, over the horizon
        w, V = np.linalg.eig(W)
        p = np.real(V[:, np.argmin(np.abs(w))])
        p = p / p.sum()
        pi0 = float(p[N])
        lo = 1 - 1 / s ** 2 - (b / a) ** (N - m)
        hi = eta0 + (1 + delta) / s ** 2
        ok &= delta <= 0.5 + 1e-12 and g1 >= lo - 1e-9 and late <= hi + 1e-9 and eta0 <= 1 - pi0 + 1e-9
        rows.append(f"N={N} m={m} s={s}: least g up to t1 = {g1:.3f} >= {lo:.3f}; max g after t2 = {late:.3f} <= {hi:.3f}; "
                    f"eta_0 = {eta0:.3f} <= 1 - pi_0 = {1 - pi0:.3f}")
    T.check("five cases (toward 2, away 1): up to the window the amount is still at least 1 - 1/s^2 - (b/a)^(N-m); after it, at most "
            "eta_0 + (1+delta)/s^2; and eta_0 <= 1 - pi_0", ok, "; ".join(rows))
    print("the fact used after the window: an amount on the surface row is, at every later time, on the surface row with probability")
    print("at least the surface row's share in the pattern at rest (chains with one-depth moves)")
    worst = 1.0
    for trial in range(20):
        N = int(rng.integers(3, 25))
        u = lambda: float(rng.uniform(0.2, 3.0))
        W = chain(N, {m: u() for m in range(1, N + 1)}, {m: u() for m in range(1, N + 1)}, {m: u() for m in range(1, N + 1)},
                  {m: u() for m in range(1, N + 1)}, u(), u())
        w, V = np.linalg.eig(W)
        p = np.real(V[:, np.argmin(np.abs(w))])
        p = p / p.sum()
        e0 = np.zeros((1, 2 * N + 1))
        e0[0, N] = 1.0
        Y = trajectories(W, e0, 60.0 / max_rate(W) * N, 3000)
        worst = min(worst, float(np.min(Y[:, 0, N]) - p[N]))
    T.check("20 random chains: the probability of being on the surface row never falls below its share at rest", worst >= -1e-9,
            f"smallest margin {worst:.2e}")
    print("F2 (a) evaluated on computed amounts: the lower bound on the number of numbers grows like the square root of the depth")
    table = {}
    for N in (32, 64, 128, 256, 512):
        W = inward(N)
        m = N - 6
        Th = 2.4 * m
        steps = 6000
        Y = trajectories(W, readings(N), Th, steps)
        times = np.linspace(0, Th, steps + 1)
        table[N] = lemma_bound(Y[:, 0, N + m], times, 0.01)
    ratios = [table[2 * N] / table[N] for N in (32, 64, 128, 256)]
    T.check("N = 32..512, accuracy 1 per cent, a unit amount six depths from the far corner, horizon 2.4 crossing times of that "
            "depth: the right-hand side of F2 (a), computed in floating point from the amounts, grows by a factor between 1.3 and 1.6 (the square root of 2 is 1.41) each time the number of depths "
            "doubles.  The bound itself is small: r >= (value + 1)/2",
            all(1.3 <= x <= 1.6 for x in ratios), str({N: round(v, 2) for N, v in table.items()}))
    print("    planted errors")
    lams, coef, a0 = cheb_sum(8, 1.0)
    T.planted("the inequality with the constant (n - 1)/4 in place of 2n - 1", be_ratio(lams, coef, a0) <= (8 - 1) / 4)
    N, m, s = 120, 100, 3.0
    a, b = 2.0, 1.0
    W = inward(N, a, b)
    delta = s * math.sqrt((a + b) / ((a - b) * m))
    t1 = (1 - delta / 6) * m / (a - b)
    Y = trajectories(W, readings(N), t1 * 2, 2000)
    g1 = float(np.interp(t1, np.linspace(0, 2 * t1, 2001), Y[:, 0, N + m]))
    T.planted("the first estimate of F2 (b) with a window six times narrower", g1 >= 1 - 1 / s ** 2 - (b / a) ** (N - m))
    return 0 if T.summary() else 1


if __name__ == '__main__':
    sys.exit(main())
