"""Exact check of Theorem 1 (mean channel, pointwise in time) under product initial laws.

Setting: one-particle birth-death chain on depths 0..N (0 = surface row, outside O = depths >= 1), particles
independent walkers (or SSEP with symmetric rates: the conditional mean is the same linear functional).
Initial law: product over depths, depth d holding Binomial(nu_d, rho_d) particles (nu_d cells at depth d:
nu = 1 everywhere is a single column; nu_d growing linearly is a cone-like depth-occupation; constant nu a cylinder).
m_t(eta) = sum_d eta_d y_t(d),  y_t(d) = P_d(X_t >= 1).
Statistics: (i) r cut counts C_c at the tops of greedy chi-blocks (chi_d = Var eta_d); (ii) the r block counts.
Exact: E Var(m_t | M) computed by dynamic programming over depths (blocks independent under a product law).
Claim checked: sup_t E Var(m_t | M) <= X / r, X = sum_d chi_d, at every t of a grid including very late times.
Run: python -I check_theorem1_exact.py
"""
import sys
import os
import numpy as np
from scipy.linalg import expm
from scipy.stats import binom

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import greedy_blocks  # noqa: E402

FAIL = []


def check(name, ok):
    print(("  ok   " if ok else "  FAIL ") + name)
    if not ok:
        FAIL.append(name)


def column(N, a, b, s0):
    """Depths 0..N. a[m]: m -> m-1, b[m]: m -> m+1 (m = 1..N-1), s0: 0 -> 1."""
    W = np.zeros((N + 1, N + 1))
    W[1, 0] += s0; W[0, 0] -= s0
    for m in range(1, N + 1):
        W[m - 1, m] += a(m); W[m, m] -= a(m)
        if m < N:
            W[m + 1, m] += b(m); W[m, m] -= b(m)
    return W


def cond_var_block(a_coef, dists):
    """E Var(sum_i a_i v_i | sum_i v_i) for independent v_i with distributions dists[i] (arrays over 0..len-1)."""
    P = np.array([1.0]); S1 = np.array([0.0]); S2 = np.array([0.0])
    for a, p in zip(a_coef, dists):
        L = len(P) + len(p) - 1
        nP, nS1, nS2 = np.zeros(L), np.zeros(L), np.zeros(L)
        for v, pv in enumerate(p):
            if pv == 0:
                continue
            nP[v:v + len(P)] += P * pv
            nS1[v:v + len(P)] += (S1 + a * v * P) * pv
            nS2[v:v + len(P)] += (S2 + 2 * a * v * S1 + a * a * v * v * P) * pv
        P, S1, S2 = nP, nS1, nS2
    mask = P > 1e-300
    return float(np.sum(S2[mask] - S1[mask] ** 2 / P[mask]))


def uncond_var(a_coef, dists):
    v = 0.0
    for a, p in zip(a_coef, dists):
        k = np.arange(len(p))
        m1 = (k * p).sum(); m2 = (k * k * p).sum()
        v += a * a * (m2 - m1 * m1)
    return v


def evar_given_cuts(y, dists, tops):
    """Statistics: C_b for b in tops (sorted). Conditioning intervals: [b_i, b_{i+1}) and [b_r, N]; the interval
    [0, b_1) is not conditioned on. Product law -> intervals independent."""
    N1 = len(y)
    tops = sorted(tops)
    ev = uncond_var(y[:tops[0]], dists[:tops[0]])
    bounds = tops + [N1]
    for i in range(len(tops)):
        lo, hi = bounds[i], bounds[i + 1]
        ev += cond_var_block(y[lo:hi], dists[lo:hi])
    return ev


def evar_given_blocks(y, dists, blocks):
    """Statistics: the count of every block (product law -> blocks independent)."""
    return sum(cond_var_block(y[s_:b_ + 1], dists[s_:b_ + 1]) for (s_, b_) in blocks)


def run(label, N, a, b, s0, nu, rho, r_list, T):
    W = column(N, a, b, s0)
    c = np.zeros(N + 1); c[1:] = 1.0
    dists = [binom.pmf(np.arange(nu[d] + 1), nu[d], rho[d]) for d in range(N + 1)]
    chi = np.array([nu[d] * rho[d] * (1 - rho[d]) for d in range(N + 1)])
    X = chi.sum()
    ts = np.r_[np.linspace(0, T, 41), 2 * T, 5 * T, 20 * T, 200 * T]
    Ys = [c @ expm(W * t) for t in ts]
    # order kept?
    mono = min(float(np.min(np.diff(y))) for y in Ys)
    check(f"{label}: y_t nondecreasing in depth (min diff {mono:.1e})", mono >= -1e-10)
    for r in r_list:
        blocks = greedy_blocks(chi.copy(), r)
        tops = [b_ for (_, b_) in blocks]
        worst = max(evar_given_cuts(y, dists, tops) for y in Ys)
        worst_b = max(evar_given_blocks(y, dists, blocks) for y in Ys)
        # Jensen/block bound actually proved: max over blocks of chi(block minus top)
        jb = max(chi[s:b_].sum() for (s, b_) in blocks)
        print(f"   {label}: r={r:3d} (blocks {len(blocks)})  sup_t E Var(m_t|M) = {worst:.4g}   max chi(B-) = {jb:.4g}"
              f"   X/r = {X/r:.4g}   ratio = {worst/(X/r):.3f}")
        print(f"      block counts instead of top counts: sup_t E Var = {worst_b:.4g}")
        check(f"{label} r={r}: sup_t E Var <= max chi(B-) <= X/r (tops)", worst <= jb * (1 + 1e-9) + 1e-12 and jb <= X / r * (1 + 1e-9))
        check(f"{label} r={r}: sup_t E Var <= max chi(B-) (block counts)", worst_b <= jb * (1 + 1e-9) + 1e-12)


def main():
    rng = np.random.default_rng(14112026)
    N = 60
    r_list = (1, 2, 4, 8, 16)
    one = [1] * (N + 1)
    run("single column, toward 2 away 1, rho=1/2", N, lambda m: 2.0, lambda m: 1.0, 1.0, one, [0.5] * (N + 1), r_list, 2.0 * N)
    run("single column, pure transport (sharp front)", N, lambda m: 1.0, lambda m: 0.0, 0.0, one, [0.5] * (N + 1), r_list, 1.5 * N)
    run("single column, no net transport", N, lambda m: 1.0, lambda m: 1.0, 1.0, one, [0.5] * (N + 1), r_list, float(N * N))
    ra = rng.uniform(0.1, 4, N + 1); rb = rng.uniform(0.1, 4, N + 1)
    run("single column, random rates, random rho", N, lambda m: ra[m], lambda m: rb[m], 0.7, one,
        list(rng.uniform(0.05, 0.95, N + 1)), r_list, 80.0)
    # depth-pooled geometries with the same law: cylinder (nu constant) and cone-like (nu growing with depth)
    run("cylinder-like pooling nu=6, toward 2 away 1", N, lambda m: 2.0, lambda m: 1.0, 1.0, [6] * (N + 1), [0.3] * (N + 1), r_list, 2.0 * N)
    run("cone-like pooling nu_d = 1 + d//6, toward 2 away 1", N, lambda m: 2.0, lambda m: 1.0, 1.0,
        [1 + d // 6 for d in range(N + 1)], [0.3] * (N + 1), r_list, 2.0 * N)
    print("\nRESULT:", "ALL PASS" if not FAIL else f"{len(FAIL)} FAIL: {FAIL}")
    return 0 if not FAIL else 1


if __name__ == "__main__":
    sys.exit(main())
