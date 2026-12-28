"""Lumped (one band, one place) version of the loop, to see what kinds of behaviour each split law allows. Scratch; mine.
   de/dt = rho (gam b/(1+b) - e),  b = R e;   dQ/dt = lam (mu (1-R) e - Q);   R = split(Q, e)."""
import math, sys
def split(law, Q, e):
    if law == 0: return min(1.0, max(0.0, Q))
    if law == 1: return min(1.0, max(0.0, 1.0 - Q))
    if law == 2: return Q/(Q+e) if Q+e > 1e-300 else 0.5
    if law == 3: return e/(Q+e) if Q+e > 1e-300 else 0.5
    if law == 4: return abs(Q-e)/(Q+e) if Q+e > 1e-300 else 0.0
def run(law, gam, mu, rho, lam, e, Q, T=4000.0, dt=0.002):
    n = int(T/dt); lo = hi = None; tail = int(0.25*n); hist = []
    for k in range(n):
        def f(e, Q):
            R = split(law, Q, e); b = R*e
            return rho*(gam*b/(1+b) - e), lam*(mu*(1-R)*e - Q)
        k1 = f(e, Q); k2 = f(e + 0.5*dt*k1[0], Q + 0.5*dt*k1[1]); k3 = f(e + 0.5*dt*k2[0], Q + 0.5*dt*k2[1]); k4 = f(e + dt*k3[0], Q + dt*k3[1])
        e += dt*(k1[0] + 2*k2[0] + 2*k3[0] + k4[0])/6; Q += dt*(k1[1] + 2*k2[1] + 2*k3[1] + k4[1])/6
        e = max(e, 1e-300); Q = max(Q, 0.0)
        if k >= n - tail:
            lo = e if lo is None else min(lo, e); hi = e if hi is None else max(hi, e)
    return e, Q, lo, hi
names = {0: "A+", 1: "A-", 2: "C+", 3: "C-", 4: "|c|"}
mu = float(sys.argv[1]) if len(sys.argv) > 1 else 1.5
for law in (3, 4, 1, 2, 0):
    for rho, lam in ((1.0, 0.75), (10.0, 0.75), (0.1, 0.75), (1.0, 0.0075)):
        row = []
        for gam in (1.2, 1.4, 1.55, 1.7, 1.9, 2.2, 3.0, 4.0, 6.0):
            best = None
            for (e0, Q0) in ((gam, 0.01), (0.01, 0.01), (gam, 5.0), (0.01, 5.0)):
                e, Q, lo, hi = run(law, gam, mu, rho, lam, e0, Q0, T=3000.0 if lam > 0.01 else 30000.0, dt=0.004 if lam > 0.01 else 0.02)
                tag = "dead" if hi < 1e-6 else ("SWING %.3g..%.3g" % (lo, hi) if (hi - lo) > 1e-4*max(hi, 1e-12) else "%.3f" % e)
                row.append(tag)
            print(f"{names[law]} mu={mu} rho={rho} lam={lam} gain {gam}: " + " | ".join(row), flush=True)
