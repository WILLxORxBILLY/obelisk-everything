"""Regression check for the corrected Theorem 1 (b) (time-integrated form).

The independent review (review/REVIEW.md, finding 1; review/attack_b_counterexample.py) showed that (b) as first
written -- block counts with the bound tau(V) X / r -- is false: a block whose TOP depth carries most of the time
weight tau is not controlled by the greedy rule. Corrected statement (THEOREM.md (b)):
    (b-top)    cut counts at the block TOPS:  E int_0^T Var(m_t | M) dt <= tau(V) X / r
    (b-block)  block counts:                  E int_0^T Var(m_t | M) dt <= 3 tau(V) X / r
This script re-runs the reviewer's family (same construction, reimplemented here) and a random search, exactly
(product Binomial laws, dynamic programming), and checks both corrected bounds. It also records that the
reviewer's counterexample still exceeds the old bound, so the correction cannot silently regress.
Run: python -I check_b_corrected.py
"""
import os
import sys
import numpy as np
from scipy.linalg import expm
from scipy.stats import binom

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import greedy_blocks, trap_weights  # noqa: E402
from check_theorem1_exact import cond_var_block, uncond_var  # noqa: E402

FAIL = []


def check(name, ok):
    print(("  ok   " if ok else "  FAIL ") + name)
    if not ok:
        FAIL.append(name)


def column(N, a, b, s0):
    W = np.zeros((N + 1, N + 1))
    W[1, 0] += s0; W[0, 0] -= s0
    for m in range(1, N + 1):
        W[m - 1, m] += a(m); W[m, m] -= a(m)
        if m < N:
            W[m + 1, m] += b(m); W[m, m] -= b(m)
    return W


def integrated(W, c, T, nu, rho, r, steps=200):
    N1 = W.shape[0]
    obs = np.zeros(N1); obs[c:] = 1.0
    E = expm(W * (T / steps))
    Ys = [obs.copy()]
    for _ in range(steps):
        Ys.append(Ys[-1] @ E)
    Ys = np.array(Ys)
    wt = trap_weights(steps, T)
    w = np.empty_like(Ys); w[:, 0] = Ys[:, 0]; w[:, 1:] = Ys[:, 1:] - Ys[:, :-1]
    mono = float(w[:, 1:].min())
    tau = wt @ w
    tauV = float(wt @ Ys[:, -1])
    dists = [binom.pmf(np.arange(nu[d] + 1), nu[d], rho[d]) for d in range(N1)]
    chi = np.array([nu[d] * rho[d] * (1 - rho[d]) for d in range(N1)])
    X = float(chi.sum())
    lam = np.sqrt(X / tauV)
    blocks = greedy_blocks(lam * tau + chi / lam, r)
    tops = sorted(b for (_, b) in blocks)
    ev_b = [sum(cond_var_block(y[s:b + 1], dists[s:b + 1]) for (s, b) in blocks) for y in Ys]
    bounds = tops + [N1]
    ev_t = []
    for y in Ys:
        v = uncond_var(y[:tops[0]], dists[:tops[0]])
        for i in range(len(tops)):
            v += cond_var_block(y[bounds[i]:bounds[i + 1]], dists[bounds[i]:bounds[i + 1]])
        ev_t.append(v)
    return float(wt @ np.array(ev_b)), float(wt @ np.array(ev_t)), tauV * X / r, mono


def reviewer_family(r):
    N, c = 40, 30
    nu = [1] * (N + 1); rho = [0.0] * (N + 1)
    nu_c = 120; chi_c = nu_c * 0.25
    c1 = 1.6 / r
    chi_below = chi_c * c1 / (1 - c1)
    nu_low = 4
    per = chi_below / c / nu_low
    rho_low = (1 - np.sqrt(1 - 4 * per)) / 2
    for d in range(c):
        nu[d] = nu_low; rho[d] = rho_low
    nu[c] = nu_c; rho[c] = 0.5
    W = column(N, lambda m: 2.0, lambda m: 1.0, 1.0)
    return W, c, 0.01, nu, rho


def main():
    print("== the reviewer's family (heavy block top, short horizon) ==")
    for r in (4, 8, 16, 32):
        W, c, T, nu, rho = reviewer_family(r)
        ib, it, bnd, mono = integrated(W, c, T, nu, rho, r)
        print(f"   r={r:3d}: block counts {ib/bnd:.3f} x tauX/r,  top cuts {it/bnd:.3f} x tauX/r   (order: min increment {mono:.1e})")
        check(f"r={r}: top cuts <= tau X / r", it <= bnd * (1 + 1e-9))
        check(f"r={r}: block counts <= 3 tau X / r", ib <= 3 * bnd * (1 + 1e-9))
        if r >= 8:
            check(f"r={r}: the old block-count bound is still violated (regression marker)", ib > bnd)
    print("\n== random birth-death columns, random heavy depths, random horizons (exact) ==")
    rng = np.random.default_rng(15112026)
    worst_t, worst_b = 0.0, 0.0
    for trial in range(60):
        N = int(rng.integers(12, 30))
        ra = rng.uniform(0.05, 4, N + 1); rb = rng.uniform(0.05, 4, N + 1)
        W = column(N, lambda m, ra=ra: ra[m], lambda m, rb=rb: rb[m], float(rng.uniform(0.1, 2)))
        c = int(rng.integers(1, N))
        nu = [int(rng.choice([1, 2, 3, 30])) for _ in range(N + 1)]
        rho = list(rng.uniform(0.05, 0.95, N + 1))
        T = float(10 ** rng.uniform(-2, 1.5))
        r = int(rng.integers(1, 12))
        ib, it, bnd, mono = integrated(W, c, T, nu, rho, r, steps=120)
        worst_t = max(worst_t, it / bnd); worst_b = max(worst_b, ib / bnd)
        if not (it <= bnd * (1 + 1e-9) and ib <= 3 * bnd * (1 + 1e-9)):
            check(f"trial {trial}: corrected bounds", False)
    print(f"   worst ratio to tau X / r over 60 trials: top cuts {worst_t:.3f} (bound 1), block counts {worst_b:.3f} (bound 3)")
    check("random search: corrected bounds hold in all 60 trials", worst_t <= 1 + 1e-9 and worst_b <= 3 + 1e-9)
    print("\nRESULT:", "ALL PASS" if not FAIL else f"{len(FAIL)} FAIL: {FAIL}")
    return 0 if not FAIL else 1


if __name__ == "__main__":
    sys.exit(main())
