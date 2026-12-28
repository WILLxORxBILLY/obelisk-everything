#!/usr/bin/env python3
"""Exact rational checks for the L2 distributional report."""

from fractions import Fraction as F
import json
from pathlib import Path


def mean(dist):
    return sum((p * x for x, p in dist.items()), F(0))


def variance(dist):
    m = mean(dist)
    return sum((p * (x - m) ** 2 for x, p in dist.items()), F(0))


def frac(x):
    return str(x.numerator) if x.denominator == 1 else f"{x.numerator}/{x.denominator}"


checks = {}

# W1: all packages are permitted and all three unary marginals are 1/2.
C = {
    frozenset(), frozenset({"p"}), frozenset({"n"}), frozenset({"r"}),
    frozenset({"p", "r"}), frozenset({"n", "r"}),
}
W1 = [frozenset({"p", "r"}), frozenset({"p"}),
      frozenset({"n", "r"}), frozenset({"n"})]
assert all(z in C for z in W1)
w1_marginals = {b: F(sum(b in z for z in W1), len(W1)) for b in ("p", "n", "r")}
assert set(w1_marginals.values()) == {F(1, 2)}
assert all(not ({"p", "n"} <= z) for z in W1)
checks["W1_joint_existence"] = {
    "all_packages_compatible": True,
    "marginals": {k: frac(v) for k, v in w1_marginals.items()},
    "p_n_joint_frequency": "0",
}

# C1: same mean, different distribution, variance, and equality-kernel response.
P = {F(1, 2): F(1)}
Pprime = {F(0): F(1, 2), F(1): F(1, 2)}
assert mean(P) == mean(Pprime) == F(1, 2)
assert variance(P) == 0 and variance(Pprime) == F(1, 4)
collision_P = sum((p * p for p in P.values()), F(0))
collision_Pprime = sum((p * p for p in Pprime.values()), F(0))
assert collision_P == 1 and collision_Pprime == F(1, 2)
checks["C1_same_mean_different_distribution"] = {
    "mean_both": "1/2", "variance_P": "0", "variance_Pprime": "1/4",
    "equality_kernel_P": "1", "equality_kernel_Pprime": "1/2",
}

# C2: same unary binary marginals but different joint laws and covariance.
# Tuple order is (a,b).
Pplus = {(0, 0): F(1, 2), (1, 1): F(1, 2)}
Pminus = {(1, 0): F(1, 2), (0, 1): F(1, 2)}

def joint_stats(dist):
    ea = sum((p * a for (a, b), p in dist.items()), F(0))
    eb = sum((p * b for (a, b), p in dist.items()), F(0))
    eab = sum((p * a * b for (a, b), p in dist.items()), F(0))
    return ea, eb, eab, eab - ea * eb

sp, sm = joint_stats(Pplus), joint_stats(Pminus)
assert sp[:2] == sm[:2] == (F(1, 2), F(1, 2))
assert sp[2:] == (F(1, 2), F(1, 4))
assert sm[2:] == (F(0), F(-1, 4))
checks["C2_same_marginals_different_joint"] = {
    "marginals_both": ["1/2", "1/2"],
    "joint_11": ["1/2", "0"], "covariance": ["1/4", "-1/4"],
}

# C3: same graph and one-point law; different edge homophily.
edges = [(0, 1), (1, 2), (2, 3), (3, 0)]
adjacent = (1, 1, 0, 0)
alternating = (1, 0, 1, 0)

def adoption_rate(x):
    return F(sum(x), len(x))

def homophily(x):
    return F(sum(x[i] == x[j] for i, j in edges), len(edges))

assert adoption_rate(adjacent) == adoption_rate(alternating) == F(1, 2)
assert homophily(adjacent) == F(1, 2)
assert homophily(alternating) == 0
checks["C3_same_marginal_different_network_clustering"] = {
    "adoption_rate_both": "1/2", "homophily_adjacent": "1/2",
    "homophily_alternating": "0",
}

# DS2 instances: affine h is mean-sufficient; nonlinear h is not.
scores = [F(0), F(1, 2), F(1)]
a, b = F(3, 2), F(-2)
h_affine = [a + b * x for x in scores]
assert all(h == a + b * x for x, h in zip(scores, h_affine))
h_nonaffine = [F(0), F(0), F(1)]
# Endpoint affine line through (0,0),(1,1) predicts h(1/2)=1/2, not 0.
assert h_nonaffine[1] != F(1, 2)
L_P = h_nonaffine[1]
L_Pprime = F(1, 2) * h_nonaffine[0] + F(1, 2) * h_nonaffine[2]
assert L_P == 0 and L_Pprime == F(1, 2)
checks["DS2_affine_criterion_instances"] = {
    "affine_coefficients": {"a": "3/2", "b": "-2"},
    "nonaffine_same_mean_responses": ["0", "1/2"],
}

# Binary exception: each p fixes masses (0 -> 1-p, 1 -> p); exact sample values.
for p in (F(0), F(1, 7), F(1, 2), F(6, 7), F(1)):
    law = {0: 1 - p, 1: p}
    assert sum(law.values(), F(0)) == 1
    assert sum(F(x) * mass for x, mass in law.items()) == p
checks["binary_marginal_determined_by_mean"] = {
    "identity": "P(X=1)=E[X]=p; P(X=0)=1-p",
    "exact_sample_parameters_checked": ["0", "1/7", "1/2", "6/7", "1"],
}

# DN1 signs at the same positive rational state and same adoption functional.
q = F(3, 5)
R = F(2, 3)
c = 1 + R
plus = c * q
minus = -c * q
assert q > 0 and plus == 1 and minus == -1
checks["DN1_opposite_directions_same_state"] = {
    "q": "3/5", "R": "2/3", "c": "5/3",
    "qdot_plus": "1", "qdot_minus": "-1",
}

output = {
    "status": "pass",
    "arithmetic": "exact rational arithmetic via fractions.Fraction",
    "check_count": len(checks),
    "checks": checks,
}
out = Path(__file__).with_name("CHECK_RESULTS.json")
out.write_text(json.dumps(output, indent=2, sort_keys=True) + "\n")
print(json.dumps(output, indent=2, sort_keys=True))
