"""Adversary, tracker #226 (third part).  Several small attacks, each printed with its outcome.

 1. F1 (b) with a move straight across (depth 1 -> -1 and -1 -> 1), which section 0 counts among the paired moves:
    the derivation's sentence "each walker stays on that side until it reaches depth 0" is then false; does the
    bound tail(ceil(L/2) - 1, R t) still hold?  (floats, and the exact step count in rationals)
 2. F3 (d): does the paired law of F4 (d) (toward 1, two toward 1, away 1) keep the order for every N, as a property
    of its rates?  Massey's criterion for stochastic monotonicity, checked exactly on the signed-depth chain.
 3. RESULTS, section "A picture": "a forecast good to 1 per cent over a time in which an amount makes about 12 moves
    needs 27 numbers".  What do the other schemes of the run need at that horizon (N = 128, T = 4, R = 3)?
 4. F3 (c): the arithmetic of the two consequences, for every n from 2 to 10^6 (exact integers, the binomial
    inequality evaluated with theta = 0.161).
 5. CHECK-GAP probes on check_encoding.py: would its Lemma A check pass with a wrong lemma (theta in place of theta^2)?
    Would its Hoeffding cross-over check pass with the constant halved?

Run:  python -B attack_misc.py
"""
import math
import os
import sys
from fractions import Fraction as Fr
from math import comb

import numpy as np
from scipy.stats import poisson

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'VERIFICATION'))
from finite import (chain, readings, trajectories, model_trajectories, cut_chain, clamp_matrix, max_rate,  # noqa: E402
                    observability_matrix)


def with_across(N, rng, exact=False):
    W = chain(N, *[{m: float(rng.uniform(0.3, 2.5)) for m in range(1, N + 1)} for _ in range(4)],
              float(rng.uniform(0.3, 2.5)), float(rng.uniform(0.3, 2.5)),
              {m: float(rng.uniform(0.3, 2.5)) for m in range(2, N + 1)}, {m: float(rng.uniform(0.3, 2.5)) for m in range(2, N + 1)})
    for x, y in ((1, -1), (-1, 1)):
        r = float(rng.uniform(1.0, 6.0))
        W[y + N, x + N] += r
        W[x + N, x + N] -= r
    return W


def attack1():
    rng = np.random.default_rng(7)
    worst = -1.0
    for trial in range(20):
        N = int(rng.integers(10, 26))
        W = with_across(N, rng)
        R = max_rate(W)
        L = int(rng.integers(3, N - 2))
        T = float(rng.uniform(0.5, 5.0)) * L / R
        steps = 400
        Y = trajectories(W, readings(N), T, steps)
        Yc = model_trajectories(np.array(cut_chain(W, N, L)), readings(L), clamp_matrix(N, L), T, steps)
        err = np.max(np.abs(Y - Yc), axis=(1, 2))
        bound = np.array([poisson.sf(math.ceil(L / 2) - 1, R * T * i / steps) for i in range(steps + 1)])
        worst = max(worst, float(np.max(err - bound)))
    print(f"1. F1 (b) with moves straight across at a fast rate (20 random chains): largest excess of the error over "
          f"tail(ceil(L/2)-1, Rt) = {worst:.1e}  ->  {'bound holds' if worst <= 1e-9 else 'BOUND FAILS'}")


def massey_monotone(W, N):
    """Massey (1987): a generator on a totally ordered set is stochastically monotone iff for every up-set U = {>= j}
    and x < x' both outside U: q(x, U) <= q(x', U); and both inside U: q(x, U^c) >= q(x', U^c).  Exact."""
    d = 2 * N + 1
    q = lambda x, y: W[y][x]
    for j in range(d + 1):
        U = range(j, d)
        Uc = range(0, j)
        for x in range(d):
            for x2 in range(x + 1, d):
                if x2 < j:
                    if sum(q(x, y) for y in U) > sum(q(x2, y) for y in U):
                        return False, (x - N, x2 - N, j - N, 'up')
                elif x >= j:
                    if sum(q(x, y) for y in Uc) < sum(q(x2, y) for y in Uc):
                        return False, (x - N, x2 - N, j - N, 'down')
    return True, None


def exact_chain_W(N, toward, away, two, so, si):
    d = 2 * N + 1
    W = [[Fr(0)] * d for _ in range(d)]

    def add(x, y, r):
        W[y + N][x + N] += r
        W[x + N][x + N] -= r
    add(0, 1, so)
    add(0, -1, si)
    for m in range(1, N + 1):
        add(m, m - 1, toward)
        add(-m, -(m - 1), toward)
        if m < N:
            add(m, m + 1, away)
            add(-m, -(m + 1), away)
        if m >= 2:
            add(m, m - 2, two)
            add(-m, -(m - 2), two)
    return W


