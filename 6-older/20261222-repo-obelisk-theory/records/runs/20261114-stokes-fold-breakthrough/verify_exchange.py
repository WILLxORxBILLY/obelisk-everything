#!/usr/bin/env python
"""verify_exchange.py: checks for the exchange-law question of tracker #225 (third continuation).
The statements it checks are in EXCHANGE-LAW.md.

Agent-written, 2026-11-14. Checked numbers show the arithmetic is right; they do not show that
any model here is the theory. The exchange laws below are examples, not candidates.

Run:  /Users/will/Developer/obelisk/package/.venv/bin/python -B verify_exchange.py

The model, at one depth. The interface there is a ring of angles. `a` is the outside's amount at
the ring (under Archimedes' map: the value the half ball's field tends to as the centre line is
approached from each direction). `c` is the inside's amount at the ring (under the fold: the
value on the hemisphere's circle of that depth, for a fully folded inside). Both spread round
the ring (rates De, Di) and exchange at rate k(angle) (a - c), with k = k0 + 2 k1 cos(angle).
States are written in cosine modes 0..M. Each planted error must make its check fail.
"""
from __future__ import annotations

import math
import sys

import numpy as np
from scipy.linalg import expm


def generator(M, De, Di, k0, k1):
    """Full law on (a_0..a_M, c_0..c_M)."""
    n = M + 1
    K = np.zeros((n, n))                      # (k d)_m in cosine modes
    for m in range(n):
        K[m, m] = k0
        if m + 1 < n:
            K[m, m + 1] = k1
        if m >= 1:
            K[m, m - 1] = 2 * k1 if m == 1 else k1
    L = np.zeros((2 * n, 2 * n))
    lap = np.diag([m * m for m in range(n)])
    L[:n, :n] = -De * lap - K
    L[:n, n:] = K
    L[n:, :n] = K
    L[n:, n:] = -Di * lap - K
    return L


def split(L, M):
    n = M + 1
    seen = [0, n]
    hid = [i for i in range(2 * n) if i not in seen]
    return (L[np.ix_(seen, seen)], L[np.ix_(seen, hid)], L[np.ix_(hid, seen)], L[np.ix_(hid, hid)], seen, hid)


def volterra(Lss, kern, x0, T, dt):
    """x' = Lss x + integral_0^t kern(t - s) x(s) ds, by Heun steps with trapezoid memory."""
    N = int(round(T / dt))
    Ks = [kern(i * dt) for i in range(N + 1)]
    xs = [np.array(x0, dtype=float)]

    def mem(i, xi):
        hist = xs[:i] + [xi]
        tot = sum(Ks[i - j] @ hist[j] for j in range(i + 1))
        tot -= 0.5 * (Ks[i] @ hist[0] + Ks[0] @ hist[i])
        return tot * dt
    f_prev = Lss @ xs[0]
    for i in range(1, N + 1):
        pred = xs[-1] + dt * f_prev
        f_new = Lss @ pred + mem(i, pred)
        corr = xs[-1] + 0.5 * dt * (f_prev + f_new)
        f_prev = Lss @ corr + mem(i, corr)
        xs.append(corr)
    return np.array(xs)


CLAIM = {
    "lead_kernel": lambda k1, gamma, tau: 8 * k1 ** 2 * math.exp(-gamma * tau),      # in the equation for a_0 - c_0, De = Di = D
    "gamma": lambda D, k0: D + 2 * k0,
    "exchange_rate": lambda k0, k1, D: ((D + 4 * k0) - math.sqrt(D * D + 32 * k1 ** 2)) / 2,   # root of rate = 2 k0 - 8 k1^2 / (D + 2 k0 - rate)
    "fast_spreading_rate": lambda k0, k1, D: 2 * k0 - 8 * k1 ** 2 / (D + 2 * k0),              # the same with the memory read as instant
    "depth_kernel": lambda k, ex, tau: (k * k / 4) * math.exp(-(2 * ex + k / 2) * tau),  # return from the top of a two-cell column
}


