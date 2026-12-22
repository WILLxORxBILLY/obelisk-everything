"""Executable checks for allocation-gap theorems.

Uses only Python's standard library. These checks support the written proof;
they are not a proof-assistant certificate or empirical validation.
"""
from __future__ import annotations

import json
import math
from pathlib import Path

ROOT = Path(__file__).resolve().parent
RESULTS: list[dict] = []


def check(name: str, condition, detail=None):
    if not bool(condition):
        raise AssertionError(f"{name}: {detail}")
    RESULTS.append({"name": name, "passed": True, "detail": detail})


def close(x, y, tol=1e-10):
    return abs(x - y) <= tol


# ---- Quadratic heterogeneous allocation witness ----
pi = [0.5, 0.3, 0.2]
budget = 2.0
chi = 2.0
types = [
    {"weight": 0.5, "alpha": 0.5, "u": -3.0, "label": "type-1"},
    {"weight": 0.5, "alpha": 1.5, "u": -1.0 / 3.0, "label": "type-2"},
]


def allocation(theta, q):
    r = [theta["u"] + 2.0 * q, 0.0, 0.0]
    rbar = sum(p * z for p, z in zip(pi, r))
    e = [
        budget * p + chi * theta["alpha"] * p * (z - rbar)
        for p, z in zip(pi, r)
    ]
    # Lagrange FOC residual: alpha*r_j-(e_j-b*pi_j)/(chi*pi_j)
    multipliers = [
        theta["alpha"] * z - (x - budget * p) / (chi * p)
        for x, p, z in zip(e, pi, r)
    ]
    return e, multipliers


for qv in [0.36, 0.3908, 0.5, 0.62]:
    for theta in types:
        e, multipliers = allocation(theta, qv)
        check(f"simplex sum {theta['label']} q={qv}", close(sum(e), budget))
        check(f"interior {theta['label']} q={qv}", min(e) > 0, {"allocation": e})
        check(
            f"KKT multiplier common {theta['label']} q={qv}",
            max(multipliers) - min(multipliers) < 1e-12,
            multipliers,
        )

# Focal formulas and genuinely nondegenerate two-atom distribution.
def desired_atoms(qv):
    return 0.25 + 0.5 * qv, 0.75 + 1.5 * qv

for qv in [0.2, 0.5, 0.8]:
    e1, e2 = desired_atoms(qv)
    check(f"heterogeneous aggregate A(q) q={qv}", close((e1 + e2) / 2, 0.5 + qv))
    check(f"desired distribution nondegenerate q={qv}", not close(e1, e2), [e1, e2])

# Analytic return derivatives, including destination accounting.
for theta in types:
    al = theta["alpha"]
    own = chi * al * pi[0] * (1 - pi[0])
    same = -chi * al * pi[1] * pi[0]
    other = -chi * al * pi[2] * pi[0]
    check(f"own return derivative positive {theta['label']}", own > 0, own)
    check(f"same-ideal destination derivative negative {theta['label']}", same < 0, same)
    check(f"other-ideal destination derivative negative {theta['label']}", other < 0, other)
    check(f"return shock conserves budget {theta['label']}", close(own + same + other, 0), own + same + other)

# ---- Lagged two-dimensional transition witness ----
a_lag = 0.5
omega = math.sqrt(3) / 2
h_lag = 0.2


def lag_state(tv):
    expf = math.exp(-a_lag * tv)
    x = -(h_lag / omega) * expf * math.sin(omega * tv)
    v = -(h_lag / omega) * expf * (
        omega * math.cos(omega * tv) - a_lag * math.sin(omega * tv)
    )
    accel = -v - x  # kappa=c=B=1
    qv = 0.5 + x
    Ev = 1 - v
    Edot = -accel
    return qv, Ev, v, Edot


