"""Continuum apex exponents for the sector-m Neumann problem near A, by two independent methods.

Near the apex A a harmonic field of angular order m is rho^nu Theta(theta) e^{i m phi}, where rho is
distance from A and theta is the polar angle measured from the downward axis. Theta solves

    (1/sin t)(sin t Theta')' - m^2/sin^2 t Theta + nu(nu+1) Theta = 0.

Regions at a cone of half-angle alpha (slope tan alpha):
    interior cap   0 <= t <= alpha, regular on the axis, Neumann at t = alpha (Gamma);
    exterior zone  alpha <= t <= pi/2, Neumann at t = alpha (Gamma) and at t = pi/2 (top plane h = 1).
The half-space (open cylinder at A, or a flat Neumann wall) is the cap with alpha = pi/2.

Method 1 (shooting, scipy): integrate the ODE at rtol 1e-12 and find nu by brentq.
Method 2 (mpmath Ferrers functions): cap: d/dx P_nu^m(x) = 0 at x = cos alpha; zone: the 2x2
determinant of d/dx P_nu^m, d/dx Q_nu^m at x = 0 and x = cos alpha.
Also: the 45-degree Neumann wedge of the flat slice has exponents 4k exactly (pi/(pi/4)).

Usage: python -I -B continuum_exponents.py  > continuum_exponents.txt
"""
import math

import mpmath as mp
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import brentq

mp.mp.dps = 30


def _rhs(m, nu):
    lam = nu * (nu + 1.0)

    def f(t, y):
        s, c = math.sin(t), math.cos(t)
        return [y[1], -c / s * y[1] + (m * m / (s * s) - lam) * y[0]]
    return f


def zone_slope(alpha, m, nu):
    """Theta'(alpha) for the solution with Theta(pi/2)=1, Theta'(pi/2)=0 (Neumann at the top plane)."""
    sol = solve_ivp(_rhs(m, nu), (math.pi / 2, alpha), [1.0, 0.0], rtol=1e-12, atol=1e-14)
    return sol.y[1, -1]


def cap_slope(alpha, m, nu, t0=1e-4):
    """Theta'(alpha) for the axis-regular solution, started from the Frobenius series at t0."""
    lam = nu * (nu + 1.0)
    # Theta = t^m (1 + a t^2), a = (m(m+1)/3 - lam) / (4(m+1))   [from the ODE expanded at t = 0]
    a = (m * (m + 1) / 3.0 - lam) / (4.0 * (m + 1))
    y0 = [t0 ** m * (1 + a * t0 ** 2), m * t0 ** (m - 1) * (1 + a * t0 ** 2) + 2 * a * t0 ** (m + 1)
          if m > 0 else 2 * a * t0]
    sol = solve_ivp(_rhs(m, nu), (t0, alpha), y0, rtol=1e-12, atol=1e-16)
    return sol.y[1, -1] / max(abs(sol.y[0, -1]), 1e-300)


def roots(fun, lo, hi, steps=600):
    grid = np.linspace(lo, hi, steps + 1)
    vals = [fun(v) for v in grid]
    out = []
    for a, b, fa, fb in zip(grid[:-1], grid[1:], vals[:-1], vals[1:]):
        if fa == 0:
            out.append(a)
        elif fa * fb < 0:
            out.append(brentq(fun, a, b, xtol=1e-13))
    return out


def mp_cap(alpha, m, guess):
    x0 = mp.cos(alpha)
    g = lambda nu: mp.diff(lambda x: mp.legenp(nu, m, x, type=2), x0)
    return float(mp.findroot(g, guess))


def mp_zone(alpha, m, guess):
    x0 = mp.cos(alpha)

    def det(nu):
        dp0 = mp.diff(lambda x: mp.legenp(nu, m, x, type=2), 0)
        dq0 = mp.diff(lambda x: mp.legenq(nu, m, x, type=2), 0)
        dp1 = mp.diff(lambda x: mp.legenp(nu, m, x, type=2), x0)
        dq1 = mp.diff(lambda x: mp.legenq(nu, m, x, type=2), x0)
        return dp0 * dq1 - dq0 * dp1
    return float(mp.findroot(det, guess))


def main():
    angles = [30, 40, 45, 50, 60, 90]
    print("# Continuum Neumann apex exponents nu (field ~ rho^nu near A), sectors m = 0, 1, 2")
    print("# shoot = scipy shooting (rtol 1e-12); mp = mpmath Ferrers-function root from the shoot value")
    print("# region, half-angle (deg), m: first exponents (shoot) | mp check of the first nonconstant one")
    for deg in angles:
        alpha = math.radians(deg)
        for m in (0, 1, 2):
            cap = roots(lambda nu: cap_slope(alpha, m, nu), 0.05, 12.0)
            if m == 0:
                cap = [0.0] + cap
            first = next(v for v in cap if v > 1e-9)
            chk = mp_cap(alpha, m, first)
            print(f"cap   {deg:3d} m={m}: " + ", ".join(f"{v:.6f}" for v in cap[:4])
                  + f"   | mp {chk:.6f}  diff {abs(chk - first):.1e}")
        if deg == 90:
            continue
        for m in (0, 1, 2):
            zone = roots(lambda nu: zone_slope(alpha, m, nu), 0.05, 12.0)
            if m == 0:
                zone = [0.0] + zone
            first = next(v for v in zone if v > 1e-9)
            chk = mp_zone(alpha, m, first)
            print(f"zone  {deg:3d} m={m}: " + ", ".join(f"{v:.6f}" for v in zone[:4])
                  + f"   | mp {chk:.6f}  diff {abs(chk - first):.1e}")
    print("flat 45-degree Neumann wedge (FlatMeridian, both sheets, m = 0 only): 0, 4, 8 exactly")


if __name__ == "__main__":
    main()
