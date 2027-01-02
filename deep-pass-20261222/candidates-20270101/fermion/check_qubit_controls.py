"""Control: extremes of GM2 over ALL 3-qubit pure states (no parity constraint), numeric L-BFGS-B from random
starts. Shows which parts of the fermionic (1,1,1) theorem depend on parity superselection.
Run: python3 check_qubit_controls.py | tee check_qubit_controls.log"""
import sys, os, math, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from scipy.optimize import minimize
from fm_core import gm2_np
GMAX = 0.5 * math.log(125 / 81)
rng = np.random.default_rng(5)
def f(x, sign):
    v = x[:8] + 1j * x[8:]; v = v / np.linalg.norm(v)
    return sign * gm2_np(v, 1, 1, 1)[0]
best = {+1: 1.0, -1: -1.0}; arg = {}
for sign in (+1, -1):
    for s in range(60):
        r = minimize(f, rng.normal(size=16), args=(sign,), method='L-BFGS-B')
        v = sign * r.fun
        if (sign == +1 and v < best[sign]) or (sign == -1 and v > best[sign]):
            best[sign] = v; arg[sign] = r.x
print(f"all 3-qubit states: max GM2 found = {best[-1]:.8f} (fermionic (1,1,1) max {GMAX:.8f}); min GM2 found = {best[+1]:.6f}")
v = arg[+1][:8] + 1j * arg[+1][8:]; v /= np.linalg.norm(v)
par = [bin(i).count('1') % 2 for i in range(8)]
w_even = sum(abs(v[i])**2 for i in range(8) if par[i] == 0)
print(f"  minimiser weight in the even sector = {w_even:.4f} (parity-mixing: {0.01 < w_even < 0.99})")
t = -2 + math.sqrt(7); print(f"  generalized GHZ optimum (analytic, u=sqrt7-2): GM2 = {-0.5*math.log((t*t+2*t-1)/(2*t**3)):.6f}")
json.dump(dict(max_all_qubit=best[-1], min_all_qubit=best[+1], minimiser_even_weight=w_even),
          open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'check_qubit_controls.json'), 'w'), indent=1)
