# SPDX-License-Identifier: MIT
"""Round 1 check: is the Minkowski sweep M(p) = ([A,p] + C) ∩ Σ convex? Plus the
base-plane footprints and one-cell gaps at the paste's example p = (2, 0, 0.5).

Raw definitions only for the convexity test (no obelisk import); closed forms and
monte_carlo_gap from polar.py for the gaps. Run from the repo root:

    python3 records/runs/20261022-pplx-triage/check_round_1.py
"""
from __future__ import annotations

import math
import os
import random
import sys
import types

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.abspath(os.path.join(HERE, "..", "..", "..", "package", "src"))
pkg = types.ModuleType("obelisk")
pkg.__path__ = [os.path.join(SRC, "obelisk")]
sys.modules["obelisk"] = pkg
sys.path.insert(0, SRC)

from obelisk.geometry import Place  # noqa: E402
from obelisk.polar import monte_carlo_gap, sector_gap_one_cell, sector_rule, shadow_gap_one_cell  # noqa: E402

A = (0.0, 0.0, 1.0)


def in_C(v):
    """v points from A into the solid truncated cone: A + v in cone."""
    vz = v[2]
    return -1.0 - 1e-12 <= vz <= 1e-12 and math.hypot(v[0], v[1]) <= -vz + 1e-12


def in_M(w, p):
    """w in ([A,p] + C) ∩ Σ.

    w = A + lam (p - A) + v with v in C. The constraint on lam is
    f(lam) = |w_xy - lam p_xy| + lam (1 - p_z) - (1 - w_z) <= 0 with 0 <= lam <= (1 - w_z)/(1 - p_z);
    f is convex in lam, so minimise it by ternary search and test the minimum."""
    if not (0.0 <= w[2] <= 1.0):
        return False
    hi = min(1.0, (1.0 - w[2]) / (1.0 - p[2]))

    def f(lam):
        return math.hypot(w[0] - lam * p[0], w[1] - lam * p[1]) + lam * (1.0 - p[2]) - (1.0 - w[2])

    lo = 0.0
    for _ in range(80):
        m1, m2 = lo + (hi - lo) / 3, hi - (hi - lo) / 3
        if f(m1) <= f(m2):
            hi = m2
        else:
            lo = m1
    return f((lo + hi) / 2) <= 1e-9


def in_K(w):
    return 0.0 <= w[2] <= 1.0 and math.hypot(w[0], w[1]) <= 1.0 - w[2] + 1e-12


def midpoint_test(p, n, seed=1):
    """Sample pairs of points of M(p); count midpoints outside M(p) (a convex set has none)."""
    rng = random.Random(seed)
    s = math.dist(A, p)
    box = (max(1.0, abs(p[0])) + 1.0, max(1.0, abs(p[1])) + 1.0)
    pts = []
    while len(pts) < n:
        w = (rng.uniform(-box[0], box[0]), rng.uniform(-box[1], box[1]), rng.uniform(0.0, 1.0))
        if in_M(w, p):
            pts.append(w)
    bad = 0
    for i in range(0, n, 2):
        a, b = pts[i], pts[i + 1]
        m = tuple((a[j] + b[j]) / 2 for j in range(3))
        if not in_M(m, p):
            bad += 1
    return bad, n // 2


def footprint_M(p):
    """Base-plane (z = 0) section of M(p): union over lam of discs centred lam*p_xy, radius 1 - lam*(1 - p_z).
    Returns the farthest radial reach from the axis."""
    best = 0.0
    for k in range(0, 1001):
        lam = k / 1000.0
        best = max(best, lam * math.hypot(p[0], p[1]) + (1.0 - lam * (1.0 - p[2])))
    return best


def minkowski_gap_one_cell(big_r, t):
    e = math.sqrt(big_r * big_r - 1.0) - math.acos(1.0 / big_r)
    return t * e * (3.0 - 3.0 * t + t * t) / 3.0