def ex01(C):
    """Axial symmetry of a linear law is enough: the angle-averaged pair has its own law and
    the other angular modes never reach it. A law that is not linear in the amounts fails."""
    M = 6
    L = generator(M, 0.7, 1.3, 0.9, 0.0)
    n = M + 1
    rng = np.random.default_rng(1)
    x = rng.uniform(0, 1, 2 * n)
    y = x.copy()
    y[1:n] = rng.uniform(0, 1, n - 1)
    y[n + 1:] = rng.uniform(0, 1, n - 1)                    # same angle averages, different angular modes
    worst = max(np.max(np.abs((expm(t * L) @ x)[[0, n]] - (expm(t * L) @ y)[[0, n]])) for t in (0.3, 1.0, 3.0))
    th = np.linspace(0, 2 * math.pi, 400, endpoint=False)
    a1, c1 = 0.5 + 0.0 * th, 0.4 + 0.0 * th
    a2, c2 = 0.5 + 0.3 * np.cos(th), 0.4 + 0.3 * np.cos(th)  # same averages
    linear_gap = abs(np.mean(a1 - c1) - np.mean(a2 - c2))
    bilinear_gap = abs(np.mean(a1 * (1 - c1)) - np.mean(a2 * (1 - c2)))
    return worst < 1e-12 and linear_gap < 1e-12 and abs(bilinear_gap - 0.045) < 1e-9, f"linear symmetric law: averages unaffected by other modes ({worst:.1e}); bilinear law: mean exchange differs by {bilinear_gap:.3f}"


def ex02(C):
    """An exchange rate that varies with angle couples the average to the other modes. Removing
    them leaves an exact law with memory; it reproduces the full law and conserves the total."""
    M, De, Di, k0, k1 = 12, 0.7, 1.3, 0.9, 0.35
    L = generator(M, De, Di, k0, k1)
    Lss, Lsh, Lhs, Lhh, seen, hid = split(L, M)
    kern = lambda tau: Lsh @ expm(tau * Lhh) @ Lhs
    x0 = np.array([1.0, 0.2])
    full0 = np.zeros(2 * (M + 1))
    full0[seen] = x0
    T, dt = 2.0, 0.005
    xs = volterra(Lss, kern, x0, T, dt)
    exact = np.array([(expm(i * dt * L) @ full0)[seen] for i in range(0, int(T / dt) + 1, 40)])
    worst = float(np.max(np.abs(xs[::40] - exact)))
    drift = float(np.max(np.abs(xs.sum(axis=1) - x0.sum())))
    no_memory = float(np.max(np.abs(np.array([expm(i * dt * Lss) @ x0 for i in range(0, int(T / dt) + 1, 40)]) - exact)))
    return worst < 2e-4 and drift < 1e-9 and no_memory > 0.01, f"law with memory against the full law: {worst:.1e}; total drift {drift:.1e}; the same law without memory misses by {no_memory:.3f}"


def ex03(C):
    """With equal spreading on both sides the difference a_0 - c_0 obeys one equation whose
    kernel is 8 k1^2 exp(-(D + 2 k0) tau) to leading order; its long-time rate is the
    full law's slowest exchange rate up to k1^4."""
    D, k0 = 1.1, 0.9
    out = []
    for k1 in (0.05, 0.1):
        M = 10
        L = generator(M, D, D, k0, k1)
        Lss, Lsh, Lhs, Lhh, seen, hid = split(L, M)
        gamma = C["gamma"](D, k0)
        w = np.array([1.0, -1.0])
        gaps = []
        for tau in (0.0, 0.3, 1.0):
            Kd = float(w @ (Lsh @ expm(tau * Lhh) @ Lhs) @ w) / 2          # kernel acting on d0 = a0 - c0
            gaps.append(abs(Kd - C["lead_kernel"](k1, gamma, tau)) / (8 * k1 ** 2))
        ev = -np.linalg.eigvals(L).real
        want = C["exchange_rate"](k0, k1, D)
        out.append((max(gaps), float(np.min(np.abs(ev - want)))))          # the full law has a rate this close to the claimed one
    ratio_k = out[1][0] / out[0][0]
    ratio_r = out[1][1] / out[0][1]
    big = generator(10, 400.0, 400.0, k0, 0.1)
    fast = float(np.min(np.abs(-np.linalg.eigvals(big).real - C["fast_spreading_rate"](k0, 0.1, 400.0))))
    return out[0][0] < 0.02 and 3 < ratio_k < 5 and 12 < ratio_r < 20 and out[1][1] < 1e-3 and fast < 1e-6, f"kernel error falls as k1^2 (ratio {ratio_k:.1f} for doubling k1), rate error as k1^4 (ratio {ratio_r:.1f})"


