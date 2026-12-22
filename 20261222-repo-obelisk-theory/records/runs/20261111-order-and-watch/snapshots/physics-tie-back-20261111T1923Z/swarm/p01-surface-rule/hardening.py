"""p01: a single lit patch under the candidate rule rho = sigma/(sigma+sh), interior field phi*sigma.
d sigma/dt = (1 - rho) I - phi sigma.  Closed form sigma* = (-sh + sqrt(sh^2 + 4 sh I/phi))/2.
Run: PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python hardening.py
"""
import numpy as np
sh, phi = 1.0, 0.2
print(f"{'I':>6} {'sigma* closed':>14} {'sigma(T) sim':>13} {'rho*':>7} {'returned rho*I':>15} {'absorbed':>9}")
for I in [0.01, 0.1, 0.5, 1.0, 2.0, 5.0]:
    s_star = (-sh + np.sqrt(sh**2 + 4 * sh * I / phi)) / 2
    for s0 in [0.0, 50.0]:
        s = s0
        for _ in range(400000):
            s += 1e-3 * ((sh / (s + sh)) * I - phi * s)
    rho = s_star / (s_star + sh)
    print(f"{I:6.2f} {s_star:14.6f} {s:13.6f} {rho:7.4f} {rho*I:15.6f} {(1-rho)*I:9.6f}")
