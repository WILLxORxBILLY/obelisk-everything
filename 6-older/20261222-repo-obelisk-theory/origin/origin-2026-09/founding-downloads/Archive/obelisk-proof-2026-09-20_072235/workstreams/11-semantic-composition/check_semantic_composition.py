#!/usr/bin/env python3
"""Exact finite checks for REPORT.md.

These checks exercise finite witnesses and algebraic identities. They support,
but do not replace, the quantified written proofs.
"""

from __future__ import annotations

import itertools
import json
import math
from pathlib import Path

OUT = Path(__file__).with_name("checks.json")
checks: list[dict[str, object]] = []


def record(name: str, condition: bool, detail: object) -> None:
    checks.append({"name": name, "passed": bool(condition), "detail": detail})
    if not condition:
        raise AssertionError(f"{name}: {detail}")


def powerset(items):
    items = tuple(items)
    for r in range(len(items) + 1):
        for part in itertools.combinations(items, r):
            yield frozenset(part)


# Non-vacuous witness from REPORT.md.
B = frozenset({"p", "n", "r"})
C = frozenset(
    {
        frozenset(),
        frozenset({"p"}),
        frozenset({"n"}),
        frozenset({"r"}),
        frozenset({"p", "r"}),
        frozenset({"n", "r"}),
    }
)
E = {b: frozenset(A for A in C if b in A) for b in B}

record("C_nonempty_and_contains_empty", bool(C) and frozenset() in C, len(C))
record(
    "C_downward_closed",
    all(A2 in C for A in C for A2 in powerset(A)),
    sorted(len(A) for A in C),
)

# Exhaust every finite F subset B: SC1.
sc1_rows = []
for F in powerset(B):
    EF = frozenset(A for A in C if F <= A)
    intersection = C if not F else frozenset.intersection(*(E[b] for b in F))
    ok = EF == intersection and ((F in C) == bool(EF))
    sc1_rows.append({"F": sorted(F), "compatible": F in C, "world_count": len(EF), "ok": ok})
record("SC1_all_finite_packages", all(row["ok"] for row in sc1_rows), sc1_rows)
record(
    "nontrivial_incompatible_pair",
    bool(E["p"]) and bool(E["n"]) and not (E["p"] & E["n"]),
    {"p_worlds": len(E["p"]), "n_worlds": len(E["n"])},
)

# Treat sector labels as exact disjoint atoms. Gamma is union of atom labels.
def gamma(U):
    return frozenset(("sector", tuple(sorted(A))) for A in U)

all_world_subsets = list(powerset(C))
boolean_ok = True
for U in all_world_subsets:
    for V in all_world_subsets:
        boolean_ok &= gamma(U | V) == gamma(U) | gamma(V)
        boolean_ok &= gamma(U & V) == gamma(U) & gamma(V)
        boolean_ok &= gamma(C - U) == gamma(C) - gamma(U)
record("exact_sector_boolean_embedding", boolean_ok, {"world_subsets_checked": len(all_world_subsets)})

# Finite sector widths are positive and partition 2*pi after normalization.
N = len(C)
normalized_widths = [1 / N] * N
record(
    "finite_world_sectors_nonempty_and_exhaustive",
    all(w > 0 for w in normalized_widths) and math.isclose(sum(normalized_widths), 1.0),
    normalized_widths,
)
# Countable prescription sums geometrically to one; check exact partial formula.
for n in (1, 2, 5, 20):
    partial = sum(2 ** (-(i + 1)) for i in range(n))
    record(
        f"countable_sector_partial_sum_{n}",
        math.isclose(partial, 1 - 2 ** (-n)),
        {"partial": partial, "remainder": 2 ** (-n)},
    )

# Coarse abstraction q merges every world into one cell.
STAR = "*"
def direct(U):
    return frozenset({STAR}) if U else frozenset()

image_laws_ok = True
for U in all_world_subsets:
    image_laws_ok &= (bool(direct(U)) == bool(U))
    for V in all_world_subsets:
        image_laws_ok &= direct(U | V) == direct(U) | direct(V)
        image_laws_ok &= direct(U & V) <= (direct(U) & direct(V))
record("lossy_direct_image_preservation_laws", image_laws_ok, {"pairs_checked": len(all_world_subsets) ** 2})
record(
    "strict_coarse_intersection_failure",
    direct(E["p"] & E["n"]) == frozenset()
    and direct(E["p"]) & direct(E["n"]) == frozenset({STAR}),
    {"joint_image": sorted(direct(E["p"] & E["n"])), "individual_overlap": [STAR]},
)

# Every joint query remains exact if its joint region is propagated.
joint_coarse_ok = all((F in C) == bool(direct(frozenset(A for A in C if F <= A))) for F in powerset(B))
record("coarse_joint_region_preserves_nonrejection", joint_coarse_ok, len(list(powerset(B))))

# A nontrivial refinement chain: identity -> membership of r -> constant.
worlds = tuple(sorted(C, key=lambda A: (len(A), tuple(sorted(A)))))
def q_fine(A):
    return A

def q_mid(A):
    return "has-r" if "r" in A else "no-r"

def q_coarse(A):
    return STAR

def image(fn, U):
    return frozenset(fn(x) for x in U)

