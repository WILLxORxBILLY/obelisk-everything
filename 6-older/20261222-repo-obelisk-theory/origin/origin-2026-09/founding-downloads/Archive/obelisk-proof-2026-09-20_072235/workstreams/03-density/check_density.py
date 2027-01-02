"""Supplementary symbolic/numerical checks for REPORT.md; not proofs."""
from __future__ import annotations

import json
import math
from pathlib import Path

import sympy as sp

ROOT = Path(__file__).resolve().parent
RESULTS: list[dict] = []


def check(name: str, condition, detail=None) -> None:
    if not bool(condition):
        raise AssertionError(name)
    RESULTS.append({"name": name, "passed": True, "detail": detail})


# Positive symbols and exact 3D spherical geometry.
a, q, q0, kappa, alpha, lam, t, P0 = sp.symbols(
    "a q q0 kappa alpha lam t P0", positive=True
)
V = sp.Rational(4, 3) * sp.pi * ((a + q) ** 3 - a**3)
J = sp.diff(V, q)
check("sphere Jacobian", sp.simplify(J - 4 * sp.pi * (a + q) ** 2) == 0)

rho_nonint = kappa / (4 * sp.pi * (a + q) ** 2 * q)
M_nonint = sp.simplify(rho_nonint * J)
check("sphere nonintegrable marginal", M_nonint == kappa / q)
q_exp = q0 * sp.exp(-P0 * t / kappa)
check(
    "constant-power logarithmic-work trajectory",
    sp.simplify(M_nonint.subs(q, q_exp) * (-sp.diff(q_exp, t)) - P0) == 0,
)
check("positive finite-time spherical separation", q_exp.is_positive)
check(
    "infinite logarithmic work",
    sp.integrate(kappa / q, (q, sp.Symbol("eps", positive=True), q0)).limit(
        sp.Symbol("eps", positive=True), 0, dir="+"
    )
    == sp.oo,
)

# Integrable divergent family, checked symbolically at alpha=1/2.
a_half = sp.Rational(1, 2)
rho_half = kappa * q ** (-a_half) / (4 * sp.pi * (a + q) ** 2)
M_half = sp.simplify(rho_half * J)
W_half = sp.integrate(M_half, (q, 0, q0))
check("integrable divergent marginal alpha=1/2", M_half == kappa / sp.sqrt(q))
check("finite work alpha=1/2", sp.simplify(W_half - 2 * kappa * sp.sqrt(q0)) == 0)
q_half = q0 * sp.exp(-2 * lam * t)
C_half = 2 * kappa * sp.sqrt(q_half)
P_half = lam * W_half * sp.exp(-lam * t)
check("finite-work nonattaining work balance", sp.simplify(-sp.diff(C_half, t) - P_half) == 0)
check("finite-work positive finite-time gap", q_half.is_positive)
check("finite-work asymptotic gap", sp.limit(q_half, t, sp.oo) == 0)
check("finite-work schedule never exhausts", sp.simplify(W_half - sp.integrate(P_half, (t, 0, t))).is_positive)

# Ellipsoid homothety.
a1, b1, c1 = sp.symbols("a1 b1 c1", positive=True)
V0 = sp.Rational(4, 3) * sp.pi * a1 * b1 * c1
Vell = V0 * ((1 + q) ** 3 - 1)
Jell = sp.diff(Vell, q)
check("ellipsoid homothetic Jacobian", sp.simplify(Jell - 3 * V0 * (1 + q) ** 2) == 0)
D0 = sp.symbols("D0", positive=True)
qell = (1 + D0 * sp.exp(-lam * t)) ** sp.Rational(1, 3) - 1
Cell = V0 * ((1 + qell) ** 3 - 1)
# qell+1 is positive and its cube exceeds 1, so real-cube monotonicity gives qell>0.
check(
    "ellipsoid positive finite-time gap",
    (qell + 1).is_positive and sp.simplify((qell + 1) ** 3 - 1).is_positive,
)
check("ellipsoid exponential remaining work", sp.simplify(Cell - V0 * D0 * sp.exp(-lam * t)) == 0)
check("ellipsoid asymptotic gap", sp.limit(qell, t, sp.oo) == 0)

# Coordinate invariance q=u^2.
u = sp.symbols("u", positive=True)
rho0 = sp.symbols("rho0", positive=True)
Vtoy = q
Jq = sp.diff(Vtoy, q)
Ju = sp.diff(Vtoy.subs(q, u**2), u)
Mq = rho0 * Jq
Mu = rho0 * Ju
check("coordinate Jacobian chain rule", sp.simplify(Ju - Jq.subs(q, u**2) * 2 * u) == 0)
check("coordinate work differential invariance", sp.simplify(Mu - Mq.subs(q, u**2) * 2 * u) == 0)

# Weighted progress identities.
w = sp.Function("w")(q)
rho_fun = sp.Function("rho")(q)
J_fun = sp.Function("J")(q)
dYdq = -w * J_fun
dEdq = -rho_fun * J_fun
check("weighted progress efficiency", sp.simplify(dYdq / dEdq - w / rho_fun) == 0)
check("raw-volume efficiency", sp.simplify((-J_fun) / dEdq - 1 / rho_fun) == 0)
check("depth efficiency", sp.simplify((-1) / dEdq - 1 / (rho_fun * J_fun)) == 0)

