"""Experiment 2: the Lambda-weighted Rogers-Pitman fold residual in sectors 1/2, 0, 3/2 (frozen in forecast.md).

Sealed Cone3D sector host (equal halves). Address p = (a, b), a <= b: exterior site (E, b, a), interior
site (I, a, b). L_S = -diag(vol_S)^-1 K_S mapped to addresses; physical generator n^2 L_S.
beta_p = sqrt(vol_I/vol_E), alpha_p = 1/(1+beta_p),  R = L_E D_beta - D_beta L_I,
eps(h) = n^2 D_alpha R h  (= -n^2 Lambda L f for f = (-beta h, h) in ker Lambda).
Rival: FlatMeridian, m = 0 (exact Fractions at n = 4, 8, 16; floats at every n).

Usage: python -I -B fold_residual.py > fold_residual.txt
"""
import math
import sys
from fractions import Fraction as F
from pathlib import Path

import numpy as np
import scipy.sparse as sp

sys.path.insert(0, str(Path(__file__).resolve().parent))
import hosts_sector as HS  # noqa: E402

NS = (16, 32, 64, 128, 256, 512, 1024, 2048)
MS = ((0.0, "0"), (0.25, "1/2"), (2.25, "3/2"))
REF = {  # fold_reference.txt (continuum / leading-order limits), forecast.md E2.2-E2.4
    ("0", "h1"): (5.21296, 1.71748), ("0", "h2"): (3.66251, 0.74950),
    ("3/2", "h1"): (41.70369, 13.73982), ("3/2", "h2"): (29.30006, 5.99601),
    ("0", "h3"): (5.21296, 1.71748), ("1/2", "h3"): (10.42592, 3.43496), ("3/2", "h3"): (52.12962, 17.17478),
    ("0", "l1"): (8.27091, 2.26030), ("1/2", "l1"): (13.23087, 3.95647), ("3/2", "l1"): (53.95411, 17.67461),
}
APEX_COEF = {"0": 1.0353, "1/2": 2.4495, "3/2": 13.7632}


def address_operators(n, m2, kind="cone"):
    SE = HS.sheet(n, m2, 1.0, kind, "E")
    SI = HS.sheet(n, m2, 1.0, kind, "I")
    A = -np.ones((n, n), np.int64)
    aa, bb = np.triu_indices(n)                 # a <= b
    A[aa, bb] = np.arange(len(aa))
    N = len(aa)
    pE = A[SE["j"], SE["i"]]                    # E site (radius i, depth j) -> address (a=j, b=i)
    pI = A[SI["i"], SI["j"]]                    # I site (radius i, depth j) -> address (a=i, b=j)
    assert (pE >= 0).all() and (pI >= 0).all() and len(set(pE)) == N and len(set(pI)) == N

    def to_addr(S, p):
        K = S["K"].tocoo()
        vol = np.empty(N); vol[p] = S["vol"]
        L = sp.coo_matrix((-K.data / S["vol"][K.row], (p[K.row], p[K.col])), shape=(N, N)).tocsr()
        return L, vol
    LE, vE = to_addr(SE, pE)
    LI, vI = to_addr(SI, pI)
    return LE, LI, vE, vI, aa, bb


def classes(n, a, b):
    x, y = (a + 0.5) / n, (b + 0.5) / n
    mid = lambda t: (t >= 0.25) & (t <= 0.75)
    return {
        "bulk-core": (x >= 1 / 8) & (y <= 7 / 8) & (y - x >= 1 / 8),
        "bulk-all": (a > 0) & (a < b) & (b < n - 1),
        "Gamma": a == b,
        "Gamma-core": (a == b) & mid(y),
        "apex/axis": (a == 0) & (b > 0),
        "apex/axis-core": (a == 0) & (b > 0) & mid(y),
        "wall/base": (a > 0) & (a < b) & (b == n - 1),
        "wall/base-core": (a > 0) & (a < b) & (b == n - 1) & mid(x),
    }


def slope(ns, vals):
    return np.polyfit(np.log(ns), np.log(vals), 1)[0]


