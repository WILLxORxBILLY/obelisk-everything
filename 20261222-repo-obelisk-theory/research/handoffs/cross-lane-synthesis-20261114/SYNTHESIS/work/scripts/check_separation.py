"""Theorem 2 (order is needed) and Theorem 3 (the 1/r rate is sharp), Gaussian fluctuation model.

Gaussian fluctuation model: the configuration's fluctuation xi has independent coordinates of variance chi_x;
r linear statistics M = L xi; for Gaussian xi, E Var(m_t | M) = || y_t - proj_M y_t ||_chi^2 whatever the decoder.

Theorem 2 construction (binary delays). m bits. Start cells x = 0..2^m-1. From x a particle runs along its own
path of m slots x s steps at rate s per step (mean one time unit per slot), then into a sink outside O. A path cell
in slot i is in O iff bit i of x is 1. y_t(x) = sum_k P(Poisson(s t) = k) bit_{floor(k/s)}(x). Times t_i = i + 1/2.
Lower bound for ANY r linear statistics: max_i E Var(m_{t_i}|M) >= (1/m) sum_{k>r} lambda_k(Sigma),
Sigma = Y diag(chi) Y^T (Ky Fan). Compared with what Theorem 1 would give if order held: X / r.

Theorem 3 (sharp front): pure transport toward the surface at rate 1, absorbing surface, uniform chi. For any r
linear statistics, (1/T) int_0^T E Var(m_t|M) dt >= (1/T) sum_{k>r} sigma_k(A)^2 (Eckart-Young); compared with the
continuum value X/(pi^2 (r+1/2)) and with the upper bound X/r of Theorem 1.
Run: python -I check_separation.py
"""
import sys
import os
import numpy as np
from scipy.stats import poisson

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import trap_weights  # noqa: E402

FAIL = []


def check(name, ok):
    print(("  ok   " if ok else "  FAIL ") + name)
    if not ok:
        FAIL.append(name)


def slot_matrix(m, s):
    """S[i, j] = P(particle is in slot j at time t_i = i + 1/2) = P(js <= K_t < (j+1)s), K_t ~ Poisson(s t)."""
    S = np.zeros((m, m))
    for i in range(m):
        t = i + 0.5
        edges = poisson.cdf(np.arange(0, m + 1) * s - 1, s * t)     # P(K_t <= js - 1)
        S[i] = np.diff(edges)
    return S


def sigma_binary(m, s, chi=0.25):
    """Sigma = Y diag(chi) Y^T with Y = S bits and bits bits^T = 2^(m-2)(I + J) (exact identity, checked below)."""
    S = slot_matrix(m, s)
    G = 2.0 ** (m - 2) * (np.eye(m) + np.ones((m, m)))
    return chi * S @ G @ S.T, S


def theorem2():
    print("== Theorem 2: binary delays, chi = 1/4 on start cells (Bernoulli 1/2); X = 2^m / 4 ==")
    B = ((np.arange(2 ** 8)[None, :] >> np.arange(8)[:, None]) & 1).astype(float)
    ev = np.sort(np.linalg.eigvalsh(B @ B.T))[::-1]
    check("bits Gram = 2^(m-2)(I+J) (m=8, by direct computation)", np.allclose(ev, [2 ** 6 * 9] + [2 ** 6] * 7))
    x1, x2 = 0b01, 0b10
    check("no total order keeps every y_(t_i) monotone (bit 0 and bit 1 disagree on cells 1, 2)",
          bool((B[0, x1] > B[0, x2]) and (B[1, x1] < B[1, x2])))
    s = 20000
    rows, req = [], {}
    for m in (4, 8, 16, 24, 32):
        Sig, S = sigma_binary(m, s)
        X = 0.25 * 2 ** m
        lam = np.sort(np.linalg.eigvalsh(Sig))[::-1]
        check(f"m={m}: slots sharp (S within 1e-6 of the identity, s={s})", float(np.abs(S - np.eye(m)).max()) < 1e-6)
        for r in sorted(set([1, m // 4, m // 2, 3 * m // 4])):
            if r >= 1:
                rows.append((m, r, lam[r:].sum() / m / X, 1.0 / r))
        req[m] = next(r for r in range(0, m + 1) if lam[r:].sum() / m / X <= 1.0 / 16)
    print("    m    r   LB/X (any r linear stats)   1/r (Theorem 1's value if order held)")
    for (m, r, a, b) in rows:
        print(f"   {m:3d} {r:4d}   {a:.4f}                     {b:.4f}" + ("   <-- exceeds 1/r" if a > b else ""))
    print("   least r with LB/X <= 1/16:", req, "  (under order, r = 16 always suffices)")
    check("Theorem 2: least r grows linearly in m (r(32) >= 8 r(4))", req[32] >= 8 * req[4])
    check("Theorem 2: at m=32, r=16, LB/X > 1/16 >= X/r-value  (would contradict Theorem 1 if order held)",
          [a for (m, r, a, b) in rows if m == 32 and r == 16][0] > 1.0 / 16)


def theorem3():
    print("\n== Theorem 3: sharp front. Pure transport toward the surface, each depth crossed in s substeps at rate s ==")
    print("   (s = 1 is the plain lattice chain of rate 1; s -> infinity is the deterministic front)")
    N = 200
    T = float(N)
    steps = 8 * N
    ts = np.linspace(0, T, steps + 1)
    wt = trap_weights(steps, T)
    for s_ in (1, 16, 256, 4096):
        # y_t(x) = P(the particle started at depth x is still outside at t) = P(Poisson(s t) <= s x - 1)
        A = np.stack([poisson.cdf(s_ * x - 1, s_ * ts) for x in range(1, N + 1)], axis=1) * np.sqrt(wt)[:, None]
        sv = np.linalg.svd(A, compute_uv=False)
        X = float(N)
        line = []
        for r in (1, 2, 4, 8, 16):
            lb = float((sv[r:] ** 2).sum()) / T
            line.append((r, lb / X, 1.0 / (np.pi ** 2 * (r + 0.5)), 1.0 / r))
            check(f"s={s_} r={r}: lower bound (any r linear stats) <= upper bound X/r", lb <= X / r)
        print(f"   s={s_:5d}: r: LB/X | 1/(pi^2(r+1/2)) | 1/r :  " +
              "; ".join(f"{r}: {a:.4f} | {b:.4f} | {c_:.3f}" for (r, a, b, c_) in line))
        if s_ == 4096:
            K = N
            closed = {r: (2 * K + 1) ** 2 / (4 * np.pi ** 2 * K) * (1 / (r + 0.5) - 1 / (K + 0.5)) / X for r in (1, 2, 4, 8, 16)}
            print("   Theorem 3 closed form /X: " + "; ".join(f"{r}: {v:.4f}" for r, v in closed.items()))
            check("Theorem 3: at s=4096 the computed LB/X is >= 0.95 x Theorem 3's closed form for r <= 16 (limit approached)",
                  all(a >= 0.95 * closed[r] for (r, a, b, c_) in line))


def main():
    theorem2()
    theorem3()
    print("\nRESULT:", "ALL PASS" if not FAIL else f"{len(FAIL)} FAIL: {FAIL}")
    return 0 if not FAIL else 1


if __name__ == "__main__":
    sys.exit(main())
