"""Synthetic exact diagnostics for the Obelisk delta audit.

These examples test mathematical implications of declared profile formulas.
They are not proofs of Obelisk's empirical or semantic theory.
"""
from __future__ import annotations

import json
import sympy as sp

h, theta = sp.symbols("h theta", real=True)
pi = sp.pi

# D1: affine radial profile plus shared rim/apex is necessarily the cone.
alpha, beta = sp.symbols("alpha beta", real=True)
sol = sp.solve([sp.Eq(alpha, 1), sp.Eq(alpha + beta, 0)], [alpha, beta], dict=True)[0]
affine_profile = sp.simplify((alpha + beta * h).subs(sol))
affine_gap_integrand = sp.simplify(affine_profile**2 - (1 - h) ** 2)

# D2: smooth axisymmetric and non-axisymmetric profiles with exactly equal volume.
k = h * (1 - h)
c0 = sp.Rational(1, 2)
d = sp.Rational(1, 4)
a = (-20 + sp.sqrt(574)) / 8
b_axis = c0
b_lopsided = a + d * sp.cos(theta)
R_axis = 1 - h + k * b_axis
R_lopsided = 1 - h + k * b_lopsided

def gap_volume(R):
    return sp.simplify(
        sp.Rational(1, 2)
        * sp.integrate(sp.integrate(R**2 - (1 - h) ** 2, (theta, 0, 2 * pi)), (h, 0, 1))
    )

G_axis = gap_volume(R_axis)
G_lopsided = gap_volume(R_lopsided)

# D3: H10's one-channel law has no population-count factor.
tau = sp.Integer(1)
act = sp.Rational(1, 2)
beta0 = sp.Rational(1, 2)
u = sp.Integer(1)
R_h10 = 1 - h + k * beta0
A_h10 = sp.simplify(
    sp.integrate(sp.integrate(R_h10 * k * beta0 * (1 - beta0), (theta, 0, 2 * pi)), (h, 0, 1))
)
Gprime_h10 = sp.simplify(-tau * act * A_h10 * u)

# D4: C3's auxiliary allocation decreases with activation.
a_lo, a_hi = sp.Rational(1, 4), sp.Rational(3, 4)
e_lo = 1 - a_lo
e_hi = 1 - a_hi

result = {
    "label": "synthetic_diagnostics_not_proofs_of_the_theory",
    "D1_affine_shared_endpoints": {
        "solution": {str(k): str(v) for k, v in sol.items()},
        "profile": str(affine_profile),
        "gap_integrand": str(affine_gap_integrand),
        "conclusion": "Affine-in-height plus R(0)=1 and R(1)=0 forces R=1-h and zero exterior volume."
    },
    "D2_equal_volume_distinct_shape": {
        "axis_profile": str(R_axis),
        "lopsided_profile": str(R_lopsided),
        "lopsided_coefficient_min": str(sp.simplify(a-d)),
        "lopsided_coefficient_max": str(sp.simplify(a+d)),
        "axis_volume": str(G_axis),
        "lopsided_volume": str(G_lopsided),
        "difference": str(sp.simplify(G_lopsided-G_axis)),
        "conclusion": "Installed exterior volume does not identify rotational symmetry or full 3D shape."
    },
    "D3_h10_population_count_nonidentification": {
        "A_total_one_channel": str(A_h10),
        "Gprime": str(Gprime_h10),
        "N_values_compared": [10, 1000],
        "Gprime_for_each_N": [str(Gprime_h10), str(Gprime_h10)],
        "conclusion": "With all displayed H10 inputs fixed, changing group size alone changes nothing because N is absent."
    },
    "D4_c3_auxiliary_effort_direction": {
        "rule": "e=E*theta*(1-a), with E=theta=1",
        "a_low": str(a_lo),
        "e_low": str(e_lo),
        "a_high": str(a_hi),
        "e_high": str(e_hi),
        "difference_high_minus_low": str(sp.simplify(e_hi-e_lo)),
        "conclusion": "This historical auxiliary rule runs opposite to a monotone activation-to-total-effort premise."
    }
}

out = "/Users/founder/.hermes/tmp/obelisk-155232187-audit/math-review/diagnostics.json"
with open(out, "w", encoding="utf-8") as f:
    json.dump(result, f, indent=2, sort_keys=True)
print(json.dumps(result, indent=2, sort_keys=True))
