#!/usr/bin/env python3
"""Dependency-free checks for the unified L2/axes/scalar realization.

All inputs are editor-proposed synthetic parameters.  Passing checks establish
internal consistency of this declared realization, not empirical validity.
"""
from __future__ import annotations

import json
import math
from pathlib import Path
from fractions import Fraction

OUT = Path(__file__).with_name("CHECK_OUTPUT.json")
checks: list[dict[str, object]] = []


def check(name: str, condition: bool, detail: object | None = None) -> None:
    if not condition:
        raise AssertionError(f"{name}: {detail!r}")
    row: dict[str, object] = {"name": name, "passed": True}
    if detail is not None:
        row["detail"] = detail
    checks.append(row)


def sigmoid(x: float) -> float:
    return 1.0 / (1.0 + math.exp(-x))


def allocation(ret: float) -> float:
    # Theorem 10 sensitivities 1 and 4; alternative return 2/5.
    return 0.5 * (sigmoid(ret - 0.4) + sigmoid(4.0 * (ret - 0.4)))


# Declared anisotropic shell geometry.
R, H, eta = 2.0, 3.0, 0.6
I1 = math.pi * (2.0 + eta)
I2 = math.pi * (2.0 + 2.0 * eta + 0.75 * eta * eta)
A = R * H * I1 / 2.0 + math.pi * R * R
B = H * I2 / 2.0 + R * I1
C3 = I2


def f(theta: float) -> float:
    return 1.0 + eta * math.sin(2.0 * theta) ** 2


def G(d: float) -> float:
    return A * d + B * d * d + C3 * d * d * d


def Gprime(d: float) -> float:
    return A + 2.0 * B * d + 3.0 * C3 * d * d


def inverse_G(q: float) -> float:
    assert q > 0.0
    lo, hi = 0.0, 1.0
    while G(hi) < q:
        hi *= 2.0
    for _ in range(100):
        mid = 0.5 * (lo + hi)
        if G(mid) < q:
            lo = mid
        else:
            hi = mid
    return 0.5 * (lo + hi)


# Independent midpoint integration of f and f^2.
NTH = 200_000
step = 2.0 * math.pi / NTH
num_I1 = step * sum(f((i + 0.5) * step) for i in range(NTH))
num_I2 = step * sum(f((i + 0.5) * step) ** 2 for i in range(NTH))
check("angular_integral_I1", abs(num_I1 - I1) < 2e-11, num_I1 - I1)
check("angular_integral_I2", abs(num_I2 - I2) < 2e-11, num_I2 - I2)

# Independent split-domain z integration using the independently sampled angular
# moments above. Splitting at 0 and H avoids quadrature cells crossing corners.
def numeric_residual_volume(d: float, nz: int = 120_000) -> float:
    below = 0.5 * d * (2.0 * math.pi * R * R + 2.0 * R * d * num_I1 + d * d * num_I2)
    dz = H / nz
    middle = 0.0
    for i in range(nz):
        z = (i + 0.5) * dz
        rz = R * (1.0 - z / H)
        middle += (rz * d * num_I1 + 0.5 * d * d * num_I2) * dz
    above = 0.5 * d ** 3 * num_I2
    return below + middle + above

for dtest in (0.01, 0.2, 0.75):
    nv = numeric_residual_volume(dtest)
    check(f"cubic_volume_d={dtest}", abs(nv - G(dtest)) < 2e-8, {"numeric": nv, "formula": G(dtest)})
    check(f"positive_derivative_d={dtest}", Gprime(dtest) > 0.0, Gprime(dtest))
check("nesting_volume_strict", G(0.75) > G(0.2) > G(0.01) > 0.0)

# Typed review state: the package law alone discards relevant associations.
gains = (2.0, 1.0, 0.5, 0.25)
targets = ("p", "n", "p", "n")
r_fixed = (True, False, True, False)
thresholds = tuple(2.0 / gain for gain in gains)

def make_review(exposure):
    exposure = Fraction(exposure)
    types_, law = [], {}
    for j, (gain, target, fixed) in enumerate(zip(gains, targets, r_fixed)):
        cost = Fraction(2) / Fraction(gain)
        package = {"r"} if fixed else set()
        if cost <= exposure:
            package.add(target)
        package = sorted(package)
        types_.append({"id": j, "weight": "1/4", "gain": str(Fraction(gain)),
                       "cost": str(cost), "target": target, "r_fixed": fixed, "package": package})
        key = "{" + ",".join(package) + "}"
        law[key] = law.get(key, Fraction(0)) + Fraction(1, 4)
    return {"exposure": str(exposure), "types": types_,
            "package_marginal": {k: str(v) for k, v in law.items()}}

