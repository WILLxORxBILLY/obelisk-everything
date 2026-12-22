"""Toy test of R7: a bistable front climbing a slab-averaged cone with surface loss.

u = released-energy level averaged over the horizontal slice at height h (0 = base, 1 = apex A).
Slice radius rho = 1 - h; slant surface area per unit height 2*pi*rho*sqrt(2); volume pi*rho^2.
Loss per unit volume = kappa * (surface/volume) * u = kappa * 2*sqrt(2)/(1-h) * u   (Newton-type loss through surface).
  u_t = D u_hh + u(1-u)(u-a) - k(h) u,   k(h) = kappa*2*sqrt(2)/(1-h).
Prediction (slowly varying, D small): front stalls where I(k)=0, I(k) = int_0^{u+(k)} [u(1-u)(u-a) - k u] du;
burning state exists only for k < (1-a)^2/4.
Run: PYTHONDONTWRITEBYTECODE=1 <venv python> s4_cone_climb.py
"""
import numpy as np
from scipy.optimize import brentq

a = 0.2
def I(k):
    disc = (1-a)**2 - 4*k
    up = ((1+a) + np.sqrt(disc))/2
    return -up**4/4 + (1+a)*up**3/3 - (a+k)*up**2/2
kstar = brentq(I, 0.0, (1-a)**2/4 - 1e-12)
kexist = (1-a)**2/4
print(f"a={a}: stall loss k*={kstar:.6f}; burning state exists only for k < {kexist:.6f}")
print("check I(0) = (1-2a)/12 =", I(0.0), (1-2*a)/12)

D = 1e-4
N = 2000
h = np.linspace(0, 0.999, N); dh = h[1]-h[0]
dt = 0.2*dh*dh/D
for kappa in [0.002, 0.005, 0.01]:
    k = kappa*2*np.sqrt(2)/(1-h)
    hstar = 1 - 2*np.sqrt(2)*kappa/kstar
    hexist = 1 - 2*np.sqrt(2)*kappa/kexist
    u = np.where(h < 0.05, 1.0, 0.0)
    T = 2000.0
    hist = []
    for n in range(int(T/dt)):
        lap = np.empty_like(u)
        lap[1:-1] = (u[2:]-2*u[1:-1]+u[:-2])/dh**2
        lap[0] = 2*(u[1]-u[0])/dh**2
        lap[-1] = -2*u[-1]/dh**2  # u = 0 beyond the apex end
        u = u + dt*(D*lap + u*(1-u)*(u-a) - k*u)
        if n % 5000 == 0:
            idx = np.where(u > 0.5)[0]
            hist.append(h[idx[-1]] if len(idx) else -1)
    idx = np.where(u > 0.5)[0]
    front = h[idx[-1]] if len(idx) else -1
    print(f"kappa={kappa}: front stalls at h={front:.4f} (last positions {hist[-3:]}); predicted stall h*={hstar:.4f}; burning-state limit h={hexist:.4f}")

print("== control: reflecting surface (no loss, kappa=0): front reaches the apex end ==")
u = np.where(h < 0.05, 1.0, 0.0)
for n in range(int(600/dt)):
    lap = np.empty_like(u)
    lap[1:-1] = (u[2:]-2*u[1:-1]+u[:-2])/dh**2
    lap[0] = 2*(u[1]-u[0])/dh**2
    lap[-1] = 2*(u[-2]-u[-1])/dh**2
    u = u + dt*(D*lap + u*(1-u)*(u-a))
idx = np.where(u > 0.5)[0]
print("kappa=0 after t=600: front at h =", h[idx[-1]], " (speed sqrt(D/2)(1-2a) =", np.sqrt(D/2)*(1-2*a), ")")
