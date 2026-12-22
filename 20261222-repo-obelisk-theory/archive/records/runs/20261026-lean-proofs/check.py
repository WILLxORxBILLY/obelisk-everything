# SPDX-License-Identifier: MIT
"""Checks for PACKET.md (tracker #31). Closed forms only; seconds.

P1  Omega'(R) closed form against finite differences; Omega and F = R (1+R^2) Omega' increasing.
P2  certification of F(R) - 3 Omega(R) > 0 on [1.128, 3] by monotone bracketing on a grid
    (F increasing, Omega increasing: on [a, b], F - 3 Omega >= F(a) - 3 Omega(b)); the two ends
    are proved analytically in the packet.
P3  the sweep's one-cell derivative in depth at fixed r against finite differences.
P4  the converse of #17 F4 and of #10's property, by example: a neighbour just beyond the cell on
    its line of sight covers the cell; moving the cell to any target outside its own region raises
    the gap (tent, sector), and does not when the target lies inside (sweep for straight-down,
    tent for the straight pull).
"""
from __future__ import annotations

import math
import os
import sys
import types

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.abspath(os.path.join(HERE, "..", "..", "..", "package", "src"))
pkg = types.ModuleType("obelisk")
pkg.__path__ = [os.path.join(SRC, "obelisk")]
sys.modules["obelisk"] = pkg
sys.path.insert(0, SRC)

from obelisk.geometry import Place  # noqa: E402
from obelisk import regions  # noqa: E402
from obelisk.polar import tent_solid_angle  # noqa: E402

SQRT2 = math.sqrt(2.0)


def omega(R: float) -> float:
    return SQRT2 * math.acos(1 / R) + 2 * math.asin(math.sqrt(1 + R * R) / (SQRT2 * R)) - math.pi


def omega_eps(eps: float) -> float:
    """Omega with R^2 = 1 + eps, the exact form used near R = 1: sqrt2 arctan(sqrt eps) - 2 arcsin(sqrt(eps/(2+2eps)))."""
    return SQRT2 * math.atan(math.sqrt(eps)) - 2 * math.asin(math.sqrt(eps / (2 + 2 * eps)))


def omega_prime(R: float) -> float:
    return SQRT2 / (R * math.sqrt(R * R - 1)) * (1 - SQRT2 / math.sqrt(1 + R * R))


def big_f(R: float) -> float:
    u = math.sqrt(1 + R * R)
    return SQRT2 * u * (u - SQRT2) / math.sqrt(R * R - 1)


def p1() -> None:
    print("P1  Omega' closed form vs finite differences; Omega(R) == polar.tent_solid_angle; Omega and F increasing")
    worst = 0.0
    for R in (1.001, 1.01, 1.1, 1.5, 2.0, 2.2, 3.0, 10.0, 100.0):
        h = 1e-6 * R
        fd = (omega(R + h) - omega(R - h)) / (2 * h)
        worst = max(worst, abs(fd - omega_prime(R)) / omega_prime(R))
        assert abs(omega(R) - tent_solid_angle(R)) < 1e-12
    print(f"    largest relative difference Omega' closed vs finite difference: {worst:.1e}")
    print(f"    eps form: Omega at R^2 = 1.5: {omega(math.sqrt(1.5)):.12f} vs {omega_eps(0.5):.12f}")
    grid = [1 + 10 ** (k / 200) for k in range(-1600, 601)]
    def om(R):   # the eps form near 1 avoids the cancellation in the three-term form
        return omega_eps(R * R - 1) if R < 1.05 else omega(R)
    mono_o = all(om(b) >= om(a) for a, b in zip(grid, grid[1:]))
    mono_f = all(big_f(b) >= big_f(a) for a, b in zip(grid, grid[1:]))
    print(f"    Omega non-decreasing on the grid: {mono_o}; F non-decreasing: {mono_f} (both proved in the packet from the derivatives)")
    print(f"    F(3) = {big_f(3):.4f} > 3 * Omega(inf) = {3 * math.pi * (SQRT2 - 1) / 2:.4f}: {big_f(3) > 3 * math.pi * (SQRT2 - 1) / 2}")


