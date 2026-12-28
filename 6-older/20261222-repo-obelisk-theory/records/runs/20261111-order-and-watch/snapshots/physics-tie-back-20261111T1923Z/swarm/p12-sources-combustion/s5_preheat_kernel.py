"""Toy test of R8: does a smeared, sub-threshold raise of the whole background make ignition by a small concentrated push easier?
Nagumo u_t = u_xx + u(1-u)(u-a), a = 0.25, 1-D, Neumann at x=0 (so the seed is a half-width).
Initial state: background u0 everywhere (u0 < a, so on its own it decays back to 0) plus a kernel u=1 on x<w.
Find the critical half-width w_c(u0) by bisection.
Run: PYTHONDONTWRITEBYTECODE=1 <venv python> s5_preheat_kernel.py
"""
import numpy as np
a = 0.25
L, N = 60.0, 1200
x = np.linspace(0, L, N); dx = x[1]-x[0]; dt = 0.2*dx*dx
def ignites(w, u0, T=80.0):
    u = np.where(x < w, 1.0, u0)
    for n in range(int(T/dt)):
        lap = np.empty_like(u)
        lap[1:-1] = (u[2:]-2*u[1:-1]+u[:-2])/dx**2
        lap[0] = 2*(u[1]-u[0])/dx**2; lap[-1] = 2*(u[-2]-u[-1])/dx**2
        u = u + dt*(lap + u*(1-u)*(u-a))
    return u.max() > 0.9
def wc(u0):
    lo, hi = 0.0, 5.0
    if ignites(1e-9, u0):
        return 0.0
    for _ in range(18):
        mid = (lo+hi)/2
        if ignites(mid, u0): hi = mid
        else: lo = mid
    return hi
for u0 in [0.0, 0.05, 0.10, 0.15, 0.20]:
    # background alone:
    alone = ignites(1e-9, u0)
    print(f"background u0={u0:.2f}: ignites alone={alone}; critical kernel half-width w_c={wc(u0):.4f}; kernel energy ~ w_c*(1-u0)={wc(u0)*(1-u0):.4f}")
print("uniform background above a (u0=0.3) alone ignites:", ignites(1e-9, 0.30))
