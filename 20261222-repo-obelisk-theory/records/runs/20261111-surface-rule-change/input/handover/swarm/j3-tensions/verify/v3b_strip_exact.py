"""verify j3 strip-a densities by a 1-D quadrature of the closed-form inner integral
(inner: int_{r0}^{R} r/(r - c) dr = (R - r0) + c ln((R - c)/(r0 - c)), c = 1 - h, r0 = 1 - t)."""
import numpy as np
from scipy import integrate
SQ2 = np.sqrt(2)
def dens(t, R):
    r0 = 1 - t
    def inner(h):
        c = 1 - h
        if r0 - c <= 0: return np.inf
        return (R - r0) + c * np.log((R - c) / (r0 - c))
    v, e = integrate.quad(inner, t, 1, limit=400, points=[t])
    return 2 * np.pi * v / (2 * np.pi * SQ2 * (1 - t))
for R in (1.0, 2.0):
    print(R, " ".join(f"t={t}: {dens(t,R):.4f}" for t in (0.1, 0.5, 0.9, 0.99, 0.999, 0.99999)))
