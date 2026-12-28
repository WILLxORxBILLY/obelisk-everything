"""Experiment 1: apex exponents from cells whose radial setpoint approaches A (frozen in forecast.md).

Static response on one sealed sheet: drive unit heat at P_v (diagonal bin n/2), for m = 0 ground the rim
diagonal site (bin n-1) as the matching extraction, read u at every diagonal bin k (radial setpoint P_r
of the cell (k, n/2)). Fit nu = 1 + OLS slope of log|u_{k+1}-u_k| on log(k+1), k in [n/32, n/8).
Experiment 1B: the literal ray family (k, 3k+1), sector 1, n = 1024.

Usage: python -I -B exponents.py > exponents.txt     (about 5 minutes, peak memory a few GB)
"""
import math
import sys
import time
from pathlib import Path

import numpy as np
import scipy.sparse.linalg as sla

sys.path.insert(0, str(Path(__file__).resolve().parent))
import hosts_sector as HS  # noqa: E402

NS = (64, 128, 256, 512, 1024, 2048)
TAU = {30: 3.0, 40: 1 / math.tan(math.radians(40)) ** 2, 45: 1.0,
       50: 1 / math.tan(math.radians(50)) ** 2, 60: 1 / 3}

# (label, kind, side, half-angle, m, nu_forecast)
CASES = [
    ("cone45 ext", "cone", "E", 45, 0, 3.611785), ("cone45 int", "cone", "I", 45, 0, 4.405329),
    ("cone45 ext", "cone", "E", 45, 1, 0.721788), ("cone45 int", "cone", "I", 45, 1, 2.0),
    ("cone45 ext", "cone", "E", 45, 2, 1.775613), ("cone45 int", "cone", "I", 45, 2, 3.633239),
    ("slope30 ext", "cone", "E", 30, 0, 2.674830), ("slope30 int", "cone", "I", 30, 0, 6.835398),
    ("slope30 ext", "cone", "E", 30, 1, 0.817275), ("slope30 int", "cone", "I", 30, 1, 3.119597),
    ("slope40 ext", "cone", "E", 40, 0, 3.230013), ("slope40 int", "cone", "I", 40, 0, 5.012005),
    ("slope40 ext", "cone", "E", 40, 1, 0.749494), ("slope40 int", "cone", "I", 40, 1, 2.275396),
    ("slope50 ext", "cone", "E", 50, 0, 4.095532), ("slope50 int", "cone", "I", 50, 0, 3.920704),
    ("slope50 ext", "cone", "E", 50, 1, 0.698036), ("slope50 int", "cone", "I", 50, 1, 1.783375),
    ("slope60 ext", "cone", "E", 60, 0, 5.567351), ("slope60 int", "cone", "I", 60, 0, 3.195691),
    ("slope60 ext", "cone", "E", 60, 1, 0.661200), ("slope60 int", "cone", "I", 60, 1, 1.467987),
    ("cylinder", "cyl", "E", 45, 0, 2.0), ("cylinder", "cyl", "E", 45, 1, 1.0),
    ("flat ext", "flat", "E", 45, 0, 4.0), ("flat int", "flat", "I", 45, 0, 4.0),
]
HALF_SPACE = {0: 2.0, 1: 1.0, 2: 2.0}
# continuum values of the same sheet and sector at other half-angles (continuum_exponents.txt)
CONT = {("E", 0): {30: 2.674830, 40: 3.230013, 45: 3.611785, 50: 4.095532, 60: 5.567351},
        ("I", 0): {30: 6.835398, 40: 5.012005, 45: 4.405329, 50: 3.920704, 60: 3.195691},
        ("E", 1): {30: 0.817275, 40: 0.749494, 45: 0.721788, 50: 0.698036, 60: 0.661200},
        ("I", 1): {30: 3.119597, 40: 2.275396, 45: 2.0, 50: 1.783375, 60: 1.467987},
        ("E", 2): {30: 1.919241, 40: 1.824673, 45: 1.775613, 50: 1.729907, 60: 1.654258},
        ("I", 2): {30: 5.492825, 40: 4.090469, 45: 3.633239, 50: 3.273969, 60: 2.752588}}


