# SPDX-License-Identifier: MIT
"""Example 2 for tracker #17: the neighbour sits just beyond p on p's own line of sight from A.

o2 = A + 1.02 (p - A) = (2.04, 0, 0.592).  Then p is in o2's shadow tent and in o2's sector
(A-dominance: same direction, smaller distance), so {o2, p} has the gap of {o2} under both rules.
Lowering p straight down to p' = (2, 0, 0.3) takes it outside both: the sector because p' is
farther from A than o2 (2.119 > 2.081), the shadow because p' lies outside o2's section disc at
z = 0.3.  So the shadow and the sector gaps both RISE; the Minkowski gap cannot (proof in verify.py).

    python3 records/runs/20261022-shadow-vs-minkowski/verify2.py [mc_samples]
"""
from __future__ import annotations

import math
import sys

sys.path.insert(0, __import__("os").path.dirname(__file__))
from verify import O, P, P2, in_minkowski_of, mc_counts, section_gap  # noqa: E402
from obelisk.geometry import Place  # noqa: E402
from obelisk.polar import in_sector_of, in_shadow_of, sector_rule  # noqa: E402

lam = 1.02
O2 = Place(lam * P.x, 0.0, 1.0 - lam * (1.0 - P.height))


def main(n: int) -> None:
    s = lambda c: math.hypot(c.axis_distance, 1 - c.height)  # noqa: E731
    print(f"o2 = ({O2.x:.3f}, 0, {O2.height:.3f}), distance from A {s(O2):.3f};  p {s(P):.3f};  p' {s(P2):.3f}")
    print(f"  p in o2's tent {in_shadow_of(P, O2)}, sector {in_sector_of(P, O2)}, sweep {in_minkowski_of(P, O2)};"
          f"  p' in o2's tent {in_shadow_of(P2, O2)}, sector {in_sector_of(P2, O2)}, sweep {in_minkowski_of(P2, O2)}")
    print(f"  section of o2's tent at z = 0.3: end disc centre {0.3/O2.height*O2.x:.3f}, radius {1-0.3/O2.height:.3f}, outer edge {0.3/O2.height*O2.x+1-0.3/O2.height:.3f} < 2.000")
    configs = {"{o2}": [O2], "{o2,p}": [O2, P], "{o2,p'}": [O2, P2]}
    print("  rule        config     Monte Carlo (+- 1 sigma)   hits     second method")
    for rule in ("shadow", "minkowski", "sector"):
        res = mc_counts(configs, rule, n, seed=21)
        for name, cells in configs.items():
            g, e, k = res[name]
            second = {"shadow": f"sections {section_gap(cells):.4f}",
                      "minkowski": "equal to {o2} by proof",
                      "sector": f"quadrature {sector_rule(cells).gap:.4f}"}[rule]
            print(f"  {rule:10s}  {name:8s}   {g:.4f} +- {e:.4f}        {k:6d}   {second}")
    print(f"  shadow rise by sections: {section_gap([O2, P2]) - section_gap([O2]):.4f};  sector rise by quadrature: {sector_rule([O2, P2]).gap - sector_rule([O2]).gap:.4f}")


if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 100000)
