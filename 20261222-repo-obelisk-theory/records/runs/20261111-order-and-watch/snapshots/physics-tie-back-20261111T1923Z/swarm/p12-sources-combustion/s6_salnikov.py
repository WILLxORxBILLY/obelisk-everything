"""Sal'nikov scheme F -> B (constant rate, no heat), B -> C (Arrhenius, exothermic), with Newtonian heat loss.
Nondimensional, with the Arrhenius factor kept as f(theta) = exp(theta/(1+eps*theta)) (eps = R T0/E):
   db/dt = mu - b f(theta)                 slow build of the intermediate b at supply rate mu
   gamma dtheta/dt = b f(theta) - theta    fast heat release, linear loss; gamma small = temperature fast
Steady state: theta_s = mu, b_s = mu/f(mu). Jacobian trace = -f(mu) + (mu/(1+eps mu)^2 - 1)/gamma, det = f(mu)/gamma > 0.
Hopf (onset of pulsation) iff mu/(1+eps mu)^2 > 1 and gamma < (mu/(1+eps mu)^2 - 1)/f(mu).
eps -> 0 is the exponential approximation; there the fast subsystem has no hot steady state, so a burst
runs away to infinity (Semenov explosion) instead of resetting: shown in part 1.
Run: PYTHONDONTWRITEBYTECODE=1 <venv python> s6_salnikov.py
"""
import numpy as np
from scipy.integrate import solve_ivp

def rhs(t, y, mu, g, eps):
    b, th = y
    r = b*np.exp(th/(1+eps*th)) if eps > 0 else b*np.exp(th)
    return [mu - r, (r - th)/g]

print("== part 1: exponential approximation (eps=0), mu=2, gamma=0.01 ==")
ev = lambda t, y, *a: y[1] - 60.0
ev.terminal = True
s = solve_ivp(rhs, [0, 50], [2*np.exp(-2)*1.01, 2.0], args=(2.0, 0.01, 0.0), method="LSODA", rtol=1e-8, atol=1e-10, events=ev)
print("theta reached 60 (runaway, no reset) at t =", s.t_events[0], "; b at that moment =", s.y_events[0][0][0] if len(s.t_events[0]) else None, "(> 1/e =", 1/np.e, ")")

print("== part 2: full Arrhenius factor, eps = 0.1 ==")
eps = 0.1
f = lambda th: np.exp(th/(1+eps*th))
for mu, g in [(0.8, 0.01), (2.0, 0.01), (2.0, 0.001), (2.0, 0.2), (4.0, 0.01), (6.0, 0.01), (2.0, 0.05)]:
    G = mu/(1+eps*mu)**2 - 1
    crit = G/f(mu)
    t = np.linspace(150, 300, 150001)
    s = solve_ivp(rhs, [0, 300], [mu/f(mu)*1.01, mu], args=(mu, g, eps), method="LSODA", rtol=1e-8, atol=1e-10, t_eval=t); y = s.y
    amp = y[1].max() - y[1].min()
    m = y[1].mean(); up = np.where((y[1][:-1] < m) & (y[1][1:] >= m))[0]
    per = np.diff(t[up]).mean() if len(up) > 2 else float('nan')
    hot = (y[1] > y[1].min() + 0.5*amp).mean() if amp > 1e-6 else float('nan')
    print(f"mu={mu}, gamma={g}: predicted {'PULSATING' if (G > 0 and g < crit) else 'steady'} (gamma_crit={crit:.4f}); "
          f"theta range=({y[1].min():.3f},{y[1].max():.3f}), period={per:.3f}, hot-phase fraction={hot:.3f}, b range=({y[0].min():.3f},{y[0].max():.3f})")
