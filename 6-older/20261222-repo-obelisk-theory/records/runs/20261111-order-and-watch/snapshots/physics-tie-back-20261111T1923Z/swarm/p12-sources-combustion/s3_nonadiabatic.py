"""Nonadiabatic flame with volumetric heat loss (Zeldovich 1941; Clavin, Tsinghua-Princeton lecture VI, 2019):
mu^2 ln mu^2 = -2h, mu = U_L/U_L,adiabatic, h = nondimensional heat loss.
Predicted: two branches for 2h < 1/e, none above; turning point at mu = e^{-1/2}.
Run: PYTHONDONTWRITEBYTECODE=1 <venv python> s3_nonadiabatic.py
"""
import numpy as np
from scipy.optimize import brentq
g = lambda m, h: m*m*np.log(m*m) + 2*h
mq = np.exp(-0.5)
print("turning point: mu_q = e^-1/2 =", mq, " 2h_max = 1/e =", 1/np.e, " check g(mu_q,1/(2e)) =", g(mq, 1/(2*np.e)))
for h2 in [0.05, 0.2, 0.3, 0.36, 0.3678]:
    h = h2/2
    up = brentq(g, mq, 1.0, args=(h,)); lo = brentq(g, 1e-9, mq, args=(h,))
    print(f"2h={h2}: fast branch mu={up:.4f}, slow branch mu={lo:.4f}")
print("2h=0.38 (>1/e): min over mu of g =", min(g(m, 0.19) for m in np.linspace(1e-4, 1, 100000)), "> 0 => no flame")
# Tube reading (Clavin lecture VI): tau_L/tau_cool ~ (D_T/U_L^2)/(R^2/D_T) = (d_L/R)^2, h = beta*tau_L/tau_cool (O(1) constants omitted)
for beta in [8, 10, 15]:
    Rq = np.sqrt(2*np.e*beta)
    print(f"beta={beta}: quench when (d_L/R)^2 * beta ~ 1/(2e) -> R_q/d_L ~ sqrt(2 e beta) = {Rq:.2f} (order of magnitude only)")
