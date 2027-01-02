# tracker #179. Agent-written (alpha-trion for session e13cf057, 2026-11-12). Float checks of the
# encoding only (C-049's worked example: uptake 1, loss 3/4, gain 3). Statement 6 of the brief:
# how the fate of a mixed start depends on the rate tau of the place against the patch.
# State (share rho, sending e). Fourth-order steps; step size scaled with tau.
import math

def f(rho, e, tau):
    b = rho * e
    return ((1 - rho) * e - 0.75 * rho, tau * (3 * b / (1 + b) - e))

def fate(rho, e, tau, T=None):
    h = min(0.01, 0.05 / max(tau, 1e-9))
    if T is None:
        T = 60.0 + 60.0 / tau
    t = 0.0
    while t < T:
        k1 = f(rho, e, tau); k2 = f(rho + h/2*k1[0], e + h/2*k1[1], tau)
        k3 = f(rho + h/2*k2[0], e + h/2*k2[1], tau); k4 = f(rho + h*k3[0], e + h*k3[1], tau)
        rho += h/6*(k1[0] + 2*k2[0] + 2*k3[0] + k4[0]); e += h/6*(k1[1] + 2*k2[1] + 2*k3[1] + k4[1]); t += h
        if e > 1.2 and rho > 0.6: return "L"
        if e < 0.05 and rho < 0.05: return "S"
    return "L" if abs(e - 1.5) < 0.3 else ("S" if e < 0.2 else "?")

taus = [0.05, 0.1, 0.2, 0.5, 1.0, 2.0, 5.0, 10.0, 20.0]
print("taus:", taus)
print("Quarter A (share above 2/5, sending below 1/2): fate string over increasing tau; claim: S...SL...L (switch at most once, S to L)")
okA = True
for rho0 in (0.45, 0.6, 0.75, 0.9, 1.0):
    for e0 in (0.05, 0.15, 0.3, 0.45):
        st = "".join(fate(rho0, e0, t) for t in taus)
        mono = ("LS" not in st) and ("?" not in st)
        okA &= mono
        print(f"  ({rho0}, {e0}): {st}{'' if mono else '  <-- not monotone'}")
print("Quarter A monotone in tau on this grid:", okA)
print("Quarter B (share below 2/5, sending above 1/2): claim: L...LS...S as tau increases")
okB = True
for rho0 in (0.0, 0.1, 0.2, 0.3, 0.38):
    for e0 in (0.55, 0.8, 1.2, 2.0, 3.0):
        st = "".join(fate(rho0, e0, t) for t in taus)
        mono = ("SL" not in st) and ("?" not in st)
        okB &= mono
        print(f"  ({rho0}, {e0}): {st}{'' if mono else '  <-- not monotone'}")
print("Quarter B monotone in tau on this grid:", okB)
print("Slow place (tau = 0.01): fate of starts on a grid; claim: decided by sending alone (lit iff e0 > 1/2)")
bad = 0
for rho0 in (0.05, 0.3, 0.6, 0.95):
    row = []
    for e0 in (0.3, 0.45, 0.55, 0.7):
        fz = fate(rho0, e0, 0.01); row.append(fz)
        bad += (fz == "L") != (e0 > 0.5)
    print(f"  share {rho0}: sendings 0.3,0.45,0.55,0.7 -> {''.join(row)}")
print("  mismatches with 'lit iff sending > 1/2':", bad)
print("Fast place (tau = 100): claim: decided by store alone (lit iff rho0 > 2/5, for e0 > 0)")
bad = 0
for e0 in (0.1, 0.4, 0.8, 2.5):
    row = []
    for rho0 in (0.3, 0.37, 0.43, 0.6):
        fz = fate(rho0, e0, 100.0); row.append(fz)
        bad += (fz == "L") != (rho0 > 0.4)
    print(f"  sending {e0}: shares 0.3,0.37,0.43,0.6 -> {''.join(row)}")
print("  mismatches with 'lit iff share > 2/5':", bad)
print("The one mismatch above, (share 0.37, sending 2.5), at faster rates:")
for tau in (100.0, 300.0, 1000.0, 3000.0):
    print(f"  tau={tau}: {fate(0.37, 2.5, tau, T=60.0)}")