def main():
    n = int(sys.argv[1]) if len(sys.argv) > 1 else 4000
    p = (2.0, 0.0, 0.5)
    pl = Place(p[0], p[1], p[2])
    r, t = math.hypot(p[0], p[1]), 1.0 - p[2]
    big_r, s = r / t, math.hypot(r, t)
    print(f"p = {p}: tilt = {math.degrees(math.atan(big_r)):.1f} deg, s = {s:.4f}, depth t = {t}")

    # 1. Convexity of M(p): algebra, then a numeric midpoint test from the raw definition.
    print("\nClaim 'sweep region is not always convex':")
    print("  algebra: [A,p] is convex, C is a convex cone, Minkowski sum of convex sets is convex,")
    print("           intersection with the convex slab is convex. So M(p) is convex for every p.")
    bad, pairs = midpoint_test(p, n)
    print(f"  midpoint test at p: {bad} of {pairs} midpoints of M(p)-point pairs fell outside M(p)")
    # Same test on a second, near-apex point, to show it is not special to p.
    p2 = (0.25, 0.0, 0.875)
    bad2, pairs2 = midpoint_test(p2, n, seed=2)
    print(f"  midpoint test at p2 = {p2}: {bad2} of {pairs2} outside")

    # 2. Does M(p) contain conv(K ∪ {p})? Sample hull points, test membership in M(p).
    rng = random.Random(3)
    miss = 0
    for _ in range(2000):
        # random point of conv(K ∪ {p}): convex combination of p and a random cone point
        z = rng.uniform(0.0, 1.0)
        rad = (1.0 - z) * math.sqrt(rng.random())
        ph = rng.uniform(0.0, 2 * math.pi)
        c = (rad * math.cos(ph), rad * math.sin(ph), z)
        mu = rng.random()
        w = tuple(mu * p[i] + (1 - mu) * c[i] for i in range(3))
        if not in_M(w, p):
            miss += 1
    print(f"  hull containment: {miss} of 2000 random points of conv(K ∪ {{p}}) lie outside M(p)")

    # 3. Base-plane footprints.
    print("\nBase-plane (z = 0) sections:")
    print("  shadow conv(K ∪ {p}): exactly the base disc, radius 1 (p lies above the base plane)")
    print(f"  Minkowski M(p): hull of the base disc and the disc radius {p[2]} centred ({p[0]}, {p[1]});"
          f" reaches radius {footprint_M(p):.3f}")
    # sector: base points at distance <= s from A whose direction lies in the fan; in p's azimuth
    r_max = math.sqrt(max(s * s - 1.0, 0.0))
    print(f"  sector Sec(p): in p's azimuth, base-plane radii from 1 up to {r_max:.3f} (distance from A <= s)"
          f"{' (none beyond the disc)' if r_max <= 1 else ''}")

    # 4. One-cell gaps at p, for the record.
    print("\nOne-cell gaps at p (closed forms; MC = monte_carlo_gap, 200k samples):")
    g_sh = shadow_gap_one_cell(p[2], big_r)
    g_mk = minkowski_gap_one_cell(big_r, t)
    if s <= math.sqrt(2):
        g_se = sector_gap_one_cell(big_r, s)
        sec_note = "closed form"
    else:
        rv = sector_rule([pl])
        g_se = rv.volume - rv.empty_volume
        sec_note = "sector_rule quadrature (s > sqrt 2, closed form does not apply)"
    print(f"  shadow     {g_sh:.6f}")
    print(f"  minkowski  {g_mk:.6f}  (evidence file 4.4; not in polar.py)")
    print(f"  sector     {g_se:.6f}  ({sec_note})")
    for rule in ("shadow", "sector"):
        g, se = monte_carlo_gap([pl], rule, samples=200_000, seed=1)
        print(f"  MC {rule:8s} {g:.6f} ± {se:.6f}")


if __name__ == "__main__":
    main()
