"""verify j3 T4/J1 by exact integration (not Monte Carlo).
I, Psi iid Exp(1), rho ~ U(0,1). J = (1-rho) I - tau Psi. Agreement = P(sign J = sign(I - Psi)).
For iid Exp(1): P(I < c Psi) = c/(1+c).
Run: cd verify; PYTHONDONTWRITEBYTECODE=1 <venv python> v1_split.py
"""
import numpy as np
from scipy import integrate

# disagreement probability given rho, tau: J>0 iff I > (tau/(1-rho)) Psi ; I>Psi iff c=1.
def disagree(rho, tau):
    c = tau / (1 - rho)          # J > 0 iff I > c Psi
    p_J = 1 - c / (1 + c)        # P(I > c Psi)
    p_D = 0.5                    # P(I > Psi)
    # events {I > c Psi} and {I > Psi} are nested; disagreement = |P(I>c Psi) - P(I>Psi)|
    return abs(p_J - p_D)

for name, taufn in (("tau = 1", lambda r: 1.0), ("tau = 1 - rho", lambda r: 1 - r), ("tau = 0.5", lambda r: 0.5)):
    val, err = integrate.quad(lambda r: disagree(r, taufn(r)), 0, 1, limit=200)
    print(f"{name:14s} exact agreement = {100*(1-val):.4f}%  (disagreement {val:.6f})")
print("closed form for tau = 1: agreement = 3/2 - ln 2 = %.4f%%" % (100 * (1.5 - np.log(2))))
# MC standard error at n = 200000 for p ~ 0.807
print("MC standard error at n = 200000: %.3f%%" % (100 * np.sqrt(0.807 * 0.193 / 200000)))
# symbolic check of J identity on a grid
rr, II, PP = np.meshgrid(np.linspace(0, 0.99, 50), np.linspace(0, 3, 50), np.linspace(0, 3, 50))
J = (1 - rr) * II + (1 - (1 - rr)) * PP - PP
print("max |J - (1-rho)(I-Psi)| on grid (tau = 1 - rho): %.2e" % np.abs(J - (1 - rr) * (II - PP)).max())
