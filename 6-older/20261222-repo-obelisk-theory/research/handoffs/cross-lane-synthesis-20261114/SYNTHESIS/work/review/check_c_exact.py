"""Reviewer's exact check of Theorem 1 (c), (1.2): E W_2^2( Law(Y | eta), Law(Y | M(eta)) ) for independent walkers.

No Monte Carlo. Product Binomial law over depth occupation counts; a birth-death column (so (Ord+) holds); blocks
built as THEOREM.md section 2 says ((1.1)'s chi-blocks refined by a rho-partition with heavy depths as
singletons). Law(Y | eta): convolution over particles; Law(Y | M): the mixture over eta' with the same block counts.
L = 1: W_2 by quantile functions (exact). L = 2: W_2 on R^2 by a transport linear program (HiGHS), tiny sizes only.
Compared with: (i) the proof's intermediate  sum_B E[n_B] osc_B + 2 E Var(m | M)  (per time, summed),
(ii) the first inequality of (1.2), (iii) the second, L (2 Nbar + 2 X) / r.
Run: python -I check_c_exact.py
"""
import itertools
import os
import sys
import numpy as np
from scipy.linalg import expm
from scipy.optimize import linprog
from scipy.stats import binom

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "scripts"))
from common import greedy_blocks  # noqa: E402

rng = np.random.default_rng(31415)


def bd(N, up, down):
    Q = np.zeros((N + 1, N + 1))
    for m in range(N + 1):
        if m < N:
            Q[m, m + 1] = up[m]
        if m > 0:
            Q[m, m - 1] = down[m]
    return Q - np.diag(Q.sum(axis=1))


def rho_partition(rho_d, r):
    Nb = rho_d.sum()
    thr = Nb / r
    blocks, start, acc = [], 0, 0.0
    n = len(rho_d)
    j = 0
    while j < n:
        if rho_d[j] > thr:                         # heavy: close the current block, then a singleton
            if j > start:
                blocks.append((start, j - 1))
            blocks.append((j, j))
            start, acc = j + 1, 0.0
            j += 1
            continue
        if acc + rho_d[j] <= thr and j < n - 1:
            acc += rho_d[j]; j += 1
        else:
            blocks.append((start, j)); start, acc = j + 1, 0.0; j += 1
    if start < n:
        blocks.append((start, n - 1))
    return blocks


def refine(b1, b2):
    cuts = sorted(set([s for s, _ in b1] + [s for s, _ in b2]))
    n = max(b for _, b in b1) + 1
    return [(cuts[i], (cuts[i + 1] - 1) if i + 1 < len(cuts) else n - 1) for i in range(len(cuts))]


def w2_1d(p, q):
    """W_2^2 between pmfs on 0..len-1 (same length)."""
    F, G = np.cumsum(p), np.cumsum(q)
    us = np.unique(np.r_[0.0, F, G, 1.0])
    us = us[(us >= 0) & (us <= 1)]
    tot = 0.0
    for a, b in zip(us[:-1], us[1:]):
        if b <= a:
            continue
        u = 0.5 * (a + b)
        x = int(np.searchsorted(F, u - 1e-15)); y = int(np.searchsorted(G, u - 1e-15))
        tot += (b - a) * (x - y) ** 2
    return tot


def w2_2d(P, Qm):
    """W_2^2 between pmfs on a 2-d integer grid (arrays of equal shape) by linear programming."""
    pts = np.array(list(itertools.product(range(P.shape[0]), range(P.shape[1]))), float)
    a, b = P.ravel(), Qm.ravel()
    ia, ib = np.where(a > 1e-15)[0], np.where(b > 1e-15)[0]
    a, b = a[ia] / a[ia].sum(), b[ib] / b[ib].sum()
    C = ((pts[ia][:, None, :] - pts[ib][None, :, :]) ** 2).sum(axis=2)
    na, nb = len(ia), len(ib)
    Aeq = np.zeros((na + nb, na * nb))
    for i in range(na):
        Aeq[i, i * nb:(i + 1) * nb] = 1
    for j in range(nb):
        Aeq[na + j, j::nb] = 1
    res = linprog(C.ravel(), A_eq=Aeq, b_eq=np.r_[a, b], bounds=(0, None), method="highs")
    return float(res.fun)


