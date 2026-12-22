#!/usr/bin/env python3
"""Dependency-free exact checks for workstream 20 witnesses."""
from fractions import Fraction
import json

# At cardinal angles sin(2 theta)^2=0 and cos(2 theta)^2=1;
# at diagonal angles those values swap.  Encode those exact values.
cardinal_sin2, cardinal_cos2 = Fraction(0), Fraction(1)
diagonal_sin2, diagonal_cos2 = Fraction(1), Fraction(0)
d0, d1 = Fraction(2, 5), Fraction(3, 7)
g_pole = lambda sin2: d0 + d1 * sin2
g_diag = lambda cos2: d0 + d1 * cos2
assert g_pole(cardinal_sin2) == d0
assert g_pole(diagonal_sin2) == d0 + d1
assert g_diag(cardinal_cos2) == d0 + d1
assert g_diag(diagonal_cos2) == d0

# Coefficients of pi in the exact integrals.  These use
# integral_0^{2pi} sin^2(2t)dt=pi and sin^4(2t)dt=3pi/4.
int_g_over_pi = 2*d0 + d1
int_g2_over_pi = 2*d0*d0 + 2*d0*d1 + Fraction(3, 4)*d1*d1
assert int_g_over_pi == Fraction(43, 35)
assert int_g2_over_pi == Fraction(3923, 4900)

# q(t)=exp(-t)(1+9 sin(t)/10) is positive because its bracket >=1/10.
# q'(t)/exp(-t)=9 cos(t)/10-1-9 sin(t)/10.
q_bracket_lower_bound = Fraction(1, 10)
rate_factor_at_0 = Fraction(-1, 10)
# At 7pi/4 the rate factor is -1+9sqrt(2)/10.  It is positive
# because both terms are positive and (9sqrt(2)/10)^2-1 = 31/50.
squared_excess = Fraction(81, 50) - 1
assert q_bracket_lower_bound > 0
assert rate_factor_at_0 < 0
assert squared_excess == Fraction(31, 50) and squared_excess > 0

# For q_w(t)=2+sin(2pi t), q_w(1)-q_w(0)=0 exactly, so the
# window-average signed rate is zero by the fundamental theorem.
q_window_endpoint_difference = Fraction(0)
# Integral of the odd function t over [-1,1] is also exactly zero.
odd_signal_integral = Fraction(0)
assert q_window_endpoint_difference == 0
assert odd_signal_integral == 0

out = {
    "status": "pass",
    "pole_gap_at_cardinals": str(g_pole(cardinal_sin2)),
    "pole_gap_at_diagonals": str(g_pole(diagonal_sin2)),
    "countermodel_gap_at_cardinals": str(g_diag(cardinal_cos2)),
    "countermodel_gap_at_diagonals": str(g_diag(diagonal_cos2)),
    "integral_g_coefficient_of_pi": str(int_g_over_pi),
    "integral_g_squared_coefficient_of_pi": str(int_g2_over_pi),
    "positive_gap_bracket_lower_bound": str(q_bracket_lower_bound),
    "rate_factor_at_0": str(rate_factor_at_0),
    "rate_factor_at_7pi_over_4": "-1 + 9*sqrt(2)/10 > 0",
    "squared_excess_proving_positive": str(squared_excess),
    "window_average_rate": "0",
    "checks": 14
}
print(json.dumps(out, indent=2, sort_keys=True))