def factor(K, ground=None):
    """LU of K (with the grounded site removed). Returns solve(b) on the full index set."""
    N = K.shape[0]
    keep = np.ones(N, bool)
    if ground is not None:
        keep[ground] = False
    Kr = K[keep][:, keep].tocsc()
    lu = sla.splu(Kr, permc_spec="MMD_AT_PLUS_A")

    def solve(b):
        br = b[keep]
        x = lu.solve(br)
        r = br - Kr @ x
        x = x + lu.solve(r)                      # one step of iterative refinement
        res = np.linalg.norm(br - Kr @ x) / np.linalg.norm(br)
        u = np.zeros(N)
        u[keep] = x
        return u, res
    return solve


def fit(u_diag, n):
    k = np.arange(n // 32, n // 8)
    D = u_diag[k + 1] - u_diag[k]
    if not (np.all(D > 0) or np.all(D < 0)):
        return None, None, None, D
    s, _ = np.polyfit(np.log(k + 1.0), np.log(np.abs(D)), 1)
    loc = lambda q: 1 + math.log(abs(D[q + 1] / D[q])) / math.log((k[q] + 2.0) / (k[q] + 1.0))
    return 1 + s, loc(0), loc(len(k) - 2), D


def run_case(n, kind, side, deg, m):
    S = HS.sheet(n, float(m * m), TAU[deg], kind, side)
    diag = S["diag"]
    ground = diag[n - 1] if m == 0 else None
    solve = factor(S["K"], ground)
    b = np.zeros(S["K"].shape[0])
    b[diag[n // 2]] = 1.0
    u, res = solve(b)
    return u[diag], res


def main():
    t0 = time.time()
    results = {}
    print("# Experiment 1 (frozen procedure in forecast.md). Floats. nu = 1 + OLS slope of log|D_k| on "
          "log(k+1), k in [n/32, n/8).")
    print("# columns: n, fitted nu, local nu at window start and end, relative residual after refinement")
    for label, kind, side, deg, m, nuf in CASES:
        print(f"\n## {label}  m={m}  forecast {nuf}")
        for n in NS:
            ud, res = run_case(n, kind, side, deg, m)
            nu, l0, l1, D = fit(ud, n)
            results[(label, m, n)] = nu
            if nu is None:
                print(f"n={n:5d}  FAILED FIT: D_k changes sign on the window (min {D.min():.3e}, max {D.max():.3e})")
            else:
                print(f"n={n:5d}  nu={nu:.6f}  local {l0:.4f} .. {l1:.4f}  err {nu - nuf:+.6f} "
                      f"({100 * (nu - nuf) / nuf:+.2f}%)  resid {res:.1e}", flush=True)
    print(f"\n# elapsed {time.time() - t0:.0f} s")

    # ---------------- verdicts
    print("\n# Verdicts at n = 2048 (F1 band 5%; F2 convergence over 512, 1024, 2048)")
    print("# diagnostics: observed order p = log2(|d1|/|d2|), Richardson nu_R = 2 nu(2048) - nu(1024)")
    rows = []
    for label, kind, side, deg, m, nuf in CASES:
        seq = [results[(label, m, n)] for n in NS]
        if any(v is None for v in seq[-3:]):
            rows.append((label, m, nuf, None, "FAIL (fit)", "-", "-", "-"))
            continue
        nu = seq[-1]
        f1 = abs(nu - nuf) <= 0.05 * nuf
        d1, d2 = abs(seq[-2] - seq[-3]), abs(seq[-1] - seq[-2])
        f2 = d2 < d1
        p = math.log2(d1 / d2) if d2 > 0 and d1 > 0 else float("nan")
        rich = 2 * seq[-1] - seq[-2]
        rows.append((label, m, nuf, nu, "PASS" if f1 else "FAIL", "conv" if f2 else "NOT CONVERGED",
                     f"{p:.2f}", f"{rich:.4f}"))
    for r in rows:
        nu = "-" if r[3] is None else f"{r[3]:.4f}"
        print(f"{r[0]:<12} m={r[1]}  forecast {r[2]:<9} nu(2048) {nu:<8} F1 {r[4]:<5} F2 {r[5]:<14} "
              f"p {r[6]:<6} nu_R {r[7]}")

    print("\n# F3 (cone 45 vs half-space, flat (m=0), 30 and 60 degree values) and F3' (40, 50 degrees)")
    for side, sname in (("E", "cone45 ext"), ("I", "cone45 int")):
        for m in (0, 1, 2):
            nu = results[(sname, m, 2048)]
            own = CONT[(side, m)][45]
            rivals = {"half-space": HALF_SPACE[m], "30deg": CONT[(side, m)][30], "60deg": CONT[(side, m)][60]}
            if m == 0:
                rivals["flat"] = 4.0
            f3 = all(abs(nu - own) < abs(nu - v) for v in rivals.values())
            fine = {"40deg": CONT[(side, m)][40], "50deg": CONT[(side, m)][50]}
            f3p = all(abs(nu - own) < abs(nu - v) for v in fine.values())
            nearest = min(list(rivals.items()) + list(fine.items()), key=lambda kv: abs(nu - kv[1]))
            print(f"{sname} m={m}: nu {nu:.4f}  F3 {'PASS' if f3 else 'FAIL'}  F3' {'resolved' if f3p else 'not resolved'}"
                  f"  nearest rival value {nearest[0]} {nearest[1]}")

    print("\n# F4 ordering in half-angle at n = 2048 (fitted values, 30, 40, 45, 50, 60 degrees)")
    for side, m, sense in (("ext", 0, "increasing"), ("ext", 1, "decreasing"), ("int", 0, "decreasing"),
                           ("int", 1, "decreasing")):
        vals = [results[(f"{'cone45' if d == 45 else f'slope{d}'} {side}", m, 2048)] for d in (30, 40, 45, 50, 60)]
        diffs = np.diff(vals)
        ok = np.all(diffs > 0) if sense == "increasing" else np.all(diffs < 0)
        print(f"{side} m={m}: " + ", ".join(f"{v:.4f}" for v in vals) + f"  forecast {sense}: {'PASS' if ok else 'FAIL'}")

    # ---------------- Experiment 1B
    print("\n# Experiment 1B: ray family (k, 3k+1), sector 1, n = 1024, static, read u(P_r)")
    n = 1024
    ks = (4, 8, 16, 32, 64)
    for label, kind, side in (("cone45 ext", "cone", "E"), ("cone45 int", "cone", "I"), ("cylinder", "cyl", "E")):
        S = HS.sheet(n, 1.0, 1.0, kind, side)
        solve = factor(S["K"])
        G = []
        for k in ks:
            b = np.zeros(S["K"].shape[0])
            b[S["diag"][3 * k + 1]] = 1.0
            u, _ = solve(b)
            G.append(u[S["diag"][k]])
        slopes = [math.log(G[q + 1] / G[q]) / math.log((ks[q + 1] + 0.5) / (ks[q] + 0.5)) for q in range(len(ks) - 1)]
        ok = all(-1.15 <= s <= -0.85 for s in slopes[1:])
        print(f"{label}: G = " + ", ".join(f"{g:.6e}" for g in G) + "; local slopes " +
              ", ".join(f"{s:.4f}" for s in slopes) + f"; forecast [-1.15,-0.85] for k>=8: {'PASS' if ok else 'FAIL'}")
    print(f"# total elapsed {time.time() - t0:.0f} s")


if __name__ == "__main__":
    main()
