#!/usr/bin/env python3
"""Executable checks for the explicit kernel witness.

These checks support REPORT.md; they are not a proof assistant or empirical test.
"""

from __future__ import annotations

import json
import math
from pathlib import Path


OUT = Path(__file__).with_name("verification.json")
checks: list[dict[str, object]] = []


def _powerset(items):
    seq = list(items)
    for mask in range(1 << len(seq)):
        yield {seq[i] for i in range(len(seq)) if mask & (1 << i)}


def check(name: str, condition: bool, detail: object = None) -> None:
    if not condition:
        raise AssertionError(name)
    checks.append({"name": name, "passed": True, "detail": detail})


# Compatibility system C.
bi, bo, b0 = "b_in", "b_out", "b_0"
B = frozenset({bi, bo, b0})
C = {
    frozenset(),
    frozenset({bi}),
    frozenset({bo}),
    frozenset({b0}),
    frozenset({bi, b0}),
    frozenset({bo, b0}),
}
check(
    "compatibility family is downward closed",
    all(frozenset(sub) in C for A in C for sub in _powerset(A)),
    {"beliefs": len(B), "compatible_sets": len(C)},
)
check("all witness beliefs are nonrejected", all(frozenset({b}) in C for b in B))
check(
    "active beliefs are jointly incompatible",
    frozenset({bi, bo}) not in C,
)

# Overlapping schools.
S1, S2 = {bi, b0}, {bo, b0}
check("schools overlap", S1 & S2 == {b0})
check("schools are not a partition", bool(S1 & S2))

# Explicit trajectory and interactions at representative finite times.
for t in (0.0, 0.25, 1.0, 10.0, 100.0):
    q = math.exp(-t)
    u_in, u_out, u_idle = -2.0 * q, q, 0.0
    check(f"q positive at t={t}", q > 0.0)
    check(f"inward active at t={t}", u_in < 0.0)
    check(f"outward active at t={t}", u_out > 0.0)
    check(f"inactive belief at t={t}", u_idle == 0.0)
    check(
        f"net law qdot=-q at t={t}",
        math.isclose(u_in + u_out + u_idle, -q, rel_tol=0.0, abs_tol=1e-15),
    )

# c=(0,0,1/4), base-rim anchor a=(cos(theta),sin(theta),0).
# Orbit point h_q(a) lies on the transformed base plane z=-q/4 and rim r=1+q.
phases = (0.0, 2.0 * math.pi / 3.0, 4.0 * math.pi / 3.0)
for t in (0.0, 0.5, 3.0):
    q = math.exp(-t)
    for phase in phases:
        theta = t + phase
        x = (1.0 + q) * math.cos(theta)
        y = (1.0 + q) * math.sin(theta)
        z = 0.25 + (1.0 + q) * (0.0 - 0.25)
        check(
            f"orbit is on transformed base rim t={t} phase={phase}",
            math.isclose(math.hypot(x, y), 1.0 + q, rel_tol=1e-14)
            and math.isclose(z, -q / 4.0, rel_tol=1e-14, abs_tol=1e-15),
        )

# Volume and work identities for K with R=H=1.
V = math.pi / 3.0
for q in (1.0, 0.5, 0.01):
    Cq = V * ((1.0 + q) ** 3 - 1.0)
    dCdq = math.pi * (1.0 + q) ** 2
    power = q * dCdq
    check(f"residual work positive q={q}", Cq > 0.0)
    check(f"removal power positive q={q}", power > 0.0)
check("initial total work equals 7pi/3", math.isclose(V * 7.0, 7.0 * math.pi / 3.0))
check("work tends to zero with q", V * ((1.0 + 1e-9) ** 3 - 1.0) < 4e-9)

# Counterexamples.
C_pair = {frozenset(), frozenset({"p"}), frozenset({"n"})}
check(
    "singleton nonrejection does not imply pair compatibility",
    frozenset({"p"}) in C_pair
    and frozenset({"n"}) in C_pair
    and frozenset({"p", "n"}) not in C_pair,
)
B3 = {"a", "b", "c"}
C3 = {frozenset(s) for s in _powerset(B3) if len(s) < 3}
check(
    "pairwise compatibility does not imply triple compatibility",
    all(frozenset(pair) in C3 for pair in ({"a", "b"}, {"a", "c"}, {"b", "c"}))
    and frozenset(B3) not in C3,
)
check(
    "divergent density has finite integral",
    math.isclose(2.0 * math.sqrt(0.25), 1.0),
    {"rho": "s^-1/2", "epsilon": 0.25, "integral": 1.0},
)
check(
    "finite-time arrival counterexample",
    math.isclose((1.0 - 2.0 / 2.0) ** 2, 0.0),
    {"law": "qdot=-sqrt(q)", "q0": 1, "arrival_time": 2},
)

result = {
    "status": "passed",
    "check_count": len(checks),
    "checks": checks,
    "scope": "Exact finite/numerical checks of the explicit witness and counterexamples; not a proof-assistant certificate or empirical validation.",
}
OUT.write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
print(json.dumps({"status": "passed", "check_count": len(checks), "output": str(OUT)}))
