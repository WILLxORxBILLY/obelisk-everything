"""Front speeds in reaction-diffusion: Fisher-KPP (pulled) and bistable Nagumo (pushed/threshold).

u_t = D u_xx + f(u).
KPP:  f = r u (1-u)           predicted asymptotic speed 2 sqrt(D r) (slow approach from below).
Nagumo: f = k u (1-u)(u-a)    exact speed c = sqrt(D k / 2) (1 - 2a), profile 1/(1+exp(x sqrt(k/(2D)))).
Also: threshold behaviour - KPP spreads from any positive seed; Nagumo needs a seed above a critical size.
Run: PYTHONDONTWRITEBYTECODE=1 <venv python> s2_fronts.py
"""
import numpy as np

def run(f, D, L=400.0, N=8000, T=150.0, seed=None):
    x = np.linspace(0, L, N); dx = x[1]-x[0]
    dt = 0.2*dx*dx/D
    u = seed(x)
    nsteps = int(T/dt)
    pos = []; times = []
    for n in range(nsteps):
        lap = np.empty_like(u)
        lap[1:-1] = (u[2:]-2*u[1:-1]+u[:-2])/dx**2
        lap[0] = 2*(u[1]-u[0])/dx**2
        lap[-1] = 2*(u[-2]-u[-1])/dx**2
        u = u + dt*(D*lap + f(u))
        if n % 200 == 0:
            idx = np.where(u > 0.5)[0]
            pos.append(x[idx[-1]] if len(idx) else 0.0); times.append(n*dt)
    return np.array(times), np.array(pos), u

D = 1.0
print("== Fisher-KPP, r=1, D=1: predicted 2.0 ==")
t, p, _ = run(lambda u: u*(1-u), D, seed=lambda x: np.where(x < 5, 1.0, 0.0))
for a_, b_ in [(50, 100), (100, 150)]:
    m = (t > a_) & (t < b_)
    print(f"measured speed on t in ({a_},{b_}):", np.polyfit(t[m], p[m], 1)[0])
print("(Bramson: pulled fronts approach 2 from below with -3/(2t) correction in position; measured speed should be slightly < 2)")

print("== Nagumo, k=1, D=1 ==")
for a in [0.1, 0.25, 0.4]:
    t, p, _ = run(lambda u, a=a: u*(1-u)*(u-a), D, T=200.0, seed=lambda x: np.where(x < 20, 1.0, 0.0))
    m = t > 100
    c_num = np.polyfit(t[m], p[m], 1)[0]
    print(f"a={a}: measured {c_num:.4f}, exact sqrt(1/2)(1-2a) = {np.sqrt(0.5)*(1-2*a):.4f}")

print("== Threshold: small seeds ==")
for seedw in [0.5, 2.0]:
    _, _, u = run(lambda u: u*(1-u), D, T=60.0, seed=lambda x, w=seedw: 0.05*np.where(x < w, 1.0, 0.0))
    print(f"KPP seed height 0.05 width {seedw}: max u at t=60 = {u.max():.3f}")
a = 0.25
for seedw in [1.0, 2.0, 3.0, 4.0, 6.0]:
    _, _, u = run(lambda u: u*(1-u)*(u-a), D, T=100.0, seed=lambda x, w=seedw: np.where(x < w, 1.0, 0.0))
    print(f"Nagumo a={a}, seed height 1 half-width {seedw}: max u at t=100 = {u.max():.3f}")