def setup(N, nu, rho, r, rates_scale=1.0):
    up = rng.uniform(0.2, 3, N + 1) * rates_scale
    down = rng.uniform(0.2, 3, N + 1) * rates_scale
    Q = bd(N, up, down)
    chi_d = nu * rho * (1 - rho)
    rho_d = nu * rho
    bchi = greedy_blocks(chi_d.copy(), r)
    brho = rho_partition(rho_d, r)
    blocks = refine(bchi, brho)
    states = list(itertools.product(*[range(v + 1) for v in nu]))
    pst = np.array([np.prod([binom.pmf(s[d], nu[d], rho[d]) for d in range(N + 1)]) for s in states])
    return Q, chi_d, rho_d, bchi, brho, blocks, states, pst


def check_L1(N, nu, rho, r, times):
    Q, chi_d, rho_d, bchi, brho, blocks, states, pst = setup(N, nu, rho, r)
    X, Nb = chi_d.sum(), rho_d.sum()
    obs = (np.arange(N + 1) >= 1).astype(float)
    S = int(nu.sum())
    keyf = lambda s: tuple(sum(s[a:b + 1]) for (a, b) in blocks)
    groups = {}
    for i, s in enumerate(states):
        groups.setdefault(keyf(s), []).append(i)
    tot_w2, tot_mid, tot_first = 0.0, 0.0, 0.0
    for t in times:
        y = expm(Q * t) @ obs
        laws = np.zeros((len(states), S + 1))
        for i, s in enumerate(states):
            p = np.array([1.0])
            for d in range(N + 1):
                p = np.convolve(p, binom.pmf(np.arange(s[d] + 1), s[d], y[d]))
            laws[i, :len(p)] = p
        m = np.array([sum(s[d] * y[d] for d in range(N + 1)) for s in states])
        ew2, evar = 0.0, 0.0
        for g in groups.values():
            g = np.array(g); pg = pst[g].sum()
            mix = (pst[g] @ laws[g]) / pg
            mu = (pst[g] @ m[g]) / pg
            evar += pst[g] @ (m[g] - mu) ** 2
            for i in g:
                ew2 += pst[i] * w2_1d(laws[i], mix)
        En = [rho_d[a:b + 1].sum() for (a, b) in blocks]
        osc = [y[b] - y[a] for (a, b) in blocks]
        mid = sum(e * o for e, o in zip(En, osc)) + 2 * evar
        mstar = max([e for e, (a, b) in zip(En, blocks) if b > a] + [0.0])
        tot_w2 += ew2; tot_mid += mid; tot_first += mstar + 2 * evar
    second = len(times) * (2 * Nb + 2 * X) / r
    return dict(blocks=len(blocks), bchi=len(bchi), brho=len(brho), ew2=tot_w2, mid=tot_mid, first=tot_first,
                second=second, Nb=Nb, X=X)


