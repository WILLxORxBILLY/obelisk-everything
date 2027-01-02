"""Statement F1: over a fixed horizon the cost is bounded, whatever the number of bands.

tracker #226 (third part).  Agent-written 2026-11-14.  Candidate mathematics about the records' encoding; adopts
nothing.  Exact rational arithmetic where marked "exact"; everything else floating point.

R is the largest total rate out of a state of the chain; tail(k, x) = P(Poisson(x) > k).

F1 (b).  A chain on the depths -N..N in which a move changes the depth by at most q (q = 1: links, laws the same all
along the surface; q = 2: the same with paired moves).  Cut it at depth L: put everything beyond +-L on +-L.  Then,
from every unit amount, each of the two side amounts of the cut chain differs from the true one by at most
tail(ceil(L/q) - 1, R t) at every time t.  The exact core: for fewer than ceil(L/q) steps of the uniformized chain
the two agree exactly.
F1 (a).  For any chain and any reading h with values in [-1, 1]: the k + 1 numbers h, hP, .., hP^k of the pattern
at time 0 (P = I + W/R) give the reading at time t within tail(k, R t), through the fixed rule sum_j pois_j(Rt) hP^j.
F1 (c).  The squares of the singular values of the finite-horizon observability operator beyond the first 2L + 3
add up to at most 4 sum_{m > L} tail(ceil(m/q) - 1, R T)^2  (for q = 1 this is 4 sum_{j >= L} tail(j, R T)^2).

Run:  python -B check_horizon.py
"""
import math
import random
import sys
from fractions import Fraction as F

import numpy as np

from finite import (Tally, chain, readings, max_rate, trajectories, observability_matrix, cut_chain, clamp_matrix,
                    model_trajectories, poisson_tail)


def exact_chain(N, rng, paired):
    """A chain on depths -N..N with random rational rates: one depth at a time, and, if paired, also two depths
    toward the surface row."""
    d = 2 * N + 1
    W = [[F(0)] * d for _ in range(d)]
    rnd = lambda: F(rng.randint(1, 9), rng.randint(1, 4))

    def add(x, y):
        r = rnd()
        W[y + N][x + N] += r
        W[x + N][x + N] -= r
    add(0, 1)
    add(0, -1)
    for m in range(1, N + 1):
        add(m, m - 1)
        add(-m, -(m - 1))
        if m < N:
            add(m, m + 1)
            add(-m, -(m + 1))
        if paired and m >= 2:
            add(m, m - 2)
            add(-m, -(m - 2))
    return W


def steps_agree(W, N, L, q, upto):
    """Exact: for j = 0..upto, does 'on the outside after j steps' agree between the true chain started at depth m
    and the cut chain started at the clamped depth, for every m?  Returns the list of booleans."""
    d = 2 * N + 1
    R = max(-W[k][k] for k in range(d))
    P = [[(F(1) if y == x else F(0)) + W[y][x] / R for x in range(d)] for y in range(d)]
    Wc = cut_chain(W, N, L)
    dc = 2 * L + 1
    Pc = [[(F(1) if y == x else F(0)) + Wc[y][x] / R for x in range(dc)] for y in range(dc)]
    h = [F(1) if m > 0 else F(0) for m in range(-N, N + 1)]
    hc = [F(1) if m > 0 else F(0) for m in range(-L, L + 1)]
    clamp = lambda m: max(-L, min(L, m))
    out = []
    for j in range(upto + 1):
        out.append(all(h[m + N] == hc[clamp(m) + L] for m in range(-N, N + 1)))
        h = [sum(h[y] * P[y][x] for y in range(d)) for x in range(d)]
        hc = [sum(hc[y] * Pc[y][x] for y in range(dc)) for x in range(dc)]
    return out


def float_chain(N, rng, kind):
    u = lambda: float(rng.uniform(0.25, 3.0))
    if kind == 'links':
        return chain(N, {m: u() for m in range(1, N + 1)}, {m: u() for m in range(1, N + 1)},
                     {m: u() for m in range(1, N + 1)}, {m: u() for m in range(1, N + 1)}, u(), u()), 1
    return chain(N, {m: u() for m in range(1, N + 1)}, {m: u() for m in range(1, N + 1)},
                 {m: u() for m in range(1, N + 1)}, {m: u() for m in range(1, N + 1)}, u(), u(),
                 {m: u() for m in range(2, N + 1)}, {m: u() for m in range(2, N + 1)}), 2