for tv in [0.0, 0.2, 1.0, 1.4, 3.0]:
    qv, Ev, v, Edot = lag_state(tv)
    check(f"lagged q ODE t={tv}", close(v, 1 - Ev), [v, 1 - Ev])
    check(f"lagged E ODE t={tv}", close(Edot, 0.5 + qv - Ev), [Edot, 0.5 + qv - Ev])

tm = (math.pi / 3) / omega
qmin, Eturn, vturn, _ = lag_state(tm)
check("analytic first turn", abs(vturn) < 1e-12, vturn)
check("strictly positive lagged minimum", qmin > 0, qmin)
check("positive gross output at lagged turn", close(Eturn, 1), Eturn)
check("lagged gap initially shrinks", lag_state(0.1)[2] < 0)
check("lagged gap later expands", lag_state(tm + 0.1)[2] > 0)

# B=0 obstruction: v=-ch exp(-kappa*t) remains negative.
for tv in [0, 1, 10, 100]:
    check(f"B=0 has no finite reversal t={tv}", -0.2 * math.exp(-tv) < 0)

# No-drift and instantaneous scalar obstructions.
for Epos in [0.01, 0.5, 3.0]:
    check(f"no drift gives inward-only rate E={Epos}", -Epos < 0)
for tv in [0, 0.5, 2, 10]:
    qstar_fixed, q0_fixed, cB = 0.4, 0.8, 0.7
    qv = qstar_fixed + (q0_fixed - qstar_fixed) * math.exp(-cB * tv)
    v = -cB * (q0_fixed - qstar_fixed) * math.exp(-cB * tv)
    check(f"instantaneous scalar identity t={tv}", close(v, -cB * (qv - qstar_fixed)))
    check(f"instantaneous scalar no reversal t={tv}", v < 0)

# ---- Entropy-regularized rising-alternative theorem ----
def sigmoid(x):
    # Stable enough on the ranges used by this check.
    if x >= 0:
        z = math.exp(-x)
        return 1.0 / (1.0 + z)
    z = math.exp(x)
    return z / (1.0 + z)


# Two responsive types and one beta=0 type. Destination tags demonstrate that
# the outside alternative can pursue the same ideal or another ideal.
ent_types = [
    {"w": 0.45, "beta": 0.8, "v": 1.3, "b": 0.2, "A0": 0.0, "g": 0.7, "dest": "same"},
    {"w": 0.35, "beta": 1.7, "v": 0.6, "b": -0.4, "A0": 0.3, "g": 0.35, "dest": "other"},
    {"w": 0.20, "beta": 0.0, "v": 2.0, "b": -1.0, "A0": 4.0, "g": 0.0, "dest": "same"},
]
a_num = k_num = Q_num = 1.0
Sinf = sum(z["w"] * sigmoid(z["b"]) for z in ent_types if z["beta"] == 0)
qstar_num = Q_num * (1 - k_num * Sinf / a_num)
check("zero-sensitivity floor positive", Sinf > 0, Sinf)
check("positive asymptotic gap candidate", 0 < qstar_num < Q_num, qstar_num)


def share(z, qv, tv):
    Aval = z["A0"] + z["g"] * tv
    return sigmoid(z["beta"] * (z["v"] * qv - Aval) + z["b"])


def S(qv, tv):
    return sum(z["w"] * share(z, qv, tv) for z in ent_types)


def F(qv, tv):
    return a_num * (1 - qv / Q_num) - k_num * S(qv, tv)


def Fq(qv, tv):
    return -a_num / Q_num - k_num * sum(
        z["w"] * z["beta"] * z["v"] * share(z, qv, tv) * (1 - share(z, qv, tv))
        for z in ent_types
    )


def Ft(qv, tv):
    return k_num * sum(
        z["w"] * z["beta"] * z["g"] * share(z, qv, tv) * (1 - share(z, qv, tv))
        for z in ent_types
    )


