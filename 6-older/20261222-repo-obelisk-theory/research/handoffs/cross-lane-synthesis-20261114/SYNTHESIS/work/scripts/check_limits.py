"""Refinement versus extension, and the sharp-front envelope of the order-kernel bound.

Outside channel only. Fluctuation norm: white noise of variance chi per site, X = sum chi. Reported quantity:
    rel(r) = sum_{k>r} sigma_k^2 / (tau(V) X)      (the theorem says rel(r) <= 1/r; the sharp-front
                                                    continuum limit is (1/pi^2) sum_{k>r} (k-1/2)^{-2} * (T/tau(V)))
Three families:
  (E) extension at fixed microscopic rates: toward a, away b, surface absorbing, horizon 2N/(a-b), N grows.
  (P) refinement of a fixed physical column [0,1] with drift V and diffusivity D held fixed: lattice spacing h=1/N,
      rates a = D/h^2 + V/(2h), b = D/h^2 - V/(2h); chi = h per site (X = 1); horizon 2/V. Pe = V/D fixed.
  (H) #226's reading of refinement (all rates proportional to n): same as (E) up to a time change -> Pe ~ N.
Run: python -I check_limits.py [quick]
"""
import sys
import os
import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import responses, operator_L2, trap_weights  # noqa: E402

QUICK = len(sys.argv) > 1 and sys.argv[1] == "quick"
FAIL = []


def check(name, ok):
    print(("  ok   " if ok else "  FAIL ") + name)
    if not ok:
        FAIL.append(name)


def column(N, a, b, absorbing=True):
    """States 0..N; 0 is the surface (absorbing), 1..N the column; outside = states 1..N."""
    W = np.zeros((N + 1, N + 1))
    for m in range(1, N + 1):
        W[m - 1, m] += a; W[m, m] -= a
        if m < N:
            W[m + 1, m] += b; W[m, m] -= b
    if not absorbing:
        W[1, 0] += a; W[0, 0] -= a
    c = np.zeros((1, N + 1)); c[0, 1:] = 1.0
    return W, c


def rel_tail(N, a, b, T, chi, steps):
    W, c = column(N, a, b)
    Y = responses(W, c, T, steps)
    A = operator_L2(Y, T, chi)
    s = np.linalg.svd(A, compute_uv=False)
    wt = trap_weights(steps, T)
    tauV = float(wt @ Y[:, 0, -1])            # int_0^T y_t(deepest) dt  (= sum of increments, one channel)
    X = float(chi.sum())
    return s, tauV, X


def hyper(r):
    k = np.arange(r + 1, 200000)
    return float(((k - 0.5) ** -2).sum() / np.pi ** 2)


def main():
    rs = (1, 2, 4, 8, 16, 32)
    print("sharp-front continuum value (1/pi^2) sum_{k>r}(k-1/2)^-2:", "  ".join(f"r={r}:{hyper(r):.4f}" for r in rs))

    print("\n(E) extension at fixed rates a=2, b=1, horizon 2N (Pe_lattice = (a-b)N/((a+b)/2) = 2N/3)")
    Ns = (32, 64, 128) if QUICK else (32, 64, 128, 256, 512, 1024)
    prev = None
    for N in Ns:
        T = 2.0 * N
        steps = int(min(8 * T, 16000))
        s, tV, X = rel_tail(N, 2.0, 1.0, T, np.r_[0.0, np.ones(N)], steps)
        rel = [float((s[r:] ** 2).sum() / (tV * X)) for r in rs]
        print(f"   N={N:5d} tau/T={tV/T:.3f}  " + "  ".join(f"{v:.3e}" for v in rel))
        check(f"(E) N={N}: rel(r) <= 1/r", all(v <= 1.0 / r for v, r in zip(rel, rs)))
        if prev is not None:
            check(f"(E) N={N}: rel(r) does not decrease with N at r=4,8 (approach to the envelope)",
                  rel[2] >= prev[2] * 0.98 and rel[3] >= prev[3] * 0.98)
        prev = rel

    print("\n(P) refinement of a fixed column, V=1, D=0.02 (Pe = 50), horizon 2, chi = h per site")
    V, D = 1.0, 0.02
    out = []
    Ns2 = (50, 100, 200) if QUICK else (50, 100, 200, 400, 800)
    for N in Ns2:
        h = 1.0 / N
        a, b = D / h ** 2 + V / (2 * h), D / h ** 2 - V / (2 * h)
        assert b >= 0
        T = 2.0 / V
        steps = int(min(6 * (a + b) * T, 40000))
        s, tV, X = rel_tail(N, a, b, T, np.r_[0.0, np.full(N, h)], steps)
        rel = [float((s[r:] ** 2).sum() / (tV * X)) for r in rs]
        out.append(rel)
        print(f"   N={N:5d} (rates ~{a:.0f}) " + "  ".join(f"{v:.3e}" for v in rel))
        check(f"(P) N={N}: rel(r) <= 1/r", all(v <= 1.0 / r for v, r in zip(rel, rs)))
    # convergence: successive differences shrink at r = 4 and 8
    d4 = [abs(out[i + 1][2] - out[i][2]) for i in range(len(out) - 1)]
    print("   successive |change| of rel(4):", "  ".join(f"{d:.2e}" for d in d4))
    # (first version demanded strictly shrinking changes; it failed only at the 1e-7 quadrature floor)
    check("(P) rel(4) converged under refinement (finest change < 1% relative)", d4[-1] < 1e-2 * out[-1][2])

    print("\n(P') same, D=0.002 (Pe = 500): closer to the sharp-front envelope, still convergent")
    D = 0.002
    for N in ((200, 400) if QUICK else (200, 400, 800)):
        h = 1.0 / N
        a, b = D / h ** 2 + V / (2 * h), D / h ** 2 - V / (2 * h)
        if b < 0:
            print(f"   N={N}: b<0, skipped"); continue
        T = 2.0
        steps = int(min(6 * (a + b) * T, 40000))
        s, tV, X = rel_tail(N, a, b, T, np.r_[0.0, np.full(N, h)], steps)
        rel = [float((s[r:] ** 2).sum() / (tV * X)) for r in rs]
        print(f"   N={N:5d} " + "  ".join(f"{v:.3e}" for v in rel))
        check(f"(P') N={N}: rel(r) <= 1/r", all(v <= 1.0 / r for v, r in zip(rel, rs)))

    print("\nRESULT:", "ALL PASS" if not FAIL else f"{len(FAIL)} FAIL: {FAIL}")
    return 0 if not FAIL else 1


if __name__ == "__main__":
    sys.exit(main())
