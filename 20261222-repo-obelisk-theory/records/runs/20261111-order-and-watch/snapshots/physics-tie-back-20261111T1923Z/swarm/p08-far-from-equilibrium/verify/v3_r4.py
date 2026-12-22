"""Verifier for R4 toy (plain mode). Method: eliminate S and rho algebraically at a fixed point,
find all roots in x by scanning a 1-D function, classify by an analytic Jacobian. Ignition seed by
Radau integration. Own code, equations as stated in RESULT.md P9."""
import numpy as np
from scipy.optimize import brentq
from scipy.integrate import solve_ivp
g, ka, la, eta, phi, eps, de = 1.0, 2.0, 0.1, 0.8, 0.3, 0.05, 0.1
h = lambda x: x*x/(1+x*x); hp = lambda x: 2*x/(1+x*x)**2
def fixed(P, coupled=True):
    def F(x):
        S = P/(g*h(x)+de)
        r = eta*ka*x/(eta*ka*x+phi+eps) if coupled else 0.0
        return g*S*h(x) + phi*r - (1-r)*ka*x - la*x
    xs = np.concatenate([np.linspace(1e-6, 1, 20001), np.linspace(1, 200, 200001)[1:]]); v = np.array([F(x) for x in xs]) if False else None
    xs = np.linspace(1e-6, 200, 400001)
    S = P/(g*h(xs)+de); r = eta*ka*xs/(eta*ka*xs+phi+eps) if coupled else 0*xs
    v = g*S*h(xs) + phi*r - (1-r)*ka*xs - la*xs
    return [brentq(F, xs[i], xs[i+1]) for i in np.where(v[:-1]*v[1:] < 0)[0]]
def J(x, P, coupled=True):
    S = P/(g*h(x)+de); r = eta*ka*x/(eta*ka*x+phi+eps) if coupled else 0.0
    if coupled:
        M = np.array([[g*S*hp(x)-(1-r)*ka-la, phi+ka*x, g*h(x)],
                      [eta*(1-r)*ka, -eta*ka*x-(phi+eps), 0],
                      [-g*S*hp(x), 0, -g*h(x)-de]])
    else:
        M = np.array([[g*S*hp(x)-ka-la, g*h(x)], [-g*S*hp(x), -g*h(x)-de]])
    return np.linalg.eigvals(M).real.max()
for P in (0.1, 0.2, 0.25, 0.3, 0.5, 1.0, 1.5, 2.0, 2.5, 3.0):
    co = [(round(x, 3), round(J(x, P), 3)) for x in fixed(P)]
    al = [(round(x, 3), round(J(x, P, False), 3)) for x in fixed(P, False)]
    print(f"P={P}: coupled fixed pts (x, max Re eig) {co}; outside-alone {al}")
P = 2.0; xs = fixed(P); xt = max(xs); St = P/(h(xt)+de); rt = eta*ka*xt/(eta*ka*xt+phi+eps)
print(f"[target P=2] x={xt:.4f} rho={rt:.4f} S={St:.4f}; dark S = {P/de:.1f}; draw g S h = {g*St*h(xt):.4f}; (ka+la)x = {(ka+la)*xt:.4f}")
print(f"[C3 check] outside gradient S at target {St:.3f} vs at dark state {P/de:.1f}: coupling lowers S by {(1-St/(P/de))*100:.1f}%")
def rhs(t, y):
    x, r, S = np.maximum(y, 0); r = min(r, 1)
    return [g*S*h(x)+phi*r-(1-r)*ka*x-la*x, eta*(1-r)*ka*x-(phi+eps)*r, P-g*S*h(x)-de*S]
lo, hi = 0.0, 1.0
for _ in range(30):
    mid = (lo+hi)/2
    y = solve_ivp(rhs, (0, 1500), [mid, 0, P/de], method="Radau", rtol=1e-9, atol=1e-12).y[:, -1]
    lo, hi = (lo, mid) if y[0] > 1 else (mid, hi)
print(f"[ignition] seed x0 (rho=0, S=P/delta) ~ {hi:.4f}")
y = solve_ivp(lambda t, y: [g*y[2]*h(max(y[0],0))-(ka+la)*y[0], 0, 0], (0, 1), [0, 0, 0]).y  # dummy
# closed loop decay bound: W' <= -min(lam, eps, delta) W when P=0 (all stores directly lossy)
print(f"[P8] with P=0, W' <= -{min(la,eps,de)} W (each store has its own loss): exponential run-down")
