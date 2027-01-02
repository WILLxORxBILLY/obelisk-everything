"""Supplement to s6_salnikov.py (same equations).
(1) exponential approximation eps=0, mu=2, gamma=0.01: does the burst reset (consumption of b) or run away?
(2) large supply mu=20, gamma=0.01, eps=0.1: predicted steady (gamma_crit ~ 0.0016).
Run: PYTHONDONTWRITEBYTECODE=1 <venv python> s6b_salnikov_extra.py
"""
import numpy as np
from scipy.integrate import solve_ivp
def rhs(t, y, mu, g, eps):
    b, th = y
    r = b*np.exp(th/(1+eps*th)) if eps > 0 else b*np.exp(th)
    return [mu - r, (r - th)/g]
t = np.linspace(10, 40, 30001)
s = solve_ivp(rhs, [0, 40], [2*np.exp(-2)*1.01, 2.0], args=(2.0, 0.01, 0.0), method="LSODA", rtol=1e-8, atol=1e-10, t_eval=t)
print("eps=0, mu=2, gamma=0.01: theta range", s.y[1].min(), s.y[1].max(), " b range", s.y[0].min(), s.y[0].max(), " status", s.status)
eps = 0.1; mu = 20.0; g = 0.01
f = lambda th: np.exp(th/(1+eps*th))
print("mu=20: gamma_crit =", (mu/(1+eps*mu)**2 - 1)/f(mu))
t = np.linspace(100, 200, 10001)
s = solve_ivp(rhs, [0, 200], [mu/f(mu)*1.05, mu], args=(mu, g, eps), method="LSODA", rtol=1e-8, atol=1e-10, t_eval=t)
print("mu=20, gamma=0.01: theta range", s.y[1].min(), s.y[1].max())
