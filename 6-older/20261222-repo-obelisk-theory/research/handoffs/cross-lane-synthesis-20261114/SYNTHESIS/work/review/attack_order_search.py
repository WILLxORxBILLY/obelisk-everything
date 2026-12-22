"""Reviewer's constructive attack (a): look for a law with order kept where (1.1) fails.

(1.1) claims: with greedy chi-blocks, E Var(m_t | block counts) <= max_i chi(B_i^-) <= X / r for every t.

Part 1  exact, product Binomial laws, conditional expectation (DP over depths), random birth-death columns with
        rates spread over four decades, random observed up-set O = {d >= c}, random pooling (some very heavy
        depths), random rho including extremes, random r, times from 1e-3 to 1e3 / (mean rate) and t = 1e7.
Part 2  exact, NON-product laws with (NC): SSEP and independent walkers started from deterministic
        configurations and run for a time s (the law at the conditioning time), symmetric path conductances
        (birth-death, so order holds for SSEP's one-particle chain), full enumeration of configurations.
Part 3  linear decoders, the worst monotone response: the error is a convex quadratic in y, so its maximum over
        {0 <= y_1 <= ... <= y_K <= 1} is at a step function 1{d >= c}; exact max over c for random NC covariances
        (IW from deterministic starts) and the attainment of the constant 1 (heavy top).
Part 4  necessity of (NC): a positively correlated law where (1.1) fails.
Run: python -I attack_order_search.py
"""
import itertools
import os
import sys
import numpy as np
from scipy.linalg import expm
from scipy.stats import binom

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "scripts"))
from common import greedy_blocks  # noqa: E402
from check_theorem1_exact import cond_var_block  # noqa: E402

rng = np.random.default_rng(20261114)


def bd_generator(N, up, down):
    """functions convention Q[x, y] = rate x -> y on 0..N; up[m]: m->m+1, down[m]: m->m-1."""
    Q = np.zeros((N + 1, N + 1))
    for m in range(N + 1):
        if m < N:
            Q[m, m + 1] = up[m]
        if m > 0:
            Q[m, m - 1] = down[m]
    Q -= np.diag(Q.sum(axis=1))
    return Q


def part1(trials=400):
    print("== Part 1: exact product-Binomial search ==")
    worst = (0.0, None)
    worst_top = 0.0
    for tr in range(trials):
        N = int(rng.integers(3, 22))
        up = np.exp(rng.uniform(np.log(1e-2), np.log(1e2), N + 1))
        down = np.exp(rng.uniform(np.log(1e-2), np.log(1e2), N + 1))
        Q = bd_generator(N, up, down)
        c = int(rng.integers(1, N + 1))
        obs = (np.arange(N + 1) >= c).astype(float)
        nu = rng.integers(1, 7, N + 1)
        heavy = rng.random(N + 1) < 0.15
        nu[heavy] = rng.integers(10, 41, heavy.sum())
        rho = rng.uniform(0, 1, N + 1)
        ext = rng.random(N + 1) < 0.2
        rho[ext] = rng.choice([0.01, 0.99, 0.0], ext.sum())
        dists = [binom.pmf(np.arange(nu[d] + 1), nu[d], rho[d]) for d in range(N + 1)]
        chi = nu * rho * (1 - rho)
        X = chi.sum()
        if X <= 0:
            continue
        r = int(rng.integers(1, min(9, N + 2)))
        blocks = greedy_blocks(chi.astype(float), r)
        jb = max(chi[s:b].sum() for (s, b) in blocks)
        assert len(blocks) <= r and jb <= X / r * (1 + 1e-9)
        mrate = float(np.mean(np.r_[up, down]))
        ts = np.r_[0.0, np.exp(rng.uniform(np.log(1e-3), np.log(1e3), 25)) / mrate, 1e7]
        sup = 0.0
        for t in ts:
            y = expm(Q * t) @ obs
            assert np.min(np.diff(y)) >= -1e-9, "order lost?"
            ev = sum(cond_var_block(y[s:b + 1], dists[s:b + 1]) for (s, b) in blocks)
            sup = max(sup, ev)
        ratio = sup / jb if jb > 0 else (0.0 if sup < 1e-12 else np.inf)
        if ratio > worst[0]:
            worst = (ratio, dict(N=N, c=c, r=r, X=X, sup=sup, jb=jb, Xr=X / r))
        worst_top = max(worst_top, sup / (X / r))
    print(f"   trials={trials}: max over trials of sup_t E Var / max chi(B-) = {worst[0]:.4f}  at {worst[1]}")
    print(f"   max of sup_t E Var / (X/r) = {worst_top:.4f}")
    return worst[0]


