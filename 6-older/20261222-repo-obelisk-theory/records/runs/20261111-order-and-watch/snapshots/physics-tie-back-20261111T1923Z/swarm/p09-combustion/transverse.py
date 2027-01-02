"""p09 transverse: loss rate of a horizontal slice of the cone, and the predicted quench height.

Slice at height h has radius R = 1 - h. Loss through the slanted surface at rate beta per unit surface area
per unit of u. Lumped transverse problem (agent-written approximation, see RESULT.md):
  -D (f'' + f'/r) = lam f on 0 < r < R,  D f'(R) + beta_eff f(R) = 0,  beta_eff = sqrt(2) beta
  (sqrt(2) = slant area per unit height / circumference).  f = J0(mu r/R), mu J1(mu) = Bi J0(mu),
  Bi = beta_eff R / D, lam(R) = D mu^2 / R^2.  Small Bi: lam ~ 2 sqrt(2) beta / R (surface-to-volume law).
Quench: a front exists iff lam(R) <= (k/2)(sqrt(Lambda) - 1)^2, Lambda = Q sigma0 / u_star.
Run: cd <this folder>; PYTHONDONTWRITEBYTECODE=1 <venv python> transverse.py
"""
import numpy as np
from scipy.special import j0, j1
from scipy.optimize import brentq


def mu1(Bi):
    if Bi == 0:
        return 0.0
    return brentq(lambda m: m * j1(m) - Bi * j0(m), 1e-12, 2.404825557695773 - 1e-12)


def lam_slice(R, D, beta):
    Bi = np.sqrt(2) * beta * R / D
    return D * mu1(Bi) ** 2 / R ** 2


def lam_wellmixed(R, beta):
    return 2 * np.sqrt(2) * beta / R


def h_quench(D, k, Lam, beta, wellmixed=False):
    lq = 0.5 * k * (np.sqrt(Lam) - 1) ** 2
    f = (lambda R: lam_wellmixed(R, beta) - lq) if wellmixed else (lambda R: lam_slice(R, D, beta) - lq)
    if f(1.0) > 0:
        return None  # no burn anywhere, even at the base
    Rq = brentq(f, 1e-9, 1.0)
    return 1 - Rq


def fast_speed(Lam, ell):
    a = Lam - 1 - 2 * ell
    disc = a * a - 8 * ell
    if ell == 0:
        return np.sqrt(Lam - 1)
    if disc < 0 or a <= 0:
        return np.nan
    v = (a + np.sqrt(disc)) / (2 * ell)
    return np.sqrt(ell) * v / np.sqrt(1 + v)


if __name__ == "__main__":
    print("== slice loss rate: Bessel vs surface-to-volume law (D=0.01, beta=0.0707) ==")
    for R in [1.0, 0.8, 0.6, 0.4, 0.2, 0.1, 0.05]:
        print(f"R={R:5.2f}  Bi={np.sqrt(2)*0.0707*R/0.01:7.3f}  lam_Bessel={lam_slice(R, 0.01, 0.0707):8.4f}  "
              f"lam_2sqrt2beta/R={lam_wellmixed(R, 0.0707):8.4f}")
    print("monotone decreasing in R and unbounded as R->0 (Bessel):",
          all(np.diff([lam_slice(R, 0.01, 0.0707) for R in np.linspace(0.01, 1, 200)]) < 0),
          lam_slice(1e-4, 0.01, 0.0707))
    print()
    print("== predicted quench heights for the simulated parameter sets ==")
    for name, D, k, Lam, beta in [("A", 0.01, 1.0, 4.0, 0.0707), ("B", 0.1, 1.0, 4.0, 0.0707),
                                  ("C", 0.01, 1.0, 4.0, 0.03), ("D", 0.01, 1.0, 9.0, 0.0707)]:
        hb = h_quench(D, k, Lam, beta)
        hw = h_quench(D, k, Lam, beta, wellmixed=True)
        print(f"set {name}: D={D} k={k} Lambda={Lam} beta={beta}: h_q(Bessel)={hb}  h_q(well-mixed)={hw}  "
              f"closed well-mixed 1-4sqrt2 beta/(k(sqrtL-1)^2)={1-4*np.sqrt(2)*beta/(k*(np.sqrt(Lam)-1)**2):.4f}")
    print()
    print("== near-quench 1D speeds (Lambda=3) for front1d's last check ==")
    lq = 0.5 * (np.sqrt(3) - 1) ** 2
    for f in [0.9, 0.97]:
        print(f"ell={f}*ell_q: predicted fast speed {fast_speed(3.0, f*lq):.4f}")