def typed_frontier(review):
    exposure = Fraction(review["exposure"])
    types_ = review["types"]
    if sum(Fraction(t["weight"]) for t in types_) != 1:
        raise ValueError("Review weights must sum to one")
    remaining = []
    for t in types_:
        cost = Fraction(t["cost"])
        if cost != Fraction(2) / Fraction(t["gain"]):
            raise ValueError("Threshold cost does not match this channel")
        adopted = t["target"] in t["package"]
        if adopted != (cost <= exposure):
            raise ValueError("Outside this deterministic threshold domain")
        if not adopted:
            remaining.append(cost - exposure)
    if not remaining:
        raise ValueError("No remaining target: a continuation law would be required")
    return min(remaining)

reviews = [make_review(e) for e in (2, 3, 4)]
for review in reviews:
    review["frontier_increment"] = str(typed_frontier(review))
base_frontier = typed_frontier(reviews[0])

# Existing Theorem 10 formulas now consume the computed typed frontier.
delta, tau = 0.3, 3.0
kappa0 = float(typed_frontier(reviews[0]) / base_frontier)
kappa1 = float(typed_frontier(reviews[2]) / base_frontier)
q0 = 1.0
a0 = allocation(q0 / kappa0)
rate0 = delta - a0 / kappa0
q1 = q0 * math.exp(tau * rate0)
a1 = allocation(q1 / kappa1)
rate1 = delta - a1 / kappa1
q2 = q1 * math.exp(tau * rate1)
check("first_epoch_contracts", rate0 < 0.0 and 0.0 < q1 < q0)
check("allocation_falls_at_review", a1 < a0)
check("second_epoch_expands", rate1 > 0.05 and q2 > q1 > 0.0)

# Lift endpoints and many scalar samples through the exact inverse volume law.
endpoints = []
for label, q in (("q0", q0), ("q1", q1), ("q2", q2)):
    d = inverse_G(q)
    rel = abs(G(d) - q) / q
    check(f"inverse_volume_{label}", rel < 2e-15, {"q": q, "d": d, "relative_error": rel})
    endpoints.append({"label": label, "q": q, "d": d, "G_of_d": G(d)})
check("lift_preserves_first_sign", inverse_G(q1) < inverse_G(q0))
check("lift_preserves_second_sign", inverse_G(q2) > inverse_G(q1))

samples = []
for i in range(121):
    t = 6.0 * i / 120.0
    if t <= 3.0:
        q = q0 * math.exp(rate0 * t)
        qdot = rate0 * q
        kappa, alloc = kappa0, a0
    else:
        q = q1 * math.exp(rate1 * (t - 3.0))
        qdot = rate1 * q
        kappa, alloc = kappa1, a1
    d = inverse_G(q)
    ddot = qdot / Gprime(d)
    check(f"sample_volume_{i}", abs(G(d) - q) < 3e-15)
    check(f"sample_positive_{i}", q > 0.0 and d > 0.0 and Gprime(d) > 0.0)
    check(f"sample_derivative_sign_{i}", (qdot == 0.0 and ddot == 0.0) or qdot * ddot > 0.0)
    samples.append({"t": t, "q": q, "d": d, "qdot": qdot, "ddot": ddot, "kappa": kappa, "allocation": alloc})

# Exact phase work identity: input a*tau = kappa log(q_start/q_end)+kappa*delta*tau.
work_rows = []
for phase, start, end, alloc, kappa in (
    (0, q0, q1, a0, kappa0),
    (1, q1, q2, a1, kappa1),
):
    productive = alloc * tau
    displacement = kappa * math.log(start / end)
    opening_offset = kappa * delta * tau
    error = productive - displacement - opening_offset
    check(f"positive_productive_work_{phase}", productive > 0.0)
    check(f"work_identity_{phase}", abs(error) < 8e-16, error)
    work_rows.append({"phase": phase, "productive_input": productive, "displacement_term": displacement,
                      "opening_offset": opening_offset, "identity_error": error})

# Four Bayesian gain types and their full joint three-token adoption laws.
tokens = ("p", "n", "r")
compatibility = {(), ("p",), ("n",), ("r",), ("p", "r"), ("n", "r")}
check("theorem10_thresholds", thresholds == (1.0, 2.0, 4.0, 8.0), thresholds)


def adoption_package(j: int, exposure: float) -> tuple[str, ...]:
    vals = []
    if exposure >= thresholds[j]:
        vals.append(targets[j])
    if r_fixed[j]:
        vals.append("r")
    return tuple(sorted(vals, key=tokens.index))


def joint_law(exposure: float) -> dict[str, float]:
    law: dict[str, float] = {}
    for j in range(4):
        package = adoption_package(j, exposure)
        check(f"admissible_e={exposure}_type={j}", package in compatibility, package)
        key = "{" + ",".join(package) + "}"
        law[key] = law.get(key, 0.0) + 0.25
    return law

laws = {"e=2": joint_law(2.0), "e=4": joint_law(4.0)}
check("non_point_mass_e2", len(laws["e=2"]) >= 2, laws["e=2"])
check("non_point_mass_e4", len(laws["e=4"]) >= 2, laws["e=4"])
# Co-adoption is retained: P(p and r) is computed from packages, not marginals alone.
def package_set(key: str) -> set[str]:
    inside = key[1:-1]
    return set() if not inside else set(inside.split(","))