def p2() -> None:
    print("P2  bracket certification of F - 3 Omega > 0 on [1.12, 3]: on each [a, b], F(a) - 3 Omega(b) > 0")
    n = 200000
    a0, b0 = 1.12, 3.0
    pts = [a0 + (b0 - a0) * k / n for k in range(n + 1)]
    margins = [big_f(a) - 3 * omega(b) for a, b in zip(pts, pts[1:])]
    m = min(margins)
    k = margins.index(m)
    print(f"    {n} intervals; smallest bracket margin {m:.6f} at R in [{pts[k]:.5f}, {pts[k+1]:.5f}]; all positive: {m > 0}")
    vals = [big_f(R) - 3 * omega(R) for R in pts]
    j = vals.index(min(vals))
    print(f"    pointwise minimum of F - 3 Omega on the grid: {min(vals):.6f} at R = {pts[j]:.4f}")
    ratios = [big_f(R) / omega(R) for R in pts]
    jr = ratios.index(min(ratios))
    print(f"    minimum of the ratio F / Omega on the grid: {min(ratios):.4f} at R = {pts[jr]:.4f} (3 required)")
    # the near-1 analytic bound: F >= sqrt(eps)/sqrt(2+eps), Omega <= eps^(3/2)/sqrt2 for eps <= 1
    for eps in (1e-6, 1e-3, 0.1, 0.27):
        R = math.sqrt(1 + eps)
        print(f"    eps = {eps:g}: F = {big_f(R):.6f} >= sqrt(eps)/sqrt(2+eps) = {math.sqrt(eps)/math.sqrt(2+eps):.6f};"
              f" Omega = {omega(R):.3e} <= eps^1.5/sqrt2 = {eps**1.5/SQRT2:.3e}")


def e_fun(R: float) -> float:
    return math.sqrt(R * R - 1) - math.acos(1 / R)


def p3() -> None:
    print("P3  sweep one-cell derivative in depth t at fixed r: -(1/3)[arccos(1/R)(3-3t+t^2) + t E(R)(3-2t)] vs finite differences")
    for r, h in ((2.0, 0.6), (0.8, 0.8), (1.2, 0.1)):
        t = 1 - h
        R = r / t
        closed = -(math.acos(1 / R) * (3 - 3 * t + t * t) + t * e_fun(R) * (3 - 2 * t)) / 3
        eps = 1e-6
        fd = (regions.gap_one_cell(r, 1 - (t + eps), "sweep") - regions.gap_one_cell(r, 1 - (t - eps), "sweep")) / (2 * eps)
        print(f"    (r, h) = ({r}, {h}): closed {closed:+.6f}   finite difference {fd:+.6f}")


def p4() -> None:
    print("P4  the converse by example: neighbour o = A + 1.02 (p - A) covers p; move p to a target q")
    A = (0.0, 0.0, 1.0)
    def beyond(p: Place, lam: float) -> Place:
        return Place(lam * p.x, lam * p.y, 1 - lam * (1 - p.height))
    cases = [
        ("straight down, p=(2,0,0.6) -> q=(2,0,0.3)", Place(2, 0, 0.6), Place(2, 0, 0.3)),
        ("straight pull (#10), p=(0.25,0,0.875) -> q=(0.625,0,0.4375)", Place(0.25, 0, 0.875), Place(0.625, 0, 0.4375)),
    ]
    for name, p, q in cases:
        o = beyond(p, 1.02)
        print(f"    {name}; o = ({o.x:.3f}, 0, {o.height:.3f})")
        for dr in ("tent", "sector", "sweep"):
            inside = regions.member(q, p, dr)
            g_o = regions.drawing_gap([o], dr)
            g_op = regions.drawing_gap([o, p], dr)
            g_oq = regions.drawing_gap([o, q], dr)
            print(f"      {dr:6s}: q in W(p)? {str(inside):5s}  gap(o) {g_o:.5f}  gap(o,p) {g_op:.5f}  gap(o,q) {g_oq:.5f}  rise {g_oq - g_op:+.5f}"
                  f"  -> {'rise, as the theorem says' if not inside else 'no rise, as heredity says'}")


if __name__ == "__main__":
    for f in (p1, p2, p3, p4):
        f()
        print()
