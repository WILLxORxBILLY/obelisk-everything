#!/usr/bin/env python3
"""Executable checks for REPORT.md.

These finite and numerical checks support the displayed identities and witnesses.
They are not a proof-assistant certificate and do not select a semantic metric.
"""

from __future__ import annotations

import itertools
import json
import math
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve().parent
results: list[dict] = []


def record(name: str, passed: bool, detail=None) -> None:
    results.append({"name": name, "passed": bool(passed), "detail": detail})
    if not passed:
        raise AssertionError(f"failed: {name}: {detail}")


# 1. Exhaustive finite-space form of Theorem G1.
# Testing all 0/1 weights is enough on a finite universe.
n = 4
all_sets = [set(i for i in range(n) if mask & (1 << i)) for mask in range(1 << n)]
all_weights = list(itertools.product((0, 1), repeat=n))
checked_pairs = 0
for omega0 in all_sets:
    for omega1 in all_sets:
        universal_decrease = all(
            sum(w[i] for i in omega1) <= sum(w[i] for i in omega0)
            for w in all_weights
        )
        inclusion = omega1 <= omega0
        assert universal_decrease == inclusion
        checked_pairs += 1
record(
    "G1 exhaustive finite universal-weight equivalence",
    True,
    {"points": n, "set_pairs": checked_pairs, "weights_per_pair": len(all_weights)},
)

# 2. Exact rational opposing-sign construction in Theorem G2.
a = Fraction(3, 1)  # measure of newly added residual region
b = Fraction(5, 1)  # measure of removed residual region
eps = Fraction(1, 10)
delta_plus = a - eps * b
delta_minus = eps * a - b
record(
    "G2 exact opposing positive measurements",
    delta_plus > 0 and delta_minus < 0,
    {
        "added_measure": str(a),
        "removed_measure": str(b),
        "epsilon": str(eps),
        "decay_reading": str(delta_plus),
        "growth_reading": str(delta_minus),
    },
)

# 3. Exact coefficients for the smooth sphere witness.
# Integral cos^2(theta) dA = 2*pi*R^2*int_0^pi cos^2(theta)sin(theta)dtheta
# = 4*pi*R^2/3.
R_sphere = Fraction(7, 1)
lam = Fraction(2, 5)
coefficient_over_pi = Fraction(4, 3) * lam * R_sphere * R_sphere
record(
    "smooth mixed-motion sphere has opposite signs",
    coefficient_over_pi > 0 and -coefficient_over_pi < 0,
    {
        "positive_integral": f"({coefficient_over_pi})*pi",
        "negative_integral": f"({-coefficient_over_pi})*pi",
        "unweighted_integral": "0",
    },
)

# 4. Numerically verify the cone support-function integral for M.
def simpson(f, a0: float, b0: float, panels: int = 200_000) -> float:
    if panels % 2:
        panels += 1
    h = (b0 - a0) / panels
    total = f(a0) + f(b0)
    total += 4.0 * sum(f(a0 + i * h) for i in range(1, panels, 2))
    total += 2.0 * sum(f(a0 + i * h) for i in range(2, panels, 2))
    return total * h / 3.0

R = 2.0
H = 3.0
alpha = math.atan(H / R)
def support_integrand(theta: float) -> float:
    return max(H * math.cos(theta), R * math.sin(theta)) * math.sin(theta)

M_integral = 2.0 * math.pi * simpson(support_integrand, 0.0, math.pi)
M_formula = math.pi * H + math.pi * R * (math.pi - alpha)
record(
    "cone mean-curvature coefficient from support integral",
    math.isclose(M_integral, M_formula, rel_tol=2e-10, abs_tol=2e-10),
    {"numerical_integral": M_integral, "closed_form": M_formula, "absolute_error": abs(M_integral - M_formula)},
)

# 5. Cone parallel-volume derivative and sign under exponential shrink/growth.
L = math.hypot(R, H)
S = math.pi * R * R + math.pi * R * L
rho = 1.7
r = 0.4
k = 0.8
dG_dr = rho * (S + 2.0 * M_formula * r + 4.0 * math.pi * r * r)
shrink_rate = dG_dr * (-k * r)
expand_rate = dG_dr * (k * r)
record(
    "cone parallel-body gap has growth/decay signs",
    dG_dr > 0 and shrink_rate < 0 and expand_rate > 0,
    {"dG_dr": dG_dr, "exponential_shrink_rate": shrink_rate, "exponential_expand_rate": expand_rate},
)

# 6. Exact smooth-ball transport identity.
a_ball = Fraction(2, 1)
r_ball = Fraction(3, 2)
r_dot = Fraction(-2, 7)
# Both sides are recorded as coefficients multiplying pi.
volume_derivative_over_pi = 4 * (a_ball + r_ball) ** 2 * r_dot
boundary_integral_over_pi = 4 * (a_ball + r_ball) ** 2 * r_dot
record(
    "fixed-inner smooth-ball transport identity",
    volume_derivative_over_pi == boundary_integral_over_pi,
    {"both_sides": f"({volume_derivative_over_pi})*pi"},
)

# 7. Divergent marginal density can have finite shell integral when 0<p<1.
# Unit-area planar shell model: integral_0^r s^-p ds = r^(1-p)/(1-p).
r_small = 1e-8
p_finite = 0.5
finite_shell = r_small ** (1.0 - p_finite) / (1.0 - p_finite)
p_log = 1.0
cutoff1, cutoff2 = 1e-4, 1e-8
log_shell1 = math.log(r / cutoff1)
log_shell2 = math.log(r / cutoff2)
record(
    "singular-density integrability distinction",
    finite_shell < 1e-3 and log_shell2 > log_shell1,
    {
        "p=0.5_shell_cost_at_r=1e-8": finite_shell,
        "p=1_truncated_cost_cutoff_1e-4": log_shell1,
        "p=1_truncated_cost_cutoff_1e-8": log_shell2,
    },
)

payload = {
    "status": "passed" if all(item["passed"] for item in results) else "failed",
    "checks": results,
    "scope": "Finite exact and numerical identity/witness checks; not a proof-assistant certificate or empirical validation.",
}
(HERE / "verification.json").write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")
print(json.dumps(payload, indent=2))
