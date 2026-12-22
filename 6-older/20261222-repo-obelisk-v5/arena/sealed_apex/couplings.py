"""Apex exponents under the couplings at Γ that decisions item 1 lists, and two it omitted.

Requires SciPy. Separate u = rho**nu * Y(beta) * exp(i m theta) about A, with beta the polar angle
from the downward axis. The interior sheet is 0 <= beta < alpha (regular at the pole), and the
exterior sheet near A is alpha < beta <= pi/2, ending on the top plane h = 1. On each sheet
  -(sin b Y')' + m**2 Y / sin b = lam sin b Y,   lam = nu (nu + 1).
Jumps are exterior minus interior, with Y' = dY/dbeta increasing into the exterior, as in
arena/near_weld/README.md. The couplings at beta = alpha:
  sealed       Y_I' = 0 and Y_E' = 0 separately (two sheets)
  contrast     [Y] = 0 and kappa_E Y_E' = kappa_I Y_I'      (kappa = kappa_E / kappa_I; 1 is welded)
  delta        [Y] = 0 and [Y'] = c Y                      (strength c / rho on the cone)
  series       [Y'] = 0 and [Y] = c Y'                     (scale-free resistance c rho)
A fixed contact resistance R (bounded conductance 1/R) has angular strength R / rho, so near A it
behaves like the series law with c -> infinity, which is the sealed pair. A fixed delta strength
sigma has angular strength sigma * rho -> 0, which is the weld.

Run with no arguments to print the table, or with --check to compare against the stated values.
"""
import sys
from math import cos, pi, radians, sin, sqrt

from scipy.integrate import solve_ivp
from scipy.optimize import brentq

START, TOL = 1e-4, 1e-11


def _integrate(lam, m, a, b, initial):
    def ode(beta, state):
        value, derivative = state
        s = sin(beta)
        return derivative, (m * m / (s * s) - lam) * value - cos(beta) / s * derivative

    solution = solve_ivp(ode, (a, b), initial, rtol=TOL, atol=TOL / 1000, method="DOP853")
    if not solution.success:
        raise RuntimeError(solution.message)
    return solution.y[:, -1]


def interior(lam, m, alpha):
    coeff = (m * (m + 1) / 3 - lam) / (4 * (m + 1))
    pole = (START**m * (1 + coeff * START**2), START ** (m - 1) * (m + (m + 2) * coeff * START**2) if m else 2 * coeff * START)
    return _integrate(lam, m, START, alpha, pole)


def exterior(lam, m, alpha, top):
    return _integrate(lam, m, pi / 2, alpha, (1.0, 0.0) if top == "neumann" else (0.0, 1.0))


def mismatch(lam, m, alpha, law, p=None, top="neumann"):
    if law == "sealed-interior":
        return interior(lam, m, alpha)[1]
    if law == "sealed-exterior":
        return exterior(lam, m, alpha, top)[1]
    yi, di = interior(lam, m, alpha)
    ye, de = exterior(lam, m, alpha, top)
    if law == "contrast":
        return p * yi * de - di * ye
    if law == "delta":
        return yi * de - ye * (di + p * yi)
    if law == "series":
        return di * ye - de * (yi + p * di)
    raise ValueError(law)


def eigenvalues(m, alpha, law, p=None, top="neumann", lo=-0.24, hi=12.0, steps=600, count=2):
    grid = [lo + (hi - lo) * i / steps for i in range(steps + 1)]
    values = [mismatch(x, m, alpha, law, p, top) for x in grid]
    found = []
    for a, b, fa, fb in zip(grid, grid[1:], values, values[1:]):
        if fa == 0 or fa * fb < 0:
            root = brentq(lambda x: mismatch(x, m, alpha, law, p, top), a, b, xtol=1e-14)
            if abs(mismatch(root, m, alpha, law, p, top)) < 1e-6 * (abs(fa) + abs(fb) + 1e-300):
                found.append(root)
        if len(found) == count:
            break
    return found


def exponent(lam):
    return -0.5 + sqrt(lam + 0.25)


def first(m, degrees, law, p=None, top="neumann", lo=-0.24):
    return exponent(eigenvalues(m, radians(degrees), law, p, top, lo=lo)[0])


def critical_delta(degrees=45):
    """Most negative delta strength (near_weld sign) at which the sector-0 eigenvalue stays >= -1/4."""
    alpha = radians(degrees)
    def lowest_minus_quarter(c):
        return mismatch(-0.25, 0, alpha, "delta", c)
    return brentq(lowest_minus_quarter, -1.0, -0.05, xtol=1e-12)


