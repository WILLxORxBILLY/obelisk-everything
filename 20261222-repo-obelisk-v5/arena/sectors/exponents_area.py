"""Experiment 1 on the second diagonal convention: integrated triangle volumes (Cone3DExactArea).

Added after the independent review of PR #30, which repeated the volume-dependent solves with
triangle-integrated diagonal masses. This is not part of the frozen forecast. It uses the frozen
procedure of exponents.py unchanged (drive at P_v, read along the diagonal, fit window [n/32, n/8),
F1 band 5%, F2 = the change in the fitted exponent must decrease across 512, 1024, 2048).

Only the diagonal volumes change. In the static problem a site volume enters only through the
centrifugal term tau m^2 vol / rhat^2, so sector 0 is algebraically identical on both conventions
(checked below) and only the cone rows with m >= 1 are rerun. Per-site host volumes on the diagonal:
equal halves (2k+1)/(4n) on both sheets; integrated areas (3k+2)/(6n) exterior, (3k+1)/(6n) interior
(arena/hosts.py, Cone3DExactArea).

Usage: python -I -B exponents_area.py > exponents_area.txt   (about 2 minutes, a few GB at n = 2048)
"""
import sys
import time
from fractions import Fraction
from pathlib import Path

import numpy as np
import scipy.sparse as sp

sys.path.insert(0, str(Path(__file__).resolve().parent))
import hosts_sector as HS  # noqa: E402
from exponents import CASES, NS, TAU, factor  # noqa: E402
from exponents import fit as window_exponent  # noqa: E402


def tri_sheet(n, m2, tau, side):
    """Cone sheet with integrated triangle volumes on the diagonal (sealed, same links)."""
    S = HS.sheet(n, m2, tau, "cone", side)
    if m2:
        k = np.arange(n)
        half = (2 * k + 1) / (4.0 * n)
        tri = (3 * k + 2) / (6.0 * n) if side == "E" else (3 * k + 1) / (6.0 * n)
        delta = tau * m2 * (tri - half) / (k + 0.5) ** 2
        D = np.zeros(S["K"].shape[0])
        D[S["diag"]] = delta
        S["K"] = (S["K"] + sp.diags(D)).tocsr()
    return S


def exact_check():
    """At small n the modified float sheet equals the exact Cone3DExactArea sector host."""
    worst = 0.0
    for n in (2, 3, 4, 8, 16):
        for m2 in (Fraction(0), Fraction(1, 4), Fraction(1), Fraction(4)):
            for tau in (Fraction(1), Fraction(3), Fraction(1, 3)):
                h = HS.sector_host(HS.H.Cone3DExactArea, n, m2, tau)
                for side in ("E", "I"):
                    K, _, _ = HS.exact_to_sparse(h, side)
                    S = tri_sheet(n, float(m2), float(tau), side)
                    diff = np.abs(S["K"].toarray() - K).max() / max(1.0, np.abs(K).max())
                    worst = max(worst, diff)
    assert worst < 1e-13, worst
    return worst


def main():
    t0 = time.time()
    worst = exact_check()
    print("# Experiment 1 on integrated triangle volumes (Cone3DExactArea diagonal). Not frozen: added after "
          "the independent review of PR #30.")
    print(f"# float sheet with integrated diagonal volumes == exact Cone3DExactArea sector host, n = 2..16, "
          f"m^2 in {{0, 1/4, 1, 4}}, tau in {{1, 3, 1/3}}: max relative difference {worst:.1e}")
    same = all(np.array_equal(tri_sheet(n, 0.0, t, s)["K"].toarray(), HS.sheet(n, 0.0, t, "cone", s)["K"].toarray())
               for n in (4, 8, 16) for t in (1.0, 3.0) for s in ("E", "I"))
    print(f"# sector 0: static operators identical on both conventions (n = 4, 8, 16): {same}")
    cases = [c for c in CASES if c[1] == "cone" and c[4] >= 1]
    rows = []
    for label, kind, side, deg, m, nuf in cases:
        print(f"\n## {label}  m={m}  forecast {nuf}")
        seq = []
        for n in NS:
            S = tri_sheet(n, float(m * m), TAU[deg], side)
            solve = factor(S["K"])
            b = np.zeros(S["K"].shape[0])
            b[S["diag"][n // 2]] = 1.0
            u, res = solve(b)
            nu, l0, l1, _ = window_exponent(u[S["diag"]], n)
            seq.append(nu)
            print(f"n={n:5d}  nu={nu:.6f}  local {l0:.4f} .. {l1:.4f}  err {nu - nuf:+.6f} "
                  f"({100 * (nu - nuf) / nuf:+.2f}%)  resid {res:.1e}", flush=True)
        f1 = abs(seq[-1] - nuf) <= 0.05 * nuf
        d1, d2 = abs(seq[-2] - seq[-3]), abs(seq[-1] - seq[-2])
        rows.append((label, m, nuf, seq[-1], f1, d2 < d1, d1, d2))
    print("\n# Verdicts at n = 2048, integrated areas (F1 band 5%; F2 convergence over 512, 1024, 2048)")
    print("# d1 = |nu(1024) - nu(512)|, d2 = |nu(2048) - nu(1024)|")
    for label, m, nuf, nu, f1, f2, d1, d2 in rows:
        print(f"{label:<12} m={m}  forecast {nuf:<9} nu(2048) {nu:.6f}  F1 {'PASS' if f1 else 'FAIL':<5} "
              f"F2 {'conv' if f2 else 'NOT CONVERGED':<14} d1 {d1:.7f}  d2 {d2:.7f}")
    print(f"\n# total elapsed {time.time() - t0:.0f} s")


if __name__ == "__main__":
    main()