def main():
    T = Tally("check_horizon")
    rng = random.Random(20261114)
    nrng = np.random.default_rng(20261114)
    print("F1 (b), the exact core")
    for N, L, paired in ((6, 3, False), (7, 4, False), (9, 5, False), (8, 4, True), (9, 5, True), (10, 6, True)):
        q = 2 if paired else 1
        need = math.ceil(L / q)
        W = exact_chain(N, rng, paired)
        agree = steps_agree(W, N, L, q, need)
        T.check(f"N={N}, cut at {L}, moves of at most {q} depth(s) (exact): for fewer than {need} steps the true chain and the cut chain "
                f"agree on 'is on the outside' from every start; at {need} steps they differ", all(agree[:need]) and not agree[need])
    print("F1 (b), every time and every start (floats)")
    worst = 0.0
    for trial in range(12):
        kind = 'links' if trial % 2 == 0 else 'paired'
        N = int(nrng.integers(10, 30))
        W, q = float_chain(N, nrng, kind)
        R = max_rate(W)
        L = int(nrng.integers(3, N - 2))
        Tm = float(nrng.uniform(0.5, 6.0)) * L / R
        steps = int(max(200, 20 * R * Tm))
        Y = trajectories(W, readings(N), Tm, steps)
        Yc = model_trajectories(np.array(cut_chain(W, N, L)), readings(L), clamp_matrix(N, L), Tm, steps)
        err = np.max(np.abs(Y - Yc), axis=(1, 2))
        bound = np.array([poisson_tail(R * Tm * i / steps, math.ceil(L / q) - 1) for i in range(steps + 1)])
        worst = max(worst, float(np.max(err - bound)))
    T.check("12 random chains (6 with paired moves), random cut and horizon: at every time the cut chain's two side amounts are within "
            "tail(ceil(L/q)-1, R t) of the true ones, from every unit amount", worst <= 1e-9, f"largest excess {worst:.1e}")
    print("F1 (a), any chain (floats)")
    worst = 0.0
    for trial in range(10):
        d = int(nrng.integers(5, 40))
        Wg = nrng.uniform(0, 1, (d, d)) * (nrng.uniform(0, 1, (d, d)) < 0.3)
        np.fill_diagonal(Wg, 0.0)
        Wg = Wg - np.diag(Wg.sum(axis=0))
        R = max_rate(Wg)
        h = nrng.uniform(-1, 1, (1, d))
        k = int(nrng.integers(1, 12))
        Tm = float(nrng.uniform(0.2, 2.0)) * k / R
        steps = 400
        Y = trajectories(Wg, h, Tm, steps)[:, 0, :]
        P = np.eye(d) + Wg / R
        rows = [h[0]]
        for j in range(k):
            rows.append(rows[-1] @ P)
        from scipy.stats import poisson
        approx = np.array([sum(poisson.pmf(j, R * Tm * i / steps) * rows[j] for j in range(k + 1)) for i in range(steps + 1)])
        bound = np.array([poisson_tail(R * Tm * i / steps, k) for i in range(steps + 1)])
        worst = max(worst, float(np.max(np.max(np.abs(Y - approx), axis=1) - bound)))
    T.check("10 random chains with arbitrary moves, a random reading with values in [-1, 1]: the k+1 numbers h, hP, .., hP^k give the "
            "reading at every time within tail(k, R t)", worst <= 1e-9, f"largest excess {worst:.1e}")
    print("F1 (c) and the answer to the question: the approximate rank does not grow with the number of bands (floats)")
    for name, mk, q in (("steady transport toward the surface row (toward 2, away 1)", lambda N: chain(N, 2.0, 1.0, 2.0, 1.0, 1.0, 1.0), 1),
                        ("no net transport (1, 1)", lambda N: chain(N, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0), 1),
                        ("transport away from the surface row (toward 1, away 2)", lambda N: chain(N, 1.0, 2.0, 1.0, 2.0, 1.0, 1.0), 1),
                        ("with paired moves (toward 1, two depths toward 1, away 1)",
                         lambda N: chain(N, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0), 2)):
        Th = 4.0
        table = {}
        tails_ok = True
        counts_ok = True
        for N in (16, 32, 64, 128, 256):
            W = mk(N)
            R = max_rate(W)
            steps = int(12 * R * Th)
            Y = trajectories(W, readings(N), Th, steps)
            s = np.linalg.svd(observability_matrix(Y, Th), compute_uv=False)
            table[N + 1] = [int(np.sum(s > e)) for e in (1e-1, 1e-2, 1e-3)]
            for L in (8, 12, 20, 28, 40):
                if 2 * L + 3 < len(s):
                    lhs = float(np.sum(s[2 * L + 3:] ** 2))
                    rhs = 4 * sum(poisson_tail(R * Th, math.ceil(m / q) - 1) ** 2 for m in range(L + 1, L + 800))
                    tails_ok &= lhs <= rhs + 1e-12
            for e, got in zip((1e-1, 1e-2, 1e-3), table[N + 1]):
                if q == 1:
                    cap = 2 * math.ceil(math.e * R * Th + math.log(2.2 / e)) + 1
                else:
                    cap = 4 * math.ceil(math.e * R * Th + math.log(3.1 / e)) - 1
                counts_ok &= got <= cap
        vals = list(table.values())
        T.check(f"{name}, horizon 4: the numbers of singular values above 0.1, 0.01, 0.001 are the same for 33, 65, 129 and 257 "
                f"bands ({vals[-1]}); the tail bound of F1 (c) holds; the counts are below the stated limit",
                vals[1] == vals[2] == vals[3] == vals[4] and tails_ok and counts_ok, str(table))
    print("F1 (c): the two constants")
    c1, c2 = 4 / (1 - math.exp(-2)), 8 / (1 - math.exp(-2))
    T.check("4/(1 - e^-2) <= 2.2^2 and 8/(1 - e^-2) <= 3.1^2, which is what turns the tail bounds into the two limits on the "
            "number of singular values", c1 <= 2.2 ** 2 and c2 <= 3.1 ** 2, f"{c1:.3f} <= {2.2 ** 2:.2f}; {c2:.3f} <= {3.1 ** 2:.2f}")
    worst = 0.0
    for x in (0.5, 2.0, 7.0, 12.0, 40.0):
        for e in (0.2, 0.05, 0.01, 0.001):
            L = math.ceil(math.e * x + math.log(2.2 / e)) - 1
            worst = max(worst, 4 * sum(poisson_tail(x, j) ** 2 for j in range(L, L + 600)) / e ** 2)
            K0 = math.ceil(math.e * x + math.log(3.1 / e)) - 1
            worst = max(worst, 4 * sum(poisson_tail(x, math.ceil(m / 2) - 1) ** 2 for m in range(2 * K0 + 1, 2 * K0 + 1200)) / e ** 2)
    T.check("for horizons of 0.5 to 40 moves and accuracies 0.2 to 0.001: with L + 1 = ceil(e RT + ln(2.2/eps)) the tail sum of "
            "(c) is at most eps^2, and likewise with paired moves and 3.1", worst <= 1.0, f"largest ratio to eps^2: {worst:.2e}")
    print("    planted errors")
    T.planted("the constants 2.1 and 3.0 in place of 2.2 and 3.1", c1 <= 2.1 ** 2 or c2 <= 3.0 ** 2)
    W = exact_chain(8, rng, True)
    agree = steps_agree(W, 8, 4, 2, 4)
    T.planted("with paired moves the cut chain agrees for as many steps as with links (ceil(L/2) is not needed)", all(agree[:4]))
    N = 20
    W, q = float_chain(N, nrng, 'links')
    R = max_rate(W)
    L, Tm = 6, 3.0 * 6 / R
    steps = 600
    Y = trajectories(W, readings(N), Tm, steps)
    Yc = model_trajectories(np.array(cut_chain(W, N, L)), readings(L), clamp_matrix(N, L), Tm, steps)
    err = np.max(np.abs(Y - Yc), axis=(1, 2))
    wrong = np.array([poisson_tail(R * Tm * i / steps, L + 3) for i in range(steps + 1)])
    T.planted("the bound with four more steps credited than the cut allows", bool(np.all(err <= wrong + 1e-12)))
    return 0 if T.summary() else 1


if __name__ == '__main__':
    sys.exit(main())