def configs_ssep(n, k):
    return [s for s in itertools.product((0, 1), repeat=n) if sum(s) == k]


def ssep_law(n, k, cond, start, s):
    states = configs_ssep(n, k)
    idx = {st: i for i, st in enumerate(states)}
    L = np.zeros((len(states), len(states)))
    for st in states:
        i = idx[st]
        for x in range(n - 1):
            if st[x] != st[x + 1]:
                t = list(st); t[x], t[x + 1] = t[x + 1], t[x]
                L[i, idx[tuple(t)]] += cond[x]; L[i, i] -= cond[x]
    p = expm(L * s)[idx[start]]
    return np.array(states, float), p


def iw_law(n, starts, Q, s):
    P = expm(Q * s)
    probs = [P[x] for x in starts]
    occ, pr = {}, {}
    for tup in itertools.product(range(n), repeat=len(starts)):
        pp = np.prod([probs[i][tup[i]] for i in range(len(starts))])
        cfg = tuple(np.bincount(tup, minlength=n))
        pr[cfg] = pr.get(cfg, 0.0) + pp
    states = np.array(list(pr.keys()), float)
    return states, np.array(list(pr.values()))


def evar_exact(states, p, f, M):
    """E Var(f | M) for a finite law: group by the value of M."""
    keys = [tuple(row) for row in M]
    groups = {}
    for i, kk in enumerate(keys):
        groups.setdefault(kk, []).append(i)
    ev = 0.0
    for g in groups.values():
        g = np.array(g)
        pg = p[g].sum()
        if pg <= 0:
            continue
        mu = (p[g] @ f[g]) / pg
        ev += p[g] @ (f[g] - mu) ** 2
    return ev


def part2(trials=60):
    print("\n== Part 2: exact non-product laws with (NC): SSEP and IW from deterministic starts ==")
    worst = 0.0
    worst_nc = -np.inf
    for tr in range(trials):
        n = int(rng.integers(5, 9))
        k = int(rng.integers(1, n))
        cond = np.exp(rng.uniform(np.log(0.05), np.log(5), n - 1))
        Q = bd_generator(n - 1, np.r_[cond, 0.0], np.r_[0.0, cond])     # symmetric path conductances
        kind = "SSEP" if tr % 2 == 0 else "IW"
        s = float(np.exp(rng.uniform(np.log(0.05), np.log(5))))
        if kind == "SSEP":
            start = tuple(int(v) for v in rng.permutation([1] * k + [0] * (n - k)))
            states, p = ssep_law(n, k, cond, start, s)
        else:
            kk = min(k, 4)
            starts = rng.integers(0, n, kk)
            states, p = iw_law(n, starts, Q, s)
        mean = p @ states
        C = (states * p[:, None]).T @ states - np.outer(mean, mean)
        worst_nc = max(worst_nc, float(C[~np.eye(n, dtype=bool)].max()))
        chi = np.clip(np.diag(C), 0, None)
        X = chi.sum()
        if X < 1e-12:
            continue
        r = int(rng.integers(1, n + 1))
        blocks = greedy_blocks(chi.copy(), r)
        jb = max(chi[a:b].sum() for (a, b) in blocks)
        M = np.stack([states[:, a:b + 1].sum(axis=1) for (a, b) in blocks], axis=1)
        c = int(rng.integers(1, n))
        obs = (np.arange(n) >= c).astype(float)
        sup = 0.0
        for t in np.r_[0.0, np.exp(rng.uniform(np.log(1e-2), np.log(1e2), 12)), 1e6]:
            y = expm(Q * t) @ obs
            f = states @ y
            sup = max(sup, evar_exact(states, p, f, M))
        if jb > 1e-14:
            worst = max(worst, sup / jb)
        elif sup > 1e-10:
            worst = np.inf
    print(f"   max off-diagonal covariance seen (NC requires <= 0): {worst_nc:.2e}")
    print(f"   max over trials of sup_t E Var(m_t|M) / max chi(B-) = {worst:.4f}")
    return worst