def ex04(C):
    """Depth. A two-cell column (top, bottom; exchange `ex` each way) returning to the outside
    from its top only at rate k: in terms of the column's total n the return is (k/2) n minus a
    memory term with kernel (k^2/4) exp(-(2 ex + k/2) tau) acting on n."""
    k, exr = 0.8, 0.6
    L = np.array([[-k - exr, exr], [exr, -exr]])
    x0 = np.array([0.5, 0.5])                                # starts level: nothing hidden
    dt, T = 0.002, 3.0
    N = int(T / dt)
    ns, ret = [], []
    for i in range(N + 1):
        x = expm(i * dt * L) @ x0
        ns.append(x.sum())
        ret.append(k * x[0])
    ns, ret = np.array(ns), np.array(ret)
    worst = 0.0
    for i in (300, 800, 1500):
        ker = np.array([C["depth_kernel"](k, exr, (i - j) * dt) for j in range(i + 1)])
        integral = (np.sum(ker * ns[:i + 1]) - 0.5 * (ker[0] * ns[0] + ker[-1] * ns[i])) * dt
        worst = max(worst, abs(ret[i] - ((k / 2) * ns[i] - integral)))
    return worst < 1e-5, f"return from the top = (k/2) total - memory term: {worst:.1e}"


CHECKS = [("EX-01", ex01), ("EX-02", ex02), ("EX-03", ex03), ("EX-04", ex04)]
MUTANTS = [
    ("ME-a", "leading kernel with 4 k1^2", "lead_kernel", lambda k1, g, t: 4 * k1 ** 2 * math.exp(-g * t), "EX-03"),
    ("ME-b", "memory time from D + k0", "gamma", lambda D, k0: D + k0, "EX-03"),
    ("ME-c", "long-time rate raised, not lowered, by the variation", "exchange_rate", lambda k0, k1, D: ((D + 4 * k0) + math.sqrt(D * D + 32 * k1 ** 2)) / 2, "EX-03"),
    ("ME-f", "memory read as instant when spreading is not fast", "exchange_rate", lambda k0, k1, D: 2 * k0 - 8 * k1 ** 2 / (D + 2 * k0), "EX-03"),
    ("ME-d", "depth kernel decaying at 2 ex only", "depth_kernel", lambda k, ex, t: (k * k / 4) * math.exp(-2 * ex * t), "EX-04"),
    ("ME-e", "depth kernel with k^2/2", "depth_kernel", lambda k, ex, t: (k * k / 2) * math.exp(-(2 * ex + k / 2) * t), "EX-04"),
]


def main():
    fails = 0
    fn = dict(CHECKS)
    for cid, f in CHECKS:
        ok, msg = f(CLAIM)
        fails += not ok
        print(f"{'PASS' if ok else 'FAIL'}  {cid}  {msg}")
    missed = 0
    if not fails:
        for name, what, key, val, target in MUTANTS:
            C = dict(CLAIM)
            C[key] = val
            ok, _ = fn[target](C)
            missed += ok
            print(f"{'MISSED' if ok else 'CAUGHT'}  {name}  {what}  -> {target}")
    print(f"checks: {len(CHECKS) - fails} of {len(CHECKS)} pass; planted errors: {len(MUTANTS) - missed} of {len(MUTANTS)} caught")
    return 1 if (fails or missed) else 0


if __name__ == "__main__":
    sys.exit(main())