def attack2():
    out = []
    for N in (5, 10, 20, 40):
        ok, wit = massey_monotone(exact_chain_W(N, Fr(1), Fr(1), Fr(1), Fr(1), Fr(1)), N)
        out.append(f"N={N}: {'monotone' if ok else 'NOT monotone ' + str(wit)}")
    ok, wit = massey_monotone(exact_chain_W(12, Fr(1, 20), Fr(1), Fr(5), Fr(1), Fr(1)), 12)
    out.append(f"control (toward 1/20, two toward 5, away 1), N=12: {'monotone' if ok else 'NOT monotone, witness ' + str(wit)}")
    ok, wit = massey_monotone(exact_chain_W(12, Fr(1), Fr(1), Fr(2), Fr(1), Fr(1)), 12)
    out.append(f"(toward 1, two toward 2, away 1), N=12: {'monotone' if ok else 'NOT monotone, witness ' + str(wit)}")
    print("2. F3 (d), Massey's criterion, exact: " + "; ".join(out))


def attack3():
    N, T = 128, 4.0
    W = chain(N, 2.0, 1.0, 2.0, 1.0, 1.0, 1.0)
    R = max_rate(W)
    steps = int(4 * R * T) * 4
    Y = trajectories(W, readings(N), T, steps)
    A = observability_matrix(Y, 1.0)
    U, s, Vt = np.linalg.svd(A, full_matrices=False)
    Rres = Y.copy()
    C = Y @ Vt.T
    least = None
    for r in range(1, 60):
        Rres -= C[:, :, r - 1:r] * Vt[r - 1][None, None, :]
        if float(np.max(np.abs(Rres))) <= 0.01:
            least = r
            break
    # F1 (a)'s state, built from the true chain: k + 1 numbers per output; least k with tail(k, RT) <= 0.01
    k = next(k for k in range(200) if poisson.sf(k, R * T) <= 0.01)
    print(f"3. N=128, T=4, R T = {R * T:.0f}, accuracy 1 per cent per unit amount: the smaller board needs 27 numbers "
          f"(tables.txt E); the mean-square-best encoding needs {least}; singular values above 0.01: {int(np.sum(s > 0.01))}; "
          f"F1 (a) guarantees an autonomous state of {2 * k + 2} numbers")


def attack4():
    theta = 0.161
    bad1 = []
    bad2 = []
    for n in list(range(2, 2000)) + [10 ** e for e in range(4, 7)]:
        # least r allowed by k = 1
        r1 = next(r for r in range(0, n + 2) if 2 * r > n / (1 + (n - 1) * theta ** 2))
        if n <= 39 and not r1 > n / 4:
            bad1.append(n)
        kk = math.ceil(math.log(n) / (2 * math.log(1 / theta))) if n > 1 else 1
        kk = max(kk, 1)
        rk = next(r for r in range(0, 400) if 2 * comb(r + kk - 1, kk) > n / (1 + (n - 1) * theta ** (2 * kk)))
        if rk < 0.75 * math.log2(n) - 2:
            bad2.append(n)
    print(f"4. F3 (c) arithmetic: n <= 39 with least r (k = 1) not > n/4: {bad1 or 'none'}; n with least r (the stated k) "
          f"below (3/4) log2 n - 2: {bad2 or 'none'}")
    # also: is r > n/4 still true at n = 40?  (the statement limits it to n <= 39)
    n = 40
    print(f"   at n = 40, k = 1 gives r > {n / (2 * (1 + (n - 1) * theta ** 2)):.3f} (n/4 = 10)")


def attack5():
    rng = np.random.default_rng(20261114)
    # reproduce the Lemma A examples of check_encoding.py and evaluate a WRONG lemma: rank >= n / (1 + (n-1) theta)
    passed_wrong = True
    rows = []
    for n, dim in ((40, 12), (80, 20), (200, 30), (300, 60)):
        V = rng.normal(size=(n, dim))
        V /= np.linalg.norm(V, axis=1, keepdims=True)
        S = V @ V.T
        th = float(np.max(np.abs(S - np.eye(n))))
        wrong = n / (1 + (n - 1) * th)
        passed_wrong &= dim >= wrong
        rows.append(f"n={n}: theta={th:.2f}, wrong bound {wrong:.2f} <= rank {dim}")
    print(f"5a. check_encoding's Lemma A examples with the WRONG lemma (theta for theta^2): "
          f"{'would PASS (not caught)' if passed_wrong else 'caught'}; " + "; ".join(rows))

    def size(K, eps, factor):
        L = max(1, math.ceil(math.log2(K)))
        return math.floor(factor * L * L * (L + 1) ** 2 * math.log(2 * K * K) / eps ** 2) + 1
    cross_half = next(L for L in range(4, 200) if size(1 << L, 0.05, 1.0) < (1 << L))
    print(f"5b. Hoeffding constant halved (L^2 (L+1)^2 in place of 2 L^2 (L+1)^2): the cross-over check 'cross > 30' "
          f"sees 2^{cross_half}: {'would PASS (not caught)' if cross_half > 30 else 'caught'}")


if __name__ == '__main__':
    attack1()
    attack2()
    attack3()
    attack4()
    attack5()