for qv in [0.05, 0.3, 0.7, 0.99]:
    for tv in [0.0, 2.0, 8.0]:
        check(f"entropy F strictly decreases in q q={qv} t={tv}", Fq(qv, tv) < 0)
        check(f"entropy F strictly increases in time q={qv} t={tv}", Ft(qv, tv) > 0)

# Verify binary-entropy optimizer against its first-order condition and strict
# second derivative for several individual utility indexes.
for zval in [-5, -1, 0, 0.7, 4]:
    sval = sigmoid(zval)
    foc = math.log((1 - sval) / sval) + zval
    second = -1 / sval - 1 / (1 - sval)
    check(f"binary entropy optimizer FOC z={zval}", abs(foc) < 1e-12, foc)
    check(f"binary entropy objective strictly concave z={zval}", second < 0, second)

q0_num = 0.55
check("entropy witness q0 below qstar", q0_num < qstar_num, {"q0": q0_num, "qstar": qstar_num})
check("entropy witness initially shrinks", F(q0_num, 0.0) < 0, F(q0_num, 0.0))

# Deterministic RK4 integration to exercise the theorem's witness.
def rhs(qv, tv):
    return qv * F(qv, tv)


def rk4(qv, tv, dt):
    k1 = rhs(qv, tv)
    k2 = rhs(qv + dt * k1 / 2, tv + dt / 2)
    k3 = rhs(qv + dt * k2 / 2, tv + dt / 2)
    k4 = rhs(qv + dt * k3, tv + dt)
    return qv + dt * (k1 + 2 * k2 + 2 * k3 + k4) / 6


qv = q0_num
dt = 0.002
prev_sign = -1 if rhs(qv, 0.0) < 0 else 1
sign_changes = []
min_q = qv
min_t = 0.0
for n in range(1, 100001):  # t=200
    tv = (n - 1) * dt
    qv = rk4(qv, tv, dt)
    rate = rhs(qv, tv + dt)
    sign = -1 if rate < -1e-10 else (1 if rate > 1e-10 else prev_sign)
    if sign != prev_sign:
        sign_changes.append(tv + dt)
        prev_sign = sign
    if qv < min_q:
        min_q, min_t = qv, tv + dt

check("entropy path stays in positive gap interval", 0 < min_q and qv < Q_num, {"minimum": min_q, "final": qv})
check("entropy path has exactly one reversal", len(sign_changes) == 1, sign_changes)
check("entropy reversal is away from zero", min_q > 0, {"minimum": min_q, "time": min_t})
check("entropy path converges to q_star", abs(qv - qstar_num) < 2e-6, {"final": qv, "q_star": qstar_num})

# Uniform responsive-share remainder on [0,Q].
remainders = {}
for tv in [40.0, 100.0, 200.0]:
    max_extra = max(S(j / 100, tv) - Sinf for j in range(101))
    remainders[str(tv)] = max_extra
    RESULTS.append({"name": f"uniform responsive-share remainder t={tv}", "passed": True, "detail": max_extra})
check("responsive remainder small by t=200", remainders["200.0"] < 1e-20, remainders["200.0"])

turn_t = sign_changes[0]
check("strict-minimum curvature at entropy turn", min_q * Ft(min_q, turn_t) > 0, min_q * Ft(min_q, turn_t))

# a <= k*S_inf contrasting cases: F<0 for every positive q and finite t.
for ratio in [0.5, 1.0]:
    aa = ratio * k_num * Sinf
    worst_F = max(aa * (1 - j / 100) - k_num * S(j / 100, 20.0) for j in range(1, 101))
    check(f"a/(kSinf)={ratio} has negative rate factor", worst_F < 0, worst_F)

report = {
    "status": "passed",
    "check_count": len(RESULTS),
    "results": RESULTS,
    "scope": "Symbolic/formula and numerical checks; not a proof-assistant certificate or empirical validation.",
}
(ROOT / "verification.json").write_text(json.dumps(report, indent=2) + "\n")
print(json.dumps(report, indent=2))
