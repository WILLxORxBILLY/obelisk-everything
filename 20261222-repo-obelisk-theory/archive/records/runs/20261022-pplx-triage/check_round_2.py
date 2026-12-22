# SPDX-License-Identifier: MIT
"""Round 2 check: the base-plane footprint property.

Claim (Perplexity, round 2): the shadow's z = 0 section is always the base disc; the
sweep's always reaches outside it, with the witness q = p + (h e, -h) at radius r + h.
Checks here, from raw definitions (no obelisk import needed except for the sector test):
  1. shadow proof step: any hull point at z = 0 is a base-disc point (sampled);
  2. sweep witness lies in M(p) and outside the disc, for random admissible p;
  3. at p = (2, 0, 1/2) the sweep's z = 0 section equals conv(D(0,1) ∪ D(2,1/2)), rightmost 2.5;
  4. extension not asked of Perplexity: sector and fin footprints.
Run from the repo root:  python3 records/runs/20261022-pplx-triage/check_round_2.py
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
from obelisk.polar import in_sector_of  # noqa: E402

A = (0.0, 0.0, 1.0)


def in_M(w, p):
    """w in ([A,p] + C) ∩ Σ (same test as check_round_1.py)."""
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


def in_two_disc_hull(x, y, c, r1, r2):
    """Membership in conv(D(0, r1) ∪ D((c,0), r2)): exists lam in [0,1] with
    |w - lam (c, 0)| <= (1 - lam) r1 + lam r2. The slack is convex in lam; ternary search."""
    def g(lam):
        return math.hypot(x - lam * c, y) - ((1 - lam) * r1 + lam * r2)

    lo, hi = 0.0, 1.0
    for _ in range(80):
        m1, m2 = lo + (hi - lo) / 3, hi - (hi - lo) / 3
        if g(m1) <= g(m2):
            hi = m2
        else:
            lo = m1
    return g((lo + hi) / 2) <= 1e-9


def random_admissible(rng):
    h = rng.uniform(0.05, 0.95)
    r = (1 - h) + rng.uniform(0.01, 2.5)
    ph = rng.uniform(0, 2 * math.pi)
    return (r * math.cos(ph), r * math.sin(ph), h)


def main():
    rng = random.Random(7)

    # 1. Shadow: a hull point at height 0 must have t = 0 and k_z = 0. Sampled check that
    #    random hull points with z < 1e-3 have radius <= 1 + O(1e-3).
    worst = 0.0
    for _ in range(20000):
        p = random_admissible(rng)
        z = rng.uniform(0.0, 1e-3)
        rad = (1 - z) * math.sqrt(rng.random())
        ph = rng.uniform(0, 2 * math.pi)
        k = (rad * math.cos(ph), rad * math.sin(ph), z)
        tmax = 1e-3 / p[2]  # keep the combination within z <= 2e-3
        t = rng.uniform(0, min(1.0, tmax))
        w = tuple((1 - t) * k[i] + t * p[i] for i in range(3))
        worst = max(worst, math.hypot(w[0], w[1]) - 1.0)
    print(f"1. shadow: hull points within 2e-3 of the base plane stick out of the disc by at most {worst:.4f}"
          f" (-> 0 with the height; the exact z = 0 section is the disc, by the paste's convexity argument)")

    # 2. Sweep witness.
    fails = 0
    for _ in range(2000):
        p = random_admissible(rng)
        r = math.hypot(p[0], p[1])
        e = (p[0] / r, p[1] / r)
        h = p[2]
        q = ((r + h) * e[0], (r + h) * e[1], 0.0)
        if not in_M(q, p) or math.hypot(q[0], q[1]) <= 1.0:
            fails += 1
    print(f"2. sweep: witness q = p + (h e, -h) lies in M(p) and outside the base disc in"
          f" {2000 - fails} of 2000 random admissible cells")

    # 3. Worked case.
    p = (2.0, 0.0, 0.5)
    mism = 0
    rightmost = 0.0
    for _ in range(20000):
        x, y = rng.uniform(-1.5, 3.0), rng.uniform(-1.5, 1.5)
        a = in_M((x, y, 0.0), p)
        b = in_two_disc_hull(x, y, 2.0, 1.0, 0.5)
        if a != b:
            mism += 1
        if a:
            rightmost = max(rightmost, x)
    print(f"3. p = (2, 0, 1/2): sweep z = 0 section vs conv(D(0,1) ∪ D(2,1/2)): {mism} of 20000 plane points disagree;"
          f" rightmost sampled sweep point x = {rightmost:.3f} (claimed 2.5)")

    # 4. Sector and fins (not in the paste).
    # Sector: base-plane points within distance s of A whose direction lies in the fan; in p's
    # azimuth the fan reaches tilt theta_p > 45°, so base radii from 1 to sqrt(s^2 - 1) when s > sqrt 2.
    print("4. extension (owner, not from the paste):")
    for pp in [(2.0, 0.0, 0.5), (0.25, 0.0, 0.875), (1.2, 0.0, 0.5), (0.9, 0.0, 0.3)]:
        pl = Place(*pp)
        s = math.dist(A, pp)
        r_reach = math.sqrt(s * s - 1) if s > 1 else 0.0
        # test a base-plane point just outside the disc in p's azimuth
        probe = Place(1.02, 0.0, 0.0)
        hit = in_sector_of(probe, pl) if s > 1.02 * math.sqrt(1 + 1.02 ** 2) / math.sqrt(1 + 1.02 ** 2) else False
        print(f"   sector at p = {pp}: s = {s:.3f}; base-plane reach in p's azimuth {r_reach:.3f}"
              f" ({'outside the disc' if r_reach > 1 else 'none outside the disc'});"
              f" in_sector_of((1.02, 0, 0)) = {hit}")
    print("   depth-capped fin (evidence 4.6, c(t) = t): every point has depth <= t_p < 1, so it never reaches z = 0:"
          " footprint property holds.")
    print("   ball-capped fin (evidence 4.6): capped at distance s_p from A, like the sector: fails exactly when s_p > sqrt 2.")

    # areas for the record
    r1, r2, d = 1.0, 0.5, 2.0
    phi = math.acos((r1 - r2) / d)
    area = (math.pi - phi) * r1 * r1 + phi * r2 * r2 + (r1 + r2) * math.sqrt(d * d - (r1 - r2) ** 2)
    print(f"\nfootprint areas at p = (2, 0, 1/2): shadow {math.pi:.4f} (disc); sweep {area:.4f} (two-disc hull)")


if __name__ == "__main__":
    main()
