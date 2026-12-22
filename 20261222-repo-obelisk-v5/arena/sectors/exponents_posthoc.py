"""POST HOC (not frozen; written after reading exponents.txt). Corrected exponent estimators.

The frozen window k in [n/32, n/8) (setpoint ratio q in [1/16, 1/4]) converged in n on every row, but on
rows where the next continuum exponent nu2 is close to nu1 (gap ~2) its contamination biases the fit.
Two corrected estimators on the same static responses at n = 2048 (same drive, sink, read as exponents.py):
  (N) narrow window k in [n/64, n/32)  (q in [1/32, 1/16]); OLS as before.
  (T) two-exponent fit over k in [n/64, n/8) (q in [1/32, 1/4]):
        D_k = A t^(nu1-1) (1 + C t^(nu2-nu1)),  t = (k+1)/(n/2),   least squares in relative error,
      nu1, nu2, A, C free. If (T) returns both continuum exponents, window contamination is confirmed.
Also: location of the bulk-all maximum in Experiment 2 (the one failed E2.4 sub-forecast).

Usage: python -I -B exponents_posthoc.py > exponents_posthoc.txt
"""
import math
import sys
from pathlib import Path

import numpy as np
from scipy.optimize import least_squares

sys.path.insert(0, str(Path(__file__).resolve().parent))
import exponents as E  # noqa: E402
import fold_residual as FR  # noqa: E402

NU2 = {  # next continuum exponent (continuum_exponents.txt; half-space 2,4 / 1,3; flat wedge 4, 8)
    ("cone45 ext", 0): 7.558601, ("cone45 int", 0): 8.447113, ("cone45 ext", 1): 3.772823,
    ("cone45 int", 1): 6.333890, ("cone45 ext", 2): 4.226132, ("cone45 int", 2): 8.137294,
    ("slope30 ext", 0): 5.597956, ("slope30 int", 0): None, ("slope30 ext", 1): 2.963078,
    ("slope30 int", 1): 9.712069, ("slope40 ext", 0): 6.769300, ("slope40 int", 0): 9.561941,
    ("slope40 ext", 1): 3.423577, ("slope40 int", 1): 7.176982, ("slope50 ext", 0): 8.549443,
    ("slope50 int", 0): 7.555648, ("slope50 ext", 1): 4.229869, ("slope50 int", 1): 5.660659,
    ("slope60 ext", 0): 11.534253, ("slope60 int", 0): 6.219529, ("slope60 ext", 1): 5.659260,
    ("slope60 int", 1): 4.654189, ("cylinder", 0): 4.0, ("cylinder", 1): 3.0,
    ("flat ext", 0): 8.0, ("flat int", 0): 8.0,
}


def ols(ud, lo, hi):
    k = np.arange(lo, hi)
    D = ud[k + 1] - ud[k]
    return 1 + np.polyfit(np.log(k + 1.0), np.log(np.abs(D)), 1)[0]


def two_exp(ud, n, nu1_0):
    k = np.arange(n // 64, n // 8)
    D = ud[k + 1] - ud[k]
    t = (k + 1.0) / (n // 2)
    sgn = np.sign(D[0])

    def res(p):
        nu1, gap, lnA, C = p
        return (sgn * np.exp(lnA) * t ** (nu1 - 1) * (1 + C * t ** gap) - D) / np.abs(D)
    best = None
    for gap0 in (1.0, 2.0, 3.0, 4.0, 6.0):
        for C0 in (-1.0, 1.0):
            lnA0 = math.log(abs(D[0])) - (nu1_0 - 1) * math.log(t[0])
            r = least_squares(res, [nu1_0, gap0, lnA0, C0], bounds=([-1, 0.2, -80, -1e4], [15, 14, 80, 1e4]),
                              xtol=1e-14, ftol=1e-14, gtol=1e-14, max_nfev=20000)
            if best is None or r.cost < best.cost:
                best = r
    nu1, gap, _, C = best.x
    return nu1, nu1 + gap, C, math.sqrt(2 * best.cost / len(k))


def main():
    n = 2048
    print("# POST HOC, not frozen. n = 2048. Columns: frozen-window fit | narrow window [n/64,n/32) | "
          "two-exponent fit over [n/64,n/8): nu1, nu2, C, rms relative residual")
    print("# 5% band applied to the corrected nu1 for comparison only; the frozen verdicts stand as reported.")
    for label, kind, side, deg, m, nuf in E.CASES:
        ud, _ = E.run_case(n, kind, side, deg, m)
        fz = ols(ud, n // 32, n // 8)
        nw = ols(ud, n // 64, n // 32)
        nu1, nu2, C, rr = two_exp(ud, n, nw)
        nu2f = NU2[(label, m)]
        band = abs(nu1 - nuf) <= 0.05 * nuf
        nu2s = f"{nu2f}" if nu2f is not None else "(>12)"
        print(f"{label:<12} m={m} nu1_f {nuf:<9} | frozen {fz:.4f} ({100*(fz/nuf-1):+.2f}%) | narrow {nw:.4f} "
              f"({100*(nw/nuf-1):+.2f}%) | two-exp nu1 {nu1:.4f} ({100*(nu1/nuf-1):+.2f}%) nu2 {nu2:.3f} "
              f"(continuum {nu2s}) C {C:+.2f} rms {rr:.1e} | corrected band {'in' if band else 'OUT'}", flush=True)

    print("\n# Experiment 2, bulk-all class: where the maximum of |eps(h1)| sits (failed E2.4 sub-forecast)")
    for n in (256, 2048):
        for m2, mname in FR.MS:
            LE, LI, vE, vI, a, b = FR.address_operators(n, m2)
            beta = np.sqrt(vI / vE); alpha = 1 / (1 + beta)
            import scipy.sparse as sp
            R = (LE @ sp.diags(beta) - sp.diags(beta) @ LI).tocsr()
            e = n * n * alpha * (R @ np.ones(len(a)))
            mask = FR.classes(n, a, b)["bulk-all"]
            i = np.argmax(np.abs(e) * mask)
            print(f"n={n} m={mname}: bulk-all max |eps| {abs(e[i]):.4e} at address (a,b)=({a[i]},{b[i]}); "
                  f"max/n^2 = {abs(e[i]) / n**2:.6f}")


if __name__ == "__main__":
    main()