refinement_ok = True
for U in all_world_subsets:
    fine = image(q_fine, U)
    mid_direct = image(q_mid, U)
    coarse_direct = image(q_coarse, U)
    refinement_ok &= image(q_mid, fine) == mid_direct
    refinement_ok &= image(lambda _cell: STAR, mid_direct) == coarse_direct
record("refinement_factorization", refinement_ok, {"levels": 3, "subsets_checked": len(all_world_subsets)})

# Cone map: distance scales by 1-z/H, is injective below apex, collapses at apex.
R, H = 1.0, 1.0
p1, p2 = (1.0, 0.0), (0.0, 1.0)
def phi(p, z):
    scale = 1.0 - z / H
    return (scale * p[0], scale * p[1], z)

def dist(a, b):
    return math.sqrt(sum((x - y) ** 2 for x, y in zip(a, b)))

for z in (0.0, 0.25, 0.75):
    lhs = dist(phi(p1, z), phi(p2, z))
    rhs = (1 - z / H) * dist(p1, p2)
    record(f"cone_slice_scaling_z_{z}", math.isclose(lhs, rhs) and lhs > 0, {"lhs": lhs, "rhs": rhs})
record("cone_apex_collapse", phi(p1, H) == phi(p2, H) == (0.0, 0.0, H), phi(p1, H))

# Rotating marker witness on a homothetic outer cone. For base anchors,
# inverse homothety lands exactly on x^2+y^2=1,z=0; marker z=-q/4,
# hence it is on outer boundary and outside K_sem.
c = (0.0, 0.0, 0.25)
qgap = 0.4
def hq(a):
    return tuple(cj + (1 + qgap) * (aj - cj) for aj, cj in zip(a, c))

marker_rows = []
for phase in (0.0, 2 * math.pi / 3, 4 * math.pi / 3):
    for t in (0.0, 0.3, 1.7):
        a = (math.cos(t + phase), math.sin(t + phase), 0.0)
        m = hq(a)
        inv = tuple(cj + (mj - cj) / (1 + qgap) for mj, cj in zip(m, c))
        on_anchor_boundary = math.isclose(inv[0] ** 2 + inv[1] ** 2, 1.0) and math.isclose(inv[2], 0.0)
        outside_inner_cone = m[2] < 0.0
        marker_rows.append(on_anchor_boundary and outside_inner_cone)
record("rotating_markers_on_outer_scaffold_and_outside_semantic_cone", all(marker_rows), {"samples": len(marker_rows), "marker_z": -qgap / 4})

# Required-work formulas for the unit cone.
V = math.pi / 3
def cost(q):
    return V * ((1 + q) ** 3 - 1)

qs = [1.0, 0.5, 0.1, 1e-6]
record(
    "static_constant_density_finite_positive_monotone",
    all(math.isfinite(cost(q)) and cost(q) > 0 for q in qs)
    and all(cost(qs[i]) > cost(qs[i + 1]) for i in range(len(qs) - 1)),
    {str(q): cost(q) for q in qs},
)
record("static_constant_density_vanishes", cost(1e-9) < 4 * V * 1e-9, cost(1e-9))

# q-dependent normalization gives finite C(q)=1 and no vanishing.
volumes = [V * ((1 + q) ** 3 - 1) for q in (1.0, 0.1, 1e-6)]
normalized_costs = [(1 / vol) * vol for vol in volumes]
record("dynamic_normalized_density_nonvanishing_counterexample", all(math.isclose(x, 1.0) for x in normalized_costs), normalized_costs)

# Fixed geometry plus e^-t density changes score without geometric progress.
fixed_volume = cost(0.5)
dynamic_costs = [math.exp(-t) * fixed_volume for t in (0.0, 1.0, 2.0)]
record(
    "dynamic_density_changes_without_geometry",
    dynamic_costs[0] > dynamic_costs[1] > dynamic_costs[2] > 0,
    dynamic_costs,
)

# Integral of 1/s from epsilon to q equals log(q/epsilon), diverging as epsilon -> 0.
q_shell = 1.0
cutoffs = [1e-1, 1e-3, 1e-6, 1e-12]
truncated = [math.log(q_shell / eps) for eps in cutoffs]
record("nonintegrable_inverse_distance_diverges", all(a < b for a, b in zip(truncated, truncated[1:])), truncated)

# Pairwise compatibility need not imply triple compatibility.
B3 = frozenset({"a", "b", "c"})
C3 = frozenset(F for F in powerset(B3) if F != B3)
E3 = {b: frozenset(A for A in C3 if b in A) for b in B3}
pairs_nonempty = all(E3[x] & E3[y] for x, y in itertools.combinations(B3, 2))
triple_empty = not frozenset.intersection(*(E3[b] for b in B3))
record("pairwise_does_not_imply_triple", pairs_nonempty and triple_empty, {"pairs_nonempty": pairs_nonempty, "triple_empty": triple_empty})

result = {
    "status": "passed",
    "checks_total": len(checks),
    "checks_passed": sum(1 for c in checks if c["passed"]),
    "checks_failed": sum(1 for c in checks if not c["passed"]),
    "checks": checks,
    "scope": "finite witness and exact/numerical identities; not a proof-assistant certificate or empirical validation",
}
OUT.write_text(json.dumps(result, indent=2, sort_keys=True) + "\n", encoding="utf-8")
print(json.dumps({k: result[k] for k in ("status", "checks_total", "checks_passed", "checks_failed")}, sort_keys=True))
