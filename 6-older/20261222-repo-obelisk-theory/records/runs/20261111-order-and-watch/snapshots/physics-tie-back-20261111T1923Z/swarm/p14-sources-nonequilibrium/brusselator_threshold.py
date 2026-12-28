"""Brusselator (Prigogine Nobel lecture 1977, section 4): where 'far from equilibrium' begins.

dX/dt = A - (B+1) X + X^2 Y,   dY/dt = B X - X^2 Y     (+ diffusion Dx, Dy on a ring of N cells)
Homogeneous steady state (the 'thermodynamic branch'): X* = A, Y* = B/A.
Checks: (1) Hopf threshold of the well-mixed system, B_H = 1 + A^2 (literature value, MEMORY;
here computed from the Jacobian eigenvalues); (2) with diffusion, the Turing threshold
B_T = (1 + A sqrt(Dx/Dy))^2 (MEMORY; computed here on a ring by scanning lattice modes);
(3) below both thresholds every perturbation decays: the steady state, though not equilibrium,
is stable and patternless; (4) a run past the Hopf threshold settles on a limit cycle (a clock).
"""
import numpy as np
from scipy.integrate import solve_ivp

def jac(A, B):
    return np.array([[B - 1.0, A**2], [-B, -A**2]])

A = 1.0
Bs = np.linspace(0.5, 3.0, 2501)
growth = np.array([np.linalg.eigvals(jac(A, B)).real.max() for B in Bs])
BH = Bs[np.argmax(growth > 0)]
print(f"well-mixed, A={A}: first B with growing mode = {BH:.4f}   (1+A^2 = {1+A**2})")

# ring of N cells, lattice Laplacian eigenvalues -k2 = -(2-2cos(2 pi m/N))
A, Dx, Dy, N = 2.0, 1.0, 8.0, 64
k2 = 2 - 2 * np.cos(2 * np.pi * np.arange(N) / N)
def max_growth(B):
    best, arg = -np.inf, None
    for m, q in enumerate(k2):
        J = jac(A, B) - np.diag([Dx * q, Dy * q])
        g = np.linalg.eigvals(J).real.max()
        if g > best:
            best, arg = g, m
    return best, arg
Bs = np.linspace(1.0, 6.0, 5001)
first = None
for B in Bs:
    g, m = max_growth(B)
    if g > 0:
        first = (B, m); break
print(f"ring N={N}, A={A}, Dx={Dx}, Dy={Dy}: first unstable B = {first[0]:.4f} at mode m={first[1]}"
      f"   continuum Turing formula (1+A sqrt(Dx/Dy))^2 = {(1+A*np.sqrt(Dx/Dy))**2:.4f};  Hopf 1+A^2 = {1+A**2}")
for B in [1.5, 2.5, first[0] - 0.05]:
    print(f"  B={B:.3f}: largest growth rate {max_growth(B)[0]:+.4f}  (negative => patternless steady state is stable)")

# limit cycle past Hopf, well-mixed
A, B = 1.0, 3.0
f = lambda t, z: [A - (B + 1) * z[0] + z[0]**2 * z[1], B * z[0] - z[0]**2 * z[1]]
sol = solve_ivp(f, [0, 200], [1.1, 3.0], max_step=0.01, rtol=1e-9, atol=1e-12)
x = sol.y[0][sol.t > 100]; t = sol.t[sol.t > 100]
peaks = t[1:-1][(x[1:-1] > x[:-2]) & (x[1:-1] > x[2:]) & (x[1:-1] > 2)]
print(f"well-mixed A=1,B=3 (past Hopf): X oscillates between {x.min():.3f} and {x.max():.3f}; period ~ {np.diff(peaks).mean():.3f}")
sol2 = solve_ivp(f, [0, 200], [3.0, 0.5], max_step=0.01, rtol=1e-9, atol=1e-12)
x2 = sol2.y[0][sol2.t > 100]
print(f"  from a different start: range {x2.min():.3f}..{x2.max():.3f}  (same cycle: amplitude set by the kinetics, not the start)")
