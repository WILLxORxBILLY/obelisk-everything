# SPDX-License-Identifier: MIT
"""Round 5 check: the "smallest rule with both properties".

Perplexity's answer (literal axial symmetry): W(p) = conv(K ∪ E(p)), E(p) the full circular
spherical sector of tilt <= tilt(p) and radius s_p. Under the repo's reading (each cell's region
rotates with the cell), the same argument gives V(p) = conv(K ∪ Sec(p)) with Sec(p) the repo's
teardrop sector (CellRules.lean `Sec`). Minimality is checked by hand in check_round_5.md. The
open step is heredity of V for s_p < sqrt 2 (for s_p >= sqrt 2, K ⊆ Sec(p) and V = Sec, which is
hereditary by `Sec_hereditary`).

Heredity reduces (see check_round_5.md) to: the radial extent rho_V(d) of V(p) from A is
non-increasing along the fan order, i.e. rho_V(d) >= rho_V(d') whenever d lies in the fan of d'.
rho_V(d) = sup over s in Sec(p) of the exit distance of conv(K ∪ {s}) along d, estimated by
sampling s and bisection on polar.in_shadow_of (an underestimate; refined by hill-climbing).

Also computed: the one-cell gap of V at three cells, as (1/3) ∫ rho_V^3 dω over the fan.

    python3 records/runs/20261022-pplx-triage/check_round_5.py [n_samples] [n_pairs] [grid]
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
from obelisk.polar import (  # noqa: E402
    _fan_tilt, _ray, in_fan_of, in_shadow_of, sector_gap_one_cell, sector_rule, shadow_gap_one_cell,
)

SQRT2 = math.sqrt(2.0)
Q45 = math.pi / 4


def place_from(rho, tilt, psi):
    return Place(rho * math.sin(tilt) * math.cos(psi), rho * math.sin(tilt) * math.sin(psi), 1.0 - rho * math.cos(tilt))


def unit(tilt, psi):
    return (math.sin(tilt) * math.cos(psi), math.sin(tilt) * math.sin(psi), math.cos(tilt))


def tent_exit(s: Place, d, hi=1.5, steps=16):
    """Exit distance along direction d (from A) of conv(K ∪ {s}); bisection on in_shadow_of."""
    lo = 0.0
    hi = min(hi, 1.0 / d[2] - 1e-9)  # stay above the floor
    for _ in range(steps):
        mid = (lo + hi) / 2
        if in_shadow_of(Place(mid * d[0], mid * d[1], 1.0 - mid * d[2]), s):
            lo = mid
        else:
            hi = mid
    return lo


class SectorSampler:
    """Sample points of Sec(p) outside K (tilt > 45°)."""

    def __init__(self, p: Place, rng):
        self.p, self.rng = p, rng
        self.ray = _ray(p)
        self.s = self.ray.s
        self.psi_p = math.atan2(p.y, p.x)

    def fan_tilt(self, psi):
        return _fan_tilt(self.ray, psi)

    def sample(self, cap=False):
        while True:
            psi = self.psi_p + self.rng.uniform(-math.pi, math.pi)
            g = self.fan_tilt(psi)
            if g is None or g <= Q45:
                continue
            tilt = self.rng.uniform(Q45, g)
            rho = self.s if cap else self.s * self.rng.random() ** (1 / 3)
            return place_from(rho, tilt, psi)


def rho_V(sampler: SectorSampler, d, n_samples, refine=40):
    """Radial extent of conv(K ∪ Sec(p)) along unit direction d, from below."""
    best, best_s = 0.0, None
    cands = [sampler.p] + [sampler.sample(cap=(i % 2 == 0)) for i in range(n_samples)]
    for s in cands:
        v = tent_exit(s, d)
        if v > best:
            best, best_s = v, s
    if best_s is None:  # direction outside the fan: no reach
        return 0.0
    # hill-climb around the best sample inside Sec(p)
    rng = sampler.rng
    s = best_s
    for k in range(refine):
        sc = 0.3 * (1 - k / refine) + 0.02
        hh = s.height + rng.gauss(0, sc) * sampler.s
        if not (0.0 < hh < 1.0):
            continue
        cand = Place(s.x + rng.gauss(0, sc) * sampler.s, s.y + rng.gauss(0, sc) * sampler.s, hh)
        vv = (cand.x, cand.y, 1.0 - cand.height)
        if math.sqrt(sum(c * c for c in vv)) > sampler.s or not in_fan_of(vv, sampler.p):
            continue
        v = tent_exit(cand, d)
        if v > best:
            best, s = v, cand
    return best


def random_fan_direction(rng, sampler: SectorSampler):
    while True:
        psi = sampler.psi_p + rng.uniform(-math.pi, math.pi)
        g = sampler.fan_tilt(psi)
        if g is None or g <= Q45:
            continue
        return rng.uniform(Q45 + 1e-3, g), psi


def heredity_check(p: Place, n_samples, n_pairs, rng):
    sampler = SectorSampler(p, rng)
    worst, viol = 0.0, 0
    for _ in range(n_pairs):
        t1, psi1 = random_fan_direction(rng, sampler)
        d1 = unit(t1, psi1)
        q = place_from(1.0, t1, psi1)  # direction holder for fan(d1)
        # d in fan(d1), outside the cone
        for _ in range(1000):
            psi = psi1 + rng.uniform(-math.pi / 2, math.pi / 2)
            t = rng.uniform(Q45 + 1e-3, t1)
            d = unit(t, psi)
            if in_fan_of(d, q):
                break
        else:
            continue
        r1 = rho_V(sampler, d1, n_samples)
        r = rho_V(sampler, d, n_samples)
        gap = r1 - r
        if gap > worst:
            worst = gap
        if gap > 2e-3:
            viol += 1
            print(f"    candidate violation: d'=(tilt {math.degrees(t1):.1f}, az {math.degrees(psi1):.1f}) rho={r1:.4f};"
                  f" d=(tilt {math.degrees(t):.1f}, az {math.degrees(psi):.1f}) rho={r:.4f}")
    return worst, viol


def fan_half_width(sampler: SectorSampler):
    """Largest azimuth offset from p at which the fan still exceeds 45° (bisection on _fan_tilt)."""
    lo, hi = 0.0, math.pi
    for _ in range(50):
        mid = (lo + hi) / 2
        g = sampler.fan_tilt(sampler.psi_p + mid)
        if g is not None and g > Q45 + 1e-12:
            lo = mid
        else:
            hi = mid
    return lo


def gap_V(p: Place, n_samples, n_psi, n_t, rng):
    """(1/3) ∫ rho_V(d)^3 dω over the fan outside the cone (midpoint rule on the fan's own range)."""
    sampler = SectorSampler(p, rng)
    w = fan_half_width(sampler)
    total = 0.0
    dpsi = 2 * w / n_psi
    for i in range(n_psi):
        psi = sampler.psi_p - w + (i + 0.5) * dpsi
        g = sampler.fan_tilt(psi)
        if g is None or g <= Q45:
            continue
        dt = (g - Q45) / n_t
        for j in range(n_t):
            t = Q45 + (j + 0.5) * dt
            r = rho_V(sampler, unit(t, psi), n_samples, refine=15)
            total += r ** 3 / 3 * math.sin(t) * dt * dpsi
    return total


def main():
    n_samples = int(sys.argv[1]) if len(sys.argv) > 1 else 120
    n_pairs = int(sys.argv[2]) if len(sys.argv) > 2 else 60
    grid = int(sys.argv[3]) if len(sys.argv) > 3 else 24
    rng = random.Random(5)
    cells = [("p (#10)", Place(0.25, 0.0, 0.875)), ("q (#10)", Place(0.625, 0.0, 0.4375)),
             ("mid", Place(0.9, 0.0, 0.3)), ("far", Place(2.0, 0.0, 0.5))]

    print("A. Heredity of V(p) = conv(K ∪ Sec(p)) via radial monotonicity along the fan order")
    for name, c in cells:
        s = _ray(c).s
        if s >= SQRT2:
            print(f"  {name}: s = {s:.3f} >= sqrt2, K ⊆ Sec(p), V = Sec: hereditary by Sec_hereditary (Lean)")
            continue
        worst, viol = heredity_check(c, n_samples, n_pairs, rng)
        print(f"  {name}: s = {s:.3f}; {n_pairs} fan-ordered direction pairs; worst rho(d') - rho(d) = {worst:+.4f};"
              f" candidate violations (> 2e-3): {viol}")

    print("\nB. One-cell gaps (V by solid-angle integral of rho_V^3/3; others from polar.py)")
    print(f"  {'cell':8s} {'s':>6s} {'shadow':>9s} {'sector':>9s} {'V=conv(K∪Sec)':>15s}")
    for name, c in cells:
        ray = _ray(c)
        s = ray.s
        big_r = math.hypot(c.x, c.y) / (1 - c.height)
        sh = shadow_gap_one_cell(c.height, big_r)
        if s <= SQRT2:
            se = sector_gap_one_cell(big_r, s)
            v = gap_V(c, n_samples // 2, grid * 2, grid, rng)
        else:
            rv = sector_rule([c])
            se = rv.volume - rv.empty_volume
            v = se  # V = Sec exactly
        print(f"  {name:8s} {s:6.3f} {sh:9.6f} {se:9.6f} {v:15.6f}")


if __name__ == "__main__":
    main()
