"""Particle-level checks: duality, negative correlation, the order coupling (Theorem 1(b)), and the obstruction
(Proposition 5: exclusion has a closed linear one-point law iff the rates are symmetric).

(A) SSEP, symmetric conductances, 7 sites on a path, 3 particles, full generator: E[eta_t(O) | eta_0] equals
    sum_y eta_0(y) y_t(y) (duality), and pairwise covariances from a deterministic start are <= 0.
(B) Exclusion with asymmetric rates: L(eta_x) is NOT affine in (eta_y); with symmetric rates it is (3 sites).
(C) Independent walkers, order coupling, Monte Carlo: pairs (eta, eta') with equal block counts (equal blocks, not
    the partition of THEOREM.md section 2), sorted pairing, walkers run independently until they meet then together.
    Checks: order is never violated; the intermediate inequality of the proof of Theorem 1 (c)
    E (Y_t - Y'_t)^2 <= E sum_i |y_t(x'_i) - y_t(x_i)| + E (m_t - m'_t)^2, within 3 Monte Carlo standard errors.
    (The exact W_2 check of (1.2) itself is the reviewer's review/check_c_exact.py.)
Run: python -I check_particles.py
"""
import sys
import itertools
import numpy as np
from scipy.linalg import expm

FAIL = []


def check(name, ok):
    print(("  ok   " if ok else "  FAIL ") + name)
    if not ok:
        FAIL.append(name)


def exclusion_generator(n, rate, k=None):
    """rate[x][y]: rate of a particle jumping x -> y (if y empty). States: 0/1 tuples (with k particles if k)."""
    states = [s for s in itertools.product((0, 1), repeat=n) if k is None or sum(s) == k]
    idx = {s: i for i, s in enumerate(states)}
    L = np.zeros((len(states), len(states)))       # L[i, j]: rate i -> j (row = from), acts on functions L f
    for s in states:
        i = idx[s]
        for x in range(n):
            for y in range(n):
                if x != y and rate[x][y] > 0 and s[x] == 1 and s[y] == 0:
                    t = list(s); t[x] = 0; t[y] = 1
                    j = idx[tuple(t)]
                    L[i, j] += rate[x][y]; L[i, i] -= rate[x][y]
    return states, L


def part_A():
    print("== (A) SSEP duality and negative correlation (7-site path, 3 particles) ==")
    n = 7
    rng = np.random.default_rng(7)
    cond = rng.uniform(0.3, 2.0, n - 1)
    rate = [[0.0] * n for _ in range(n)]
    for x in range(n - 1):
        rate[x][x + 1] = rate[x + 1][x] = cond[x]
    states, L = exclusion_generator(n, rate, k=3)
    Q = np.zeros((n, n))                            # one-particle generator (functions): Q[x, y] rate x->y
    for x in range(n):
        for y in range(n):
            if x != y:
                Q[x, y] = rate[x][y]
        Q[x, x] = -Q[x].sum()
    O = [4, 5, 6]
    for t in (0.3, 1.0, 4.0):
        Pt = expm(L * t)                             # Pt[i, j] = P(state j at t | state i)
        yt = expm(Q * t)[:, O].sum(axis=1)           # y_t(x) = P_x(X_t in O)
        fO = np.array([sum(s[o] for o in O) for s in states], float)
        lhs = Pt @ fO
        rhs = np.array([sum(s[x] * yt[x] for x in range(n)) for s in states])
        check(f"t={t}: E[eta_t(O)|eta_0] = sum_y eta_0(y) y_t(y) for all 35 starts", np.abs(lhs - rhs).max() < 1e-10)
        # covariances from each deterministic start
        worst = -np.inf
        for i in range(len(states)):
            p = Pt[i]
            occ = np.array(states, float)
            m1 = p @ occ
            m2 = (occ * p[:, None]).T @ occ
            C = m2 - np.outer(m1, m1)
            off = C[~np.eye(n, dtype=bool)]
            worst = max(worst, off.max())
        check(f"t={t}: all pairwise covariances <= 0 from every deterministic start (max {worst:.2e})", worst <= 1e-12)


def part_B():
    print("\n== (B) exclusion one-point closure iff symmetric rates (3 sites, all configurations) ==")
    n = 3
    for label, rate in (("symmetric", [[0, 1.3, 0.4], [1.3, 0, 2.0], [0.4, 2.0, 0]]),
                        ("asymmetric", [[0, 1.3, 0.4], [0.7, 0, 2.0], [0.4, 2.0, 0]])):
        states, L = exclusion_generator(n, rate)
        occ = np.array(states, float)
        basis = np.column_stack([np.ones(len(states)), occ])          # affine functions of eta
        closed = True
        for x in range(n):
            Lf = L @ occ[:, x]
            coef, res, *_ = np.linalg.lstsq(basis, Lf, rcond=None)
            closed &= np.abs(basis @ coef - Lf).max() < 1e-10
        check(f"{label}: L(eta_x) affine in eta for all x  ->  {closed}", closed == (label == "symmetric"))


