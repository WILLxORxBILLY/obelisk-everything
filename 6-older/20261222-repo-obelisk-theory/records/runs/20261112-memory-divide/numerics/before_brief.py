# tracker #179. Agent-written (session e13cf057, 2026-11-12). The check run before the brief was written.
# Cheap test: the worked memory example (C-049: kappa=1, lam=3/4, gamma=3). Mixed starts; the divide.
def f(rho, e, tau):
    b = rho * e
    return ((1 - rho) * e - 0.75 * rho, tau * (3 * b / (1 + b) - e))
def run(rho, e, tau, T=400.0, h=0.01):
    signs = []
    t = 0.0
    while t < T:
        k1 = f(rho, e, tau); k2 = f(rho + h/2*k1[0], e + h/2*k1[1], tau)
        k3 = f(rho + h/2*k2[0], e + h/2*k2[1], tau); k4 = f(rho + h*k3[0], e + h*k3[1], tau)
        rho += h/6*(k1[0] + 2*k2[0] + 2*k3[0] + k4[0]); e += h/6*(k1[1] + 2*k2[1] + 2*k3[1] + k4[1]); t += h
        s = (k1[0] > 0, k1[1] > 0)
        if not signs or signs[-1] != s: signs.append(s)
    return rho, e, signs
def fate(rho, e):
    return "lit" if abs(e - 1.5) < 1e-3 else ("silent" if abs(e) < 1e-3 else f"neither (rho={rho:.4f}, e={e:.4f})")
print("Mixed starts at three rates (share, sending) -> fate; number of changes in the sign pattern of the two rates")
for tau in (0.2, 1.0, 5.0):
    out = []
    for (r0, e0) in ((0.9, 0.1), (0.9, 0.3), (0.6, 0.45), (0.1, 0.9), (0.1, 2.5), (0.3, 0.6), (0.05, 0.55)):
        r, e, signs = run(r0, e0, tau); out.append(f"({r0}, {e0}): {fate(r, e)}, {len(signs) - 1}")
    print(f" tau={tau}: " + "; ".join(out))
print("An increasing path inside one mixed quarter (share above 2/5, sending below 1/2): P(s) = (0.6 + 0.3 s, 0.05 + 0.44 s)")
P = lambda s: (0.6 + 0.3 * s, 0.05 + 0.44 * s)
for tau in (0.2, 1.0, 5.0):
    fates = []
    for i in range(41):
        r, e, _ = run(*P(i / 40), tau, T=300.0); fates.append("L" if abs(e - 1.5) < 0.5 else "S")
    line = "".join(fates)
    if "S" in line and "L" in line:
        lo, hi = 0.0, 1.0
        for _ in range(48):
            m = (lo + hi) / 2; r, e, _ = run(*P(m), tau, T=300.0)
            if abs(e - 1.5) < 0.5: hi = m
            else: lo = m
        r, e, signs = run(*P(lo), tau, T=25.0)
        print(f" tau={tau}: fates {line}; one switch at s={lo:.10f}; the run from the switching start is at ({r:.4f}, {e:.4f}) at time 25 (middle state 0.4, 0.5)")
    else:
        print(f" tau={tau}: fates {line} (no switch on this path)")
print("The other mixed quarter (share below 2/5, sending above 1/2): Q(s) = (0.02 + 0.36 s, 0.52 + 2.4 s)")
Q = lambda s: (0.02 + 0.36 * s, 0.52 + 2.4 * s)
for tau in (0.2, 1.0, 5.0, 25.0):
    fates = []
    for i in range(41):
        r, e, _ = run(*Q(i / 40), tau, T=300.0, h=0.005); fates.append("L" if abs(e - 1.5) < 0.5 else "S")
    print(f" tau={tau}: fates {''.join(fates)}")