def lin_err(Sig, y, Lm):
    """Best linear prediction error of y.xi from Lm xi, covariance Sig."""
    A = Lm @ Sig @ Lm.T
    b = Lm @ Sig @ y
    return float(y @ Sig @ y - b @ np.linalg.pinv(A) @ b)


def part3(trials=300):
    print("\n== Part 3: linear decoders, worst monotone response = step function; random NC covariances ==")
    worst = 0.0
    for tr in range(trials):
        K = int(rng.integers(3, 30))
        npart = int(rng.integers(1, 60))
        Sig = np.zeros((K, K))
        for _ in range(npart):
            pv = rng.dirichlet(np.full(K, rng.uniform(0.05, 3)))
            Sig += np.diag(pv) - np.outer(pv, pv)
        chi = np.diag(Sig).copy()
        X = chi.sum()
        r = int(rng.integers(1, K + 1))
        blocks = greedy_blocks(chi.copy(), r)
        jb = max(chi[a:b].sum() for (a, b) in blocks)
        Lm = np.zeros((len(blocks), K))
        for i, (a, b) in enumerate(blocks):
            Lm[i, a:b + 1] = 1.0
        e = max(lin_err(Sig, (np.arange(K) >= c).astype(float), Lm) for c in range(K + 1))
        worst = max(worst, e / jb if jb > 0 else 0.0)
    print(f"   max over random IW-deterministic covariances of max_c err(1{{d>=c}}) / max chi(B-) = {worst:.4f}")
    # attainment: one block, light bottom, heavy top
    for big in (1e1, 1e3, 1e6):
        chi = np.array([1.0, big])
        blocks = greedy_blocks(chi.copy(), 1)
        Lm = np.ones((1, 2))
        e = lin_err(np.diag(chi), np.array([0.0, 1.0]), Lm)
        print(f"   heavy top chi = (1, {big:g}), r = 1: err / max chi(B-) = {e / 1.0:.6f}  (constant 1 is approached)")
    return worst


def part4():
    print("\n== Part 4: (NC) is needed: positive correlation below a heavy top ==")
    for L in (2, 8, 32):
        K = L + 1
        v = 0.25
        Sig = np.zeros((K, K))
        Sig[:L, :L] = v                      # eta_x = Z for every x below the top (perfect positive correlation)
        Sig[:L, :L] += np.eye(L) * 1e-9
        Sig[L, L] = 1e6                      # heavy, independent top
        chi = np.diag(Sig).copy()
        blocks = greedy_blocks(chi.copy(), 1)
        jb = max(chi[a:b].sum() for (a, b) in blocks)
        Lm = np.ones((1, K))
        e = lin_err(Sig, (np.arange(K) >= L).astype(float), Lm)   # m = eta_top, the step response at the top
        print(f"   L={L:3d}: Gaussian E Var(m | block count) = {e:.4g}, max chi(B-) = {jb:.4g}, ratio = {e / jb:.2f}")


def main():
    w1 = part1()
    w2 = part2()
    w3 = part3()
    part4()
    print("\nRESULT (reviewer):", "no violation of (1.1) found" if max(w1, w2, w3) <= 1 + 1e-9 else "VIOLATION FOUND")


if __name__ == "__main__":
    main()