def part_C():
    print("\n== (C) independent walkers: the order coupling of Theorem 1 (c) (Monte Carlo) ==")
    rng = np.random.default_rng(141126)
    N, a, b, s0 = 30, 2.0, 1.0, 1.0
    W = np.zeros((N + 1, N + 1))                   # functions convention: W[x, y] rate x -> y
    W[0, 1] = s0
    for m in range(1, N + 1):
        W[m, m - 1] = a
        if m < N:
            W[m, m + 1] = b
    W -= np.diag(W.sum(axis=1))
    R = float(-np.diag(W).min())
    P = np.eye(N + 1) + W / R                       # uniformisation step
    cumP = np.cumsum(P, axis=1)
    times = np.array([0.5, 2.0, 5.0, 10.0, 20.0, 40.0])
    yt = np.stack([expm(W * t)[:, 1:].sum(axis=1) for t in times])     # yt[k, x]
    rho = 0.5
    r = 6
    edges = np.linspace(0, N + 1, r + 1).astype(int)                     # equal blocks (rho, chi uniform)
    blocks = [list(range(edges[i], edges[i + 1])) for i in range(r)]
    samples = 1500
    lhs = np.zeros(len(times)); rhs_var = np.zeros(len(times)); rhs_mean = np.zeros(len(times))
    diff_samples = []                                                    # per-sample (lhs - rhs) for the standard error
    violations = 0

    def step(pos, u):
        return np.array([np.searchsorted(cumP[p], uu) for p, uu in zip(pos, u)])

    for _ in range(samples):
        eta = (rng.random(N + 1) < rho).astype(int)
        xs, xps = [], []
        for B in blocks:
            occ = [x for x in B if eta[x]]
            k = len(occ)
            occ2 = sorted(rng.choice(B, size=k, replace=False).tolist()) if k else []
            xs += occ; xps += occ2
        xs = np.array(xs, int); xps = np.array(xps, int)
        npair = len(xs)
        if npair == 0:
            continue
        pos = np.stack([xs, xps], axis=1).copy()
        t = np.zeros(npair)
        rec = np.zeros((len(times), npair, 2), int)
        done = np.zeros(len(times), bool)
        recorded = np.zeros((len(times), npair), bool)
        while True:
            merged = pos[:, 0] == pos[:, 1]
            rates = np.where(merged, R, 2 * R)
            dt = rng.exponential(1.0 / rates)
            tn = t + dt
            for k_, tk in enumerate(times):
                m_ = (~recorded[k_]) & (tn > tk)
                rec[k_, m_] = pos[m_]
                recorded[k_] |= m_
            if recorded.all():
                break
            which = np.where(merged, 0, (rng.random(npair) < 0.5).astype(int))
            u = rng.random(npair)
            newp = step(pos[np.arange(npair), which], u)
            pos[np.arange(npair), which] = newp
            pos[merged, 1] = pos[merged, 0]             # merged walkers move together
            t = tn
            lo_first = xs <= xps
            violations += int(np.sum(np.where(lo_first, pos[:, 0] > pos[:, 1], pos[:, 0] < pos[:, 1])))
        Ia = (rec[:, :, 0] >= 1).astype(int); Ib = (rec[:, :, 1] >= 1).astype(int)
        D = Ia.sum(axis=1) - Ib.sum(axis=1)
        l_ = D.astype(float) ** 2
        rv_ = np.abs(yt[:, xps] - yt[:, xs]).sum(axis=1)
        rm_ = (yt[:, xs].sum(axis=1) - yt[:, xps].sum(axis=1)) ** 2
        lhs += l_; rhs_var += rv_; rhs_mean += rm_
        diff_samples.append(l_ - rv_ - rm_)
    lhs /= samples; rhs_var /= samples; rhs_mean /= samples
    check(f"order never violated along {samples} coupled samples (violations={violations})", violations == 0)
    print("    t      E(Y-Y')^2    E sum|dy| + E(m-m')^2    (MC, 1500 samples)")
    for k_, tk in enumerate(times):
        print(f"   {tk:5.1f}   {lhs[k_]:9.4f}     {rhs_var[k_] + rhs_mean[k_]:9.4f}")
    ds = np.array(diff_samples)                                          # per-sample lhs - rhs
    se = ds.std(axis=0, ddof=1) / np.sqrt(samples)
    gap = ds.mean(axis=0)
    print("    mean(lhs - rhs) and 3 SE per time:", "  ".join(f"{g:+.4f}/{3*e:.4f}" for g, e in zip(gap, se)))
    check("coupling inequality: mean(lhs - rhs) <= 3 standard errors at every time", bool(np.all(gap <= 3 * se)))


def main():
    part_A()
    part_B()
    part_C()
    print("\nRESULT:", "ALL PASS" if not FAIL else f"{len(FAIL)} FAIL: {FAIL}")
    return 0 if not FAIL else 1


if __name__ == "__main__":
    sys.exit(main())