ROWS = [
    # label, value function, stated value, tolerance
    ("sealed interior m=1 at 45 deg", lambda: first(1, 45, "sealed-interior"), 2.0, 1e-7),
    ("sealed exterior m=1 at 45 deg, no-flow top", lambda: first(1, 45, "sealed-exterior"), 0.7217876, 1e-6),
    ("sealed exterior m=1 at 40 deg", lambda: first(1, 40, "sealed-exterior"), 0.7494944, 1e-6),
    ("sealed exterior m=1 at 50 deg", lambda: first(1, 50, "sealed-exterior"), 0.6980364, 1e-6),
    ("welded m=1 at 45 deg (contrast kappa = 1)", lambda: first(1, 45, "contrast", 1.0), 1.0, 1e-7),
    ("contrast kappa_E/kappa_I = 2, m=1, 40 deg", lambda: first(1, 40, "contrast", 2.0), 0.9035851, 1e-6),
    ("contrast kappa_E/kappa_I = 2, m=1, 45 deg", lambda: first(1, 45, "contrast", 2.0), 0.8927390, 1e-6),
    ("contrast kappa_E/kappa_I = 2, m=1, 50 deg", lambda: first(1, 50, "contrast", 2.0), 0.8849163, 1e-6),
    ("contrast kappa_E/kappa_I = 10, m=1, 45 deg", lambda: first(1, 45, "contrast", 10.0), 0.7641483, 1e-6),
    ("contrast kappa_E/kappa_I = 100, m=1, 45 deg", lambda: first(1, 45, "contrast", 100.0), 0.7262748, 1e-6),
    ("contrast kappa_E/kappa_I = 1/2, m=1, 45 deg", lambda: first(1, 45, "contrast", 0.5), 1.1328201, 1e-6),
    ("series resistance c = 1, m=1, 45 deg", lambda: first(1, 45, "series", 1.0), 0.888281, 2e-6),
    ("series resistance c = 100, m=1, 45 deg", lambda: first(1, 45, "series", 100.0), 0.725626, 2e-6),
    ("series resistance c = 1e4, m=1, 45 deg", lambda: first(1, 45, "series", 1e4), 0.721826, 2e-6),
    ("series resistance c = 1, m=0, 45 deg (constants survive)", lambda: first(0, 45, "series", 1.0), 0.0, 1e-7),
    ("delta c = +1 (near_weld sign), m=1, 45 deg", lambda: first(1, 45, "delta", 1.0), 1.1438, 1e-4),
    ("delta c = -1 (near_weld sign), m=1, 45 deg", lambda: first(1, 45, "delta", -1.0), 0.7719, 1e-4),
    ("delta c = +1 (near_weld sign), m=0, 45 deg", lambda: first(0, 45, "delta", 1.0), 0.43108, 1e-5),
    ("delta: sector-0 exponent turns complex below c (near_weld sign), 45 deg", critical_delta, -0.337125, 1e-5),
    ("sealed exterior m=1, fixed-value top, 30 deg", lambda: first(1, 30, "sealed-exterior", top="dirichlet"), 1.760, 2e-3),
    ("sealed exterior m=1, fixed-value top, 40 deg", lambda: first(1, 40, "sealed-exterior", top="dirichlet"), 1.877, 2e-3),
    ("sealed exterior m=1, fixed-value top, 45 deg", lambda: first(1, 45, "sealed-exterior", top="dirichlet"), 2.0, 1e-7),
    ("sealed exterior m=1, fixed-value top, 50 deg", lambda: first(1, 50, "sealed-exterior", top="dirichlet"), 2.181, 2e-3),
    ("sealed exterior m=1, fixed-value top, 60 deg", lambda: first(1, 60, "sealed-exterior", top="dirichlet"), 2.808, 2e-3),
    ("welded m=1, fixed-value top, 45 deg", lambda: first(1, 45, "contrast", 1.0, top="dirichlet"), 2.0, 1e-7),
    ("welded m=1, fixed-value top, 30 deg", lambda: first(1, 30, "contrast", 1.0, top="dirichlet"), 2.0, 1e-7),
]


def main(check):
    failures = 0
    for label, compute, stated, tolerance in ROWS:
        value = compute()
        ok = abs(value - stated) <= tolerance
        failures += not ok
        print(f"{'ok ' if ok else 'BAD'} {label}: {value:.7f} (stated {stated})")
    if check and failures:
        sys.exit(f"{failures} row(s) disagree with the stated values")


if __name__ == "__main__":
    main("--check" in sys.argv)