# State-dependent power-law arrival examples: integral M/p near zero.
eps = sp.symbols("eps", positive=True)
def finite_integral(exponent: sp.Rational) -> bool:
    value = sp.integrate(q ** (-exponent), (q, eps, 1))
    return sp.limit(value, eps, 0, dir="+") != sp.oo

phase_cases = [
    (sp.Rational(1, 2), sp.Rational(0), True),    # alpha+beta=1/2
    (sp.Rational(1, 2), sp.Rational(1, 2), False), # logarithmic
    (sp.Rational(3, 2), sp.Rational(-1), True),  # singular power overcomes work
    (sp.Rational(3, 2), sp.Rational(0), False),
]
for al, be, expected in phase_cases:
    observed = finite_integral(al + be)
    check(
        f"arrival phase alpha={al}, beta={be}",
        observed == expected,
        {"alpha_plus_beta": str(al + be), "finite": observed},
    )

work_cases = [
    (sp.Rational(-1, 2), True),
    (sp.Rational(1, 2), True),
    (sp.Rational(1), False),
    (sp.Rational(3, 2), False),
]
for al, expected in work_cases:
    observed = finite_integral(al)
    check(f"work phase alpha={al}", observed == expected, {"finite": observed})

# Singular power finite-horizon counterexample.
T = sp.symbols("T", positive=True)
Psing = kappa / (T - t)
# Use the real expression on the declared domain 0<=t<T; unconstrained CAS logs
# otherwise introduce branch terms when directly evaluating the definite integral.
Asing = kappa * sp.log(T / (T - t))
qsing = q0 * (T - t) / T
check(
    "singular finite-horizon cumulative power",
    sp.simplify(sp.diff(Asing, t) - Psing) == 0 and Asing.subs(t, 0) == 0,
)
check(
    "singular finite-horizon balance",
    sp.simplify((kappa / qsing) * (-sp.diff(qsing, t)) - Psing) == 0,
)
check("singular finite-horizon limit", sp.limit(qsing, t, T, dir="-") == 0)
check("singular finite-horizon infinite energy", sp.limit(Asing, t, T, dir="-") == sp.oo)

# Time-varying field at fixed geometry.
C0 = sp.symbols("C0", positive=True)
Ctime = C0 * sp.exp(-t)
check("field revaluation without progress", sp.diff(Ctime, t) < 0)

# Numerical quadrature and finite-difference residuals (supplementary).
def adaptive_simpson(f, lo, hi, n=200_000):
    if n % 2:
        n += 1
    h = (hi - lo) / n
    total = f(lo) + f(hi)
    total += 4 * sum(f(lo + i * h) for i in range(1, n, 2))
    total += 2 * sum(f(lo + i * h) for i in range(2, n, 2))
    return total * h / 3

# alpha=1/2, a=2, kappa=3, q0=0.7. Use q=u^2 to resolve
# the integrable endpoint singularity: q^(-1/2)dq = 2du.
q0n, kn = 0.7, 3.0
lower_q = 1e-8
numeric_work = adaptive_simpson(
    lambda u: (kn / math.sqrt(u * u)) * 2 * u,
    math.sqrt(lower_q),
    math.sqrt(q0n),
    n=10_000,
)
exact_truncated = 2 * kn * (math.sqrt(q0n) - math.sqrt(lower_q))
check(
    "numerical quadrature integrable divergent work",
    abs(numeric_work - exact_truncated) < 1e-10,
    {"numeric": numeric_work, "exact_truncated": exact_truncated},
)

# Residual of qdot = -P/M for finite-work nonattaining solution.
lamn = 0.8
for tn in (0.0, 0.2, 1.0, 3.0, 8.0):
    qn = q0n * math.exp(-2 * lamn * tn)
    qdot = -2 * lamn * qn
    M = kn / math.sqrt(qn)
    Wstar = 2 * kn * math.sqrt(q0n)
    P = lamn * Wstar * math.exp(-lamn * tn)
    residual = M * (-qdot) - P
    check(
        f"numerical ODE residual t={tn}",
        abs(residual) < 1e-12,
        {"q": qn, "residual": residual},
    )

# Explicit efficiency/rate counterexample: rho=1/q, P=1/q.
for qn in (1.0, 0.1, 1e-3, 1e-6):
    eta = qn
    power = 1.0 / qn
    check(
        f"vanishing efficiency constant rate q={qn}",
        abs(eta * power - 1.0) < 1e-15,
        {"efficiency": eta, "power": power, "rate": eta * power},
    )

report = {
    "status": "passed",
    "check_count": len(RESULTS),
    "results": RESULTS,
    "scope": "Supplementary exact symbolic and numerical checks; not proofs, a proof-assistant certificate, or empirical validation.",
}
(ROOT / "verification.json").write_text(json.dumps(report, indent=2) + "\n")
print(json.dumps(report, indent=2))
