"""Check the classical tail formula for one angular channel of the 3D wave equation on a cone:
   T(nu) = int_0^inf J_nu(a k) J_nu(b k) sin(c k) dk,   c > a + b  (time later than the path through the apex)
   claim:  T(nu) = -cos(pi nu) / (pi sqrt(ab)) * Q_{nu-1/2}(X),  X = (c^2 - a^2 - b^2)/(2ab)   (up to overall sign)
so the late signal vanishes exactly when nu is a half-integer, i.e. when the degree s = nu - 1/2 is a whole number.
Direct quadrature with exp(-eps k) damping, extrapolated to eps -> 0.
"""
import numpy as np
from scipy.special import jv
from scipy.integrate import quad

a, b, c = 1.0, 1.5, 4.0
X = (c * c - a * a - b * b) / (2 * a * b)
beta = np.arccosh(X)

def Q(nu):  # Legendre Q_{nu-1/2}(cosh beta) = int_beta^inf e^{-nu t} / sqrt(2 cosh t - 2 cosh beta) dt
    f = lambda u: 2 * np.exp(-nu * (beta + u * u)) / np.sqrt(2 * np.cosh(beta + u * u) - 2 * np.cosh(beta)) * u
    # substitution t = beta + u^2 removes the inverse-square-root endpoint singularity
    v, _ = quad(f, 0, np.sqrt(60.0 / max(nu, 0.3)), limit=400)
    return v

def T(nu, eps):
    L = 45.0 / eps
    k = np.linspace(0, L, int(L / 0.004) + 1)
    y = jv(nu, a * k) * jv(nu, b * k) * np.sin(c * k) * np.exp(-eps * k)
    h = k[1] - k[0]
    n = len(k) - 1 - ((len(k) - 1) % 2)
    return h / 3 * (y[0] + 4 * y[1:n:2].sum() + 2 * y[2:n - 1:2].sum() + y[n])

print(f"a={a} b={b} c={c}  X={X:.4f}")
print(" nu    degree s   T(direct)      formula        ratio")
for nu in [0.0, 0.5, 1.0, 1.22179, 1.5, 2.0, 2.3, 2.5, 4.13324, 4.90533]:
    t1, t2 = T(nu, 0.02), T(nu, 0.01)
    t0 = 2 * t2 - t1  # linear extrapolation in eps
    f = -np.cos(np.pi * nu) / (np.pi * np.sqrt(a * b)) * Q(nu)
    r = t0 / f if abs(f) > 1e-9 else float('nan')
    print(f"{nu:6.4f}  {nu-0.5:7.4f}  {t0:+.7f}   {f:+.7f}   {r:+.4f}")