def exact_flat(n):
    """FlatMeridian in Fractions: R = L_E D_beta - D_beta L_I with beta = sqrt(vol_I/vol_E). Returns
    (all beta == 1, number of nonzero entries of R)."""
    import hosts as H
    h = H.FlatMeridian(n)
    addr = lambda s: (s[2], s[1]) if s[0] == "E" else (s[1], s[2])
    rows = {s: {} for s in h.sites}
    for (u, v), c in h.links.items():
        for p, q in ((u, v), (v, u)):
            r = rows[p]
            r[addr(q)] = r.get(addr(q), F(0)) + c / h.vol[p]
            r[addr(p)] = r.get(addr(p), F(0)) - c / h.vol[p]
    beta_one = all(h.vol[("E", i, j)] == h.vol[("I", j, i)] for (s, i, j) in h.sites if s == "E")
    nonzero = 0
    for (s, i, j) in h.sites:
        if s != "E": continue
        rE, rI = rows[("E", i, j)], rows[("I", j, i)]
        for key in set(rE) | set(rI):
            if rE.get(key, 0) - rI.get(key, 0) != 0:
                nonzero += 1
    return beta_one, nonzero


def main():
    print("# Experiment 2 (frozen procedure in forecast.md). Floats unless marked exact.")
    print("# eps(h) = n^2 alpha R h on addresses; h1 = 1, h2 = cos(pi x) cos(pi y), h3 = (-1)^(a+b); "
          "l1 = row l1 norm of n^2 D_alpha R")
    data = {}
    for n in NS:
        for m2, mname in MS:
            LE, LI, vE, vI, a, b = address_operators(n, m2)
            beta = np.sqrt(vI / vE)
            alpha = 1 / (1 + beta)
            x, y = (a + 0.5) / n, (b + 0.5) / n
            R = (LE @ sp.diags(beta) - sp.diags(beta) @ LI).tocsr()
            tests = {"h1": np.ones_like(x), "h2": np.cos(np.pi * x) * np.cos(np.pi * y),
                     "h3": np.where((a + b) % 2 == 0, 1.0, -1.0)}
            eps = {k: n * n * alpha * (R @ h) for k, h in tests.items()}
            absR = R.copy(); absR.data = np.abs(absR.data)
            eps["l1"] = n * n * alpha * np.asarray(absR.sum(axis=1)).ravel()
            C = classes(n, a, b)
            for cname, mask in C.items():
                for k, e in eps.items():
                    v = np.abs(e[mask])
                    data[(n, mname, cname, k)] = (v.max(), math.sqrt((v ** 2).mean()))
            if mname == "0":
                data[(n, "eps1_m0")] = (eps["h1"], C["bulk-core"])
            if mname == "3/2":
                e0, core = data.pop((n, "eps1_m0"))
                ratio = eps["h1"][core] / e0[core]
                data[(n, "ratio")] = (ratio.min(), ratio.max())
        # rival: FlatMeridian, m = 0, floats
        LE, LI, vE, vI, a, b = address_operators(n, 0.0, "flat")
        beta = np.sqrt(vI / vE)
        Rf = (LE @ sp.diags(beta) - sp.diags(beta) @ LI).tocsr()
        Rf.eliminate_zeros()
        data[(n, "flat")] = (float(np.abs(beta - 1).max()), Rf.nnz)
        print(f"# n={n} done", flush=True)

    # ---------------- tables
    for k in ("h1", "h2", "h3", "l1"):
        print(f"\n## {k}: max|eps| (RMS) by row class")
        cl = ["bulk-core", "bulk-all", "Gamma-core", "apex/axis-core", "wall/base-core", "Gamma", "apex/axis", "wall/base"]
        for _, mname in MS:
            print(f"m={mname}")
            for n in NS:
                print(f"  n={n:5d} " + "  ".join(f"{c}: {data[(n, mname, c, k)][0]:.4e} ({data[(n, mname, c, k)][1]:.3e})"
                                                for c in cl))
    print("\n## FlatMeridian (m = 0): max|beta-1| and number of nonzero entries of R (floats)")
    for n in NS:
        print(f"  n={n:5d}  max|beta-1| {data[(n, 'flat')][0]:.1e}  nonzero entries {data[(n, 'flat')][1]}")
    for n in (4, 8, 16):
        b1, nz = exact_flat(n)
        print(f"  exact Fractions n={n}: vol_E == vol_I partnerwise (beta = 1): {b1}; nonzero entries of R: {nz}")

    # ---------------- verdicts
    big = np.array(NS[-3:], float)
    mx = lambda mname, c, k: np.array([data[(n, mname, c, k)][0] for n in NS[-3:]])
    rms = lambda mname, c, k: np.array([data[(n, mname, c, k)][1] for n in NS[-3:]])
    print("\n# Verdicts (exponents: OLS of log max|eps| on log n over n = 512, 1024, 2048)")
    for k in ("h1", "h2"):
        s = slope(big, mx("1/2", "bulk-core", k))
        print(f"E2.1 m=1/2 bulk-core {k}: exponent {s:+.3f} (forecast -2 +/- 0.2): {'PASS' if -2.2 <= s <= -1.8 else 'FAIL'}")
    coef = data[(2048, "1/2", "bulk-core", "h1")][0] * 2048 ** 2
    print(f"E2.1 m=1/2 bulk-core n^2 max|eps(h1)| at 2048 = {coef:.3f} (forecast 114.0 +/- 5%): "
          f"{'PASS' if abs(coef / 114.036 - 1) <= 0.05 else 'FAIL'}")
    for mname in ("0", "3/2"):
        for k in ("h1", "h2"):
            s = slope(big, mx(mname, "bulk-core", k))
            M, Q = data[(2048, mname, "bulk-core", k)]
            rM, rQ = REF[(mname, k)]
            ok = abs(s) <= 0.05 and abs(M / rM - 1) <= 0.02 and abs(Q / rQ - 1) <= 0.02
            print(f"E2.2 m={mname} bulk-core {k}: exponent {s:+.4f}; max {M:.4f} vs {rM} ({100*(M/rM-1):+.2f}%), "
                  f"RMS {Q:.4f} vs {rQ} ({100*(Q/rQ-1):+.2f}%): {'PASS' if ok else 'FAIL'}")
    lo, hi = data[(2048, "ratio")]
    print(f"E2.2 ratio eps1(3/2)/eps1(0) over bulk-core at 2048: [{lo:.4f}, {hi:.4f}] (forecast -8 +/- 2%): "
          f"{'PASS' if abs(lo / -8 - 1) <= 0.02 and abs(hi / -8 - 1) <= 0.02 else 'FAIL'}")
    for mname in ("0", "1/2", "3/2"):
        for k in ("h3", "l1"):
            M = data[(2048, mname, "bulk-core", k)][0]
            rM = REF[(mname, k)][0]
            s = slope(big, mx(mname, "bulk-core", k))
            print(f"E2.3 m={mname} bulk-core {k}: max {M:.4f} vs {rM} ({100*(M/rM-1):+.2f}%), exponent {s:+.4f}: "
                  f"{'PASS' if abs(M / rM - 1) <= 0.02 else 'FAIL'}")
    for mname in ("0", "1/2", "3/2"):
        sG = slope(big, mx(mname, "Gamma-core", "h1"))
        G = data[(2048, mname, "Gamma-core", "h1")][0]
        sA = slope(big, mx(mname, "apex/axis-core", "h1"))
        Am = data[(2048, mname, "apex/axis-core", "h1")][0]
        sW = slope(big, mx(mname, "wall/base-core", "h1"))
        W = data[(2048, mname, "wall/base-core", "h1")][0]
        sB = slope(big, mx(mname, "bulk-all", "h1"))
        okG = abs(sG - 1) <= 0.05
        okA = abs(sA - 1.5) <= 0.1 and abs(Am / (APEX_COEF[mname] * 2048 ** 1.5) - 1) <= 0.10
        okW = abs(sW - 1) <= 0.05 and abs(W / (0.2321 * 2048) - 1) <= 0.10
        okB = abs(sB - 1.5) <= 0.15
        print(f"E2.4 m={mname}: Gamma-core exponent {sG:.4f}, max/4n {G / (4 * 2048):.4f} [{'PASS' if okG else 'FAIL'}]; "
              f"apex/axis-core exponent {sA:.4f}, max/(coef n^1.5) {Am / (APEX_COEF[mname] * 2048 ** 1.5):.4f} "
              f"[{'PASS' if okA else 'FAIL'}]; wall/base-core exponent {sW:.4f}, max/(0.2321 n) {W / (0.2321 * 2048):.4f} "
              f"[{'PASS' if okW else 'FAIL'}]; bulk-all exponent {sB:.4f} [{'PASS' if okB else 'FAIL'}]")
    flat_ok = all(data[(n, "flat")][1] == 0 for n in NS) and all(exact_flat(n) == (True, 0) for n in (4, 8, 16))
    print(f"E2.5 FlatMeridian R == 0 on every row (floats all n, exact n = 4, 8, 16): {'PASS' if flat_ok else 'FAIL'}")


if __name__ == "__main__":
    main()
