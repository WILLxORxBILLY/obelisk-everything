"""Semenov and Frank-Kamenetskii critical values, recomputed from the stated equations.

Semenov (exponential approximation):  dtheta/dtau = exp(theta) - theta/delta.
Frank-Kamenetskii steady problem:  (1/eta^j) d/deta (eta^j dtheta/deta) = -delta exp(theta),
  theta(1) = 0, theta'(0) = 0, j = 0 slab, 1 cylinder, 2 sphere.
Also: effect of the ambient (wall) temperature T0 on delta at fixed barrier E (preheating).
Run: PYTHONDONTWRITEBYTECODE=1 <venv python> s1_thermal_explosion.py
"""
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import brentq, minimize_scalar
from scipy.special import lambertw

print("== Semenov ==")
# steady states delta*e^theta = theta  -> theta = -W(-delta)
for d in [0.2, 0.3, 0.35, 1/np.e - 1e-6]:
    t_lo = float(np.real(-lambertw(-d, 0)))
    t_hi = float(np.real(-lambertw(-d, -1)))
    # stability: d/dtheta of RHS = e^theta - 1/delta
    s_lo = np.exp(t_lo) - 1/d
    s_hi = np.exp(t_hi) - 1/d
    print(f"delta={d:.6f}: stable theta={t_lo:.5f} (slope {s_lo:+.4f}), threshold theta={t_hi:.5f} (slope {s_hi:+.4f})")
print("critical delta = 1/e =", 1/np.e, " critical theta = 1")
# ignition time near critical vs square-root law tau ~ pi*sqrt(delta_c^3*... ) check scaling exponent
def tig(d):
    ev = lambda t, y: y[0] - 20.0
    ev.terminal = True
    s = solve_ivp(lambda t, y: [np.exp(y[0]) - y[0]/d], [0, 1e7], [0.0], events=ev, rtol=1e-10, atol=1e-12, method="LSODA")
    return s.t_events[0][0]
dc = 1/np.e
eps = np.array([1e-3, 1e-4, 1e-5])
ts = np.array([tig(dc + e) for e in eps])
slope = np.polyfit(np.log(eps), np.log(ts), 1)[0]
print("ignition time for delta-dc =", eps, ":", ts, " log-log slope =", round(slope, 4), "(expected -0.5)")
print("square-root law prediction sqrt(2 pi^2 dc^3/(d-dc)):", np.sqrt(2*np.pi**2*dc**3/eps))

print("== Frank-Kamenetskii ==")
def theta_at_1(theta0, delta, j):
    # integrate from eta=0 with theta(0)=theta0, theta'(0)=0; series start
    e0 = 1e-6
    th = theta0 - delta*np.exp(theta0)*e0**2/(2*(j+1))
    dth = -delta*np.exp(theta0)*e0/(j+1)
    f = lambda x, y: [y[1], -delta*np.exp(y[0]) - (j/x)*y[1]]
    s = solve_ivp(f, [e0, 1.0], [th, dth], rtol=1e-11, atol=1e-12)
    return s.y[0, -1]
def delta_of_max(theta0, j):
    # scaling: if phi solves phi''+(j/x)phi' = -e^phi with phi(0)=0, then theta(eta)=theta0+phi(eta*sqrt(delta e^theta0))
    # find X with phi(X) = -theta0, then delta = X^2 e^-theta0
    e0 = 1e-8
    f = lambda x, y: [y[1], -np.exp(y[0]) - (j/x)*y[1]]
    ev = lambda x, y: y[0] + theta0
    ev.terminal = True
    s = solve_ivp(f, [e0, 1e4], [-e0**2/(2*(j+1)), -e0/(j+1)], events=ev, rtol=1e-12, atol=1e-13)
    X = s.t_events[0][0]
    return X**2*np.exp(-theta0)
for j, name in [(0, "slab"), (1, "cylinder"), (2, "sphere")]:
    r = minimize_scalar(lambda t: -delta_of_max(t, j), bounds=(0.3, 3.0), method="bounded", options={"xatol": 1e-10})
    print(f"{name}: delta_c = {-r.fun:.6f} at theta_max = {r.x:.5f}")
# slab closed form check delta = 2 e^-m (arccosh e^{m/2})^2
m = np.linspace(0.5, 2, 200001)
dd = 2*np.exp(-m)*np.arccosh(np.exp(m/2))**2
print("slab closed form max:", dd.max(), "at", m[dd.argmax()])
print("cylinder exact: delta_c = 2, theta_max = ln 4 =", np.log(4))

print("== Preheating: delta at fixed barrier E as ambient T0 rises ==")
# delta = (Q E a^2 A rho / (lambda R T0^2)) exp(-E/(R T0)); ratio relative to T_ref, with beta_ref = E/(R T_ref)
for beta in [20.0, 40.0]:
    for rise in [0.02, 0.05, 0.10]:
        T = 1 + rise
        ratio = (1/T**2)*np.exp(beta*(1 - 1/T))
        print(f"beta_ref={beta}, T0 raised by {rise*100:.0f}%: delta multiplies by {ratio:.3f}; barrier E unchanged")