def check_L2(N, nu, rho, r, t1, t2):
    Q, chi_d, rho_d, bchi, brho, blocks, states, pst = setup(N, nu, rho, r)
    X, Nb = chi_d.sum(), rho_d.sum()
    obs = (np.arange(N + 1) >= 1).astype(float)
    P1, P21 = expm(Q * t1), expm(Q * (t2 - t1))
    # joint per-particle law of (1{D_t1>=1}, 1{D_t2>=1}) from depth d
    J = np.zeros((N + 1, 2, 2))
    for d in range(N + 1):
        for z in range(N + 1):
            a = int(obs[z]); pb = float(P21[z] @ obs)
            J[d, a, 1] += P1[d, z] * pb; J[d, a, 0] += P1[d, z] * (1 - pb)
    S = int(nu.sum())
    laws = []
    for s in states:
        L = np.zeros((S + 1, S + 1)); L[0, 0] = 1.0
        for d in range(N + 1):
            for _ in range(s[d]):
                new = np.zeros_like(L)
                for a in (0, 1):
                    for b in (0, 1):
                        new[a:, b:] += L[:S + 1 - a, :S + 1 - b] * J[d, a, b]
                L = new
        laws.append(L)
    laws = np.array(laws)
    keyf = lambda s: tuple(sum(s[a:b + 1]) for (a, b) in blocks)
    groups = {}
    for i, s in enumerate(states):
        groups.setdefault(keyf(s), []).append(i)
    ew2 = 0.0
    for g in groups.values():
        g = np.array(g); pg = pst[g].sum()
        mix = np.tensordot(pst[g], laws[g], axes=1) / pg
        for i in g:
            ew2 += pst[i] * w2_2d(laws[i], mix)
    first = 0.0
    for t in (t1, t2):
        y = expm(Q * t) @ obs
        m = np.array([sum(s[d] * y[d] for d in range(N + 1)) for s in states])
        evar = 0.0
        for g in groups.values():
            g = np.array(g); pg = pst[g].sum(); mu = (pst[g] @ m[g]) / pg
            evar += pst[g] @ (m[g] - mu) ** 2
        En = [rho_d[a:b + 1].sum() for (a, b) in blocks]
        mstar = max([e for e, (a, b) in zip(En, blocks) if b > a] + [0.0])
        first += mstar + 2 * evar
    return dict(blocks=len(blocks), ew2=ew2, first=first, second=2 * (2 * Nb + 2 * X) / r)


def main():
    print("== L = 1, exact ==")
    bad = 0
    for tr in range(12):
        N = int(rng.integers(3, 6))
        nu = rng.integers(1, 4, N + 1)
        if tr % 3 == 0:
            nu[rng.integers(0, N + 1)] = 6                # a heavy depth
        rho = rng.uniform(0.05, 0.95, N + 1)
        r = int(rng.integers(1, 4))
        times = list(rng.uniform(0.05, 4.0, 3))
        out = check_L1(N, nu, rho, r, times)
        ok = out["ew2"] <= out["mid"] * (1 + 1e-9) <= out["first"] * (1 + 1e-9) and out["first"] <= out["second"] * (1 + 1e-9)
        ok3 = out["blocks"] <= 3 * r and out["brho"] <= 2 * r
        bad += (not ok) + (not ok3)
        print(f"   N={N} nu={list(nu)} r={r}: blocks {out['blocks']} (chi {out['bchi']}, rho {out['brho']}) "
              f"E W2^2 = {out['ew2']:.4f} <= mid {out['mid']:.4f} <= first {out['first']:.4f} <= second {out['second']:.3f}"
              f"   {'ok' if ok and ok3 else 'FAIL'}")
    print("\n== L = 2, exact (transport LP) ==")
    for tr in range(3):
        N = 3
        nu = rng.integers(1, 3, N + 1)
        rho = rng.uniform(0.1, 0.9, N + 1)
        r = 2
        t1, t2 = sorted(rng.uniform(0.1, 3.0, 2))
        out = check_L2(N, nu, rho, r, t1, t2)
        ok = out["ew2"] <= out["first"] * (1 + 1e-9) <= out["second"] * (1 + 1e-9)
        bad += not ok
        print(f"   N={N} nu={list(nu)} r={r} t=({t1:.2f},{t2:.2f}): E W2^2 = {out['ew2']:.4f} <= first {out['first']:.4f}"
              f" <= second {out['second']:.3f}   {'ok' if ok else 'FAIL'}")
    print("\nRESULT (reviewer):", "ALL PASS" if bad == 0 else f"{bad} FAIL")


if __name__ == "__main__":
    main()