coadoption = {}
for ename, law in laws.items():
    coadoption[ename] = {
        "P(p&r)": sum(w for key, w in law.items() if {"p", "r"} <= package_set(key)),
        "P(n&r)": sum(w for key, w in law.items() if {"n", "r"} <= package_set(key)),
        "P(p&n)": sum(w for key, w in law.items() if {"p", "n"} <= package_set(key)),
    }
check("incompatibility_visible_in_joint_law", all(v["P(p&n)"] == 0.0 for v in coadoption.values()))

# Reviewed next-frontier increments drive the kappa switch; exposure is external.
frontier_at_2 = min(c - 2.0 for c in thresholds if c > 2.0)
frontier_at_4 = min(c - 4.0 for c in thresholds if c > 4.0)
check("frontier_multiplier_coupling", frontier_at_4 / frontier_at_2 == kappa1 / kappa0 == 2.0,
      {"frontier_e2": frontier_at_2, "frontier_e4": frontier_at_4})
check("same_marginal_at_exposures_2_and_3", reviews[0]["package_marginal"] == reviews[1]["package_marginal"])
check("same_marginal_different_frontier", typed_frontier(reviews[0]) == 2 and typed_frontier(reviews[1]) == 1)
check("typed_frontier_drives_kappa", (kappa0, kappa1) == (1.0, 2.0))

# Horizontal pole minima and moving contact markers on the fixed-orientation anisotropic surface.
poles = (0.0, math.pi / 2.0, math.pi, 3.0 * math.pi / 2.0)
diagonals = tuple(math.pi / 4.0 + k * math.pi / 2.0 for k in range(4))
check("four_pole_profile_minima", all(abs(f(x) - 1.0) < 1e-15 for x in poles))
check("diagonals_strictly_farther", all(abs(f(x) - (1.0 + eta)) < 1e-15 for x in diagonals))
marker_rows = []
rigid_orbit_witnessed_false = False
for t in (0.0, 0.37, 1.1, 2.4, 3.8, 5.5):
    q = q0 * math.exp(rate0 * t) if t <= 3.0 else q1 * math.exp(rate1 * (t - 3.0))
    d = inverse_G(q)
    rz = R / 2.0  # z=H/2
    wp = 0.5 * (1.0 + 0.5 * math.cos(t))
    wn = 0.5 * (1.0 - 0.5 * math.cos(t))
    check(f"both_channels_active_t={t}", wp > 0.0 and wn > 0.0 and abs(wp + wn - 1.0) < 1e-15)
    row = {"t": t, "d": d, "channels": {"p": wp, "n": wn, "r": 0.0}, "markers": {}}
    for token, phase in (("p", 0.0), ("n", math.pi), ("r", math.pi / 2.0)):
        theta = t + phase
        radius = rz + d * f(theta)
        x, y = radius * math.cos(theta), radius * math.sin(theta)
        check(f"marker_on_surface_{token}_{t}", abs(math.hypot(x, y) - (rz + d * f(theta))) < 2e-15)
        row["markers"][token] = {"theta": theta, "x": x, "y": y, "z": H / 2.0}
    # At fixed d, a rigid rotation of the theta=0 point retains radius rz+d;
    # the actual profile point at t has radius rz+d*f(t).
    if abs(f(t) - f(0.0)) > 1e-8:
        rigid_orbit_witnessed_false = True
    marker_rows.append(row)
check("angular_motion_not_rigid_SO2_surface_orbit", rigid_orbit_witnessed_false)
check("r_channel_inactive", all(row["channels"]["r"] == 0.0 for row in marker_rows))

result = {
    "status": "passed",
    "interpretation": "editor-proposed synthetic realization; no empirical observations or author ratification",
    "parameters": {"R": R, "H": H, "eta": eta, "I1": I1, "I2": I2, "delta": delta,
                   "sensitivities": [1, 4], "gains": list(gains), "kappa": [kappa0, kappa1]},
    "volume_polynomial": {"linear": A, "quadratic": B, "cubic": C3},
    "scalar": {"q0": q0, "q1": q1, "q2": q2, "a0": a0, "a1": a1,
               "rate0": rate0, "rate1": rate1},
    "lifted_endpoints": endpoints,
    "work": work_rows,
    "adoption_joint_laws": laws,
    "typed_controller": {"reviews": reviews, "input_signature": "typed joint review law plus exposure; package law is only a marginal"},
    "coadoption": coadoption,
    "external_exposures": [2, 4],
    "exposure_budget_treatment": "external input; not charged to productive input a*dt",
    "marker_samples": marker_rows,
    "sample_count": len(samples),
    "check_count": len(checks),
    "checks": checks,
}
OUT.write_text(json.dumps(result, indent=2, sort_keys=True) + "\n")
print(json.dumps({k: result[k] for k in ("status", "check_count", "scalar", "lifted_endpoints", "work")}, indent=2))
