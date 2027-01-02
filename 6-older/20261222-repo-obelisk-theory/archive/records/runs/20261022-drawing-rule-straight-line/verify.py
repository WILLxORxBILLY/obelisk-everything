# SPDX-License-Identifier: MIT
"""Reproduce the straight-line test (external/perplexity-report.md) with the repo's own rules.

Run from the repo root with any Python 3.9+; no third-party packages are needed.
The package __init__ asks importlib for an installed version, so the modules are
loaded directly without executing it.

    python3 records/runs/20261022-drawing-rule-straight-line/verify.py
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

from obelisk.geometry import Place, departure  # noqa: E402
from obelisk.polar import (  # noqa: E402
    interior_share_one_cell,
    monte_carlo_gap,
    sector_gap_one_cell,
    sector_rule,
    shadow_gap_one_cell,
)

A = (0.0, 0.0, 1.0)
B = (1.0, 0.0, 0.0)  # a point of the base rim, azimuth 0


def polar(pl: Place) -> tuple[float, float, float]:
    """(R = tan tilt, s = distance from A, t = depth below A)."""
    r = math.hypot(pl.x, pl.y)
    t = 1.0 - pl.height
    return r / t, math.hypot(r, t), t


def direction_functional(big_r: float) -> float:
    """E(theta) with the hull one-cell gap = t * E / 3 (evidence file 4.1)."""
    return math.sqrt(big_r * big_r - 1.0) - math.acos(1.0 / big_r)


def minkowski_gap_one_cell(big_r: float, t: float) -> float:
    """t * E * (3 - 3t + t^2) / 3 (evidence file 4.4; closed form, not yet in polar.py)."""
    return t * direction_functional(big_r) * (3.0 - 3.0 * t + t * t) / 3.0


def report(name: str, pl: Place, mc_samples: int) -> dict[str, float]:
    big_r, s, t = polar(pl)
    row = {
        "tilt_deg": math.degrees(math.atan(big_r)),
        "s": s,
        "departure": departure(pl),
        "interior": interior_share_one_cell(big_r),
        "shadow": shadow_gap_one_cell(pl.height, big_r),
        "sector": sector_gap_one_cell(big_r, s),
        "minkowski": minkowski_gap_one_cell(big_r, t),
    }
    rv = sector_rule([pl])
    row["sector_quadrature"] = rv.volume - rv.empty_volume
    for rule in ("shadow", "sector"):
        g, se = monte_carlo_gap([pl], rule, samples=mc_samples, seed=1)
        row[f"mc_{rule}"] = g
        row[f"mc_{rule}_se"] = se
    print(f"{name}: (x, y, h) = ({pl.x}, {pl.y}, {pl.height})")
    for k, v in row.items():
        print(f"  {k:20s} {v: .8f}")
    return row


def main() -> None:
    samples = int(sys.argv[1]) if len(sys.argv) > 1 else 300_000
    p = Place(0.25, 0.0, 0.875)
    q = Place((p.x + B[0]) / 2, 0.0, (p.height + B[2]) / 2)  # q = (p + B)/2
    assert (q.x, q.height) == (0.625, 0.4375)

    rp = report("p", p, samples)
    rq = report("q = (p+B)/2", q, samples)

    print("\nsign of the change p -> q (negative = gap shrank):")
    for rule in ("shadow", "minkowski", "sector"):
        d = rq[rule] - rp[rule]
        print(f"  {rule:10s} {d:+.8f}  ({'grows' if d > 0 else 'shrinks'})")

    print("\nsector gap along the whole segment from p toward B (fraction lam of the way):")
    for k in range(0, 10):
        lam = k / 10.0
        x = p.x + lam * (B[0] - p.x)
        h = p.height + lam * (B[2] - p.height)
        pl = Place(x, 0.0, h)
        big_r, s, t = polar(pl)
        g_sec = sector_gap_one_cell(big_r, s) if s <= math.sqrt(2) else float("nan")
        print(
            f"  lam={lam:.1f}  s={s:.4f}  departure={departure(pl):.4f}"
            f"  shadow={shadow_gap_one_cell(h, big_r):.6f}  sector={g_sec:.6f}"
        )

    # External report's exact cross-check values (its own derivation, not the repo's)
    ext = {"shadow_p": 0.02853555, "shadow_q": 0.00624287, "sector_p": 0.00118533, "sector_q": 0.00222029}
    ok = (
        abs(rp["shadow"] - ext["shadow_p"]) < 1e-8
        and abs(rq["shadow"] - ext["shadow_q"]) < 1e-8
        and abs(rp["sector"] - ext["sector_p"]) < 1e-8
        and abs(rq["sector"] - ext["sector_q"]) < 1e-8
    )
    print(f"\nexternal report's four volumes reproduced to 1e-8: {ok}")


if __name__ == "__main__":
    main()
