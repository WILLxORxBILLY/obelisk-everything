"""p10 ignition.py: stirring lowers the barrier without crossing it, and the ignition threshold
for a concentrated push.  Agent-written, 2026-11-11.  Run:
  cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python ignition.py > ignition.out

Model A ("p09's kind", taken from p09-combustion/front1d.py, re-implemented here, not imported):
  du/dt   = D u_xx + Q k sigma chi - lam u + s(x)     (s: steady stirring input taken in at the surface)
  dsig/dt = - k sigma chi
  chi     = 1 from the first moment u reaches the barrier u_star, else 0
  Scaled D = k = u_star = 1;  Lambda = Q sigma0 / u_star; ell = lam / k.
Model B (smooth barrier, Semenov / Frank-Kamenetskii lumped heat balance):
  x' = delta e^x - x + s ;  a push raises x instantaneously by w.
"""
import numpy as np
from math import exp, log, sqrt
from scipy.special import lambertw
from scipy.optimize import brentq, minimize_scalar
from scipy.integrate import solve_ivp


# ---------------------------------------------------------------- model A
def run_A(push, Lam, ell, u0, dx=0.1, x_end=None, T=80.0, ustar=1.0, s=None, half=True):
    """push: array of the instantaneous deposit (amount per unit length) on the grid.
    u0: initial background (array or scalar); s: stirring source array (default lam*u0, steady).
    Returns True if a front reaches x_end (default: 75% of domain), else False."""
    n = push.size
    x = (np.arange(n) + 0.5) * dx
    if x_end is None:
        x_end = 0.75 * x[-1]
    u0 = np.broadcast_to(np.asarray(u0, float), (n,)).copy()
    if s is None:
        s = ell * u0
    u = u0 + push
    sig = np.ones(n)
    lit = u >= ustar
    dt = 0.2 * dx * dx
    nsteps = int(T / dt)
    if half:
        far = x >= x_end
    else:
        far = (x <= x[-1] - x_end) | (x >= x_end)
    for i in range(nsteps):
        lap = np.empty(n)
        lap[1:-1] = u[2:] - 2 * u[1:-1] + u[:-2]
        lap[0] = u[1] - u[0]
        lap[-1] = u[-2] - u[-1]
        rate = sig * lit
        u = u + dt * (lap / dx ** 2 + Lam * rate - ell * u + s)
        sig = sig - dt * rate
        lit |= u >= ustar
        if i % 250 == 0:
            if (lit & far).any():
                return True
            if (sig * lit).max() < 1e-4 and (u[~lit].max() if (~lit).any() else 0) < ustar - 1e-3:
                # no fuel left burning and nothing near the barrier: maximum principle => dead
                if i * dt > 5:
                    return False
    return bool((lit & far).any())


def critical_push(Lam, ell, f, width, L=40.0, dx=0.1, ustar=1.0, tol=2e-3):
    """smallest amount M (half-line, box [0,width)) that launches a front; background u0 = f*ustar."""
    n = int(L / dx)
    x = (np.arange(n) + 0.5) * dx
    box = (x < width).astype(float)
    box /= box.sum() * dx

    def ok(M):
        return run_A(M * box, Lam, ell, f * ustar, dx=dx, ustar=ustar)
    lo, hi = 0.0, 1.0
    while not ok(hi):
        lo = hi
        hi *= 2
        if hi > 1e4:
            return np.inf
    while hi - lo > tol * hi:
        mid = 0.5 * (lo + hi)
        if ok(mid):
            hi = mid
        else:
            lo = mid
    return hi


def G(c, ell):
    s = np.sqrt(c * c + 4 * ell)
    return (s / c) * (1 + c * (c + s) / 2)


def Gmin(ell):
    if ell == 0:
        return 1.0
    r = minimize_scalar(lambda lc: G(np.exp(lc), ell), bounds=(-12, 6), method="bounded",
                        options=dict(xatol=1e-12))
    return float(r.fun)


print("== A1. Exact equivalence: stirred model with barrier 1  ==  unstirred model with barrier 1-f ==")
n = 400; dx = 0.1
x = (np.arange(n) + 0.5) * dx
push = np.where(x < 1.0, 1.3, 0.0)
for f in [0.0, 0.3, 0.6]:
    # simulate both for a fixed time and compare v = u - u0 fields
    def evolve(u_init, s, ustar, T=10.0):
        u = u_init.copy(); sig = np.ones(n); lit = u >= ustar
        dt = 0.2 * dx * dx
        for _ in range(int(T / dt)):
            lap = np.empty(n); lap[1:-1] = u[2:] - 2 * u[1:-1] + u[:-2]
            lap[0] = u[1] - u[0]; lap[-1] = u[-2] - u[-1]
            rate = sig * lit
            u = u + dt * (lap / dx ** 2 + 3.0 * rate - 0.1 * u + s)
            sig = sig - dt * rate
            lit |= u >= ustar
        return u, sig
    uA, sA = evolve(f + push, 0.1 * f, 1.0)
    uB, sB = evolve(push.copy(), 0.0, 1.0 - f)
    print(f"f={f}: max |(u_stirred - f) - v_unstirred| = {np.abs(uA - f - uB).max():.2e}; "
          f"max |sigma difference| = {np.abs(sA - sB).max():.2e}")
print()

print("== A2. Burnability: a front exists iff Lambda/(1-f) >= Gmin(ell)  (p09's condition with the lowered barrier) ==")
for ell in [0.1, 0.3, 0.4, 0.5, 1.0]:
    g = Gmin(ell)
    fmin = max(0.0, 1 - 3.0 / g)
    print(f"Lambda=3, ell={ell}: Gmin={g:.4f}; unstirred burnable: {3.0 >= g}; "
          f"smallest stirring fraction f=u0/u* that makes it burnable: {fmin:.4f}")
print()

print("== A3. Critical push M*(f) for a concentrated push (box width 1, half-line), Lambda=3 ==")
print("   check of the scaling law M*(f) = (1-f) * m(Lambda/(1-f)) with m the unit-barrier critical push")
for ell in [0.1, 0.4]:
    for f in [0.0, 0.2, 0.4, 0.6, 0.8]:
        M = critical_push(3.0, ell, f, 1.0)
        Lam_eff = 3.0 / (1 - f)
        # unit barrier, unstirred, rescaled box: barrier 1, width 1, Lambda_eff
        m = critical_push(Lam_eff, ell, 0.0, 1.0)
        print(f"ell={ell} f={f}: M*={M:9.4f}   (1-f)*m(Lambda_eff={Lam_eff:5.2f})={(1-f)*m:9.4f}   "
              f"local floor (1-f)*width={1-f:5.3f}")
print()

print("== A4. Concentrated versus smeared push of the same amount (ell=0.1, Lambda=3): critical amount vs width ==")
for f in [0.0, 0.5]:
    row = []
    for w in [0.2, 0.5, 1, 2, 4, 8, 16]:
        M = critical_push(3.0, 0.1, f, w)
        row.append(f"w={w}:{M:.3f}")
    print(f"f={f}: " + "  ".join(row) + f"   (density floor (1-f)*w)")
print()

# ---------------------------------------------------------------- model B
print("== B1. Smooth barrier (Semenov/Frank-Kamenetskii): x' = delta e^x - x + s ==")


def states(delta, s):
    z = -delta * exp(s)
    if z < -exp(-1):
        return None
    w0 = lambertw(z, 0).real; wm = lambertw(z, -1).real
    return s - w0, s - wm   # cold stable x_c, unstable x_u


def U(x, delta, s):
    return -(delta * np.exp(x) - x * x / 2 + s * x)


delta = 0.1
s_c = log(1 / delta) - 1
print(f"delta={delta}: stirring at which the cold state vanishes s_c = ln(1/delta) - 1 = {s_c:.6f}")
print("  s | x_cold | x_unstable | w*(s)=x_u-x_c | 2 sqrt(2(s_c-s)) | barrier dU | (4 sqrt2/3)(s_c-s)^1.5 | ODE check")


def ignites(w, delta, s, xc):
    def ev(t, y):
        return y[0] - (xc + 20)
    ev.terminal = True
    sol = solve_ivp(lambda t, y: [delta * exp(min(y[0], 50)) - y[0] + s], (0, 400), [xc + w],
                    events=ev, rtol=1e-11, atol=1e-12)
    return sol.status == 1


for s in [0.0, 0.5, 1.0, 1.2, s_c - 0.01, s_c - 0.0001]:
    xc, xu = states(delta, s)
    w = xu - xc
    dU = U(xu, delta, s) - U(xc, delta, s)
    eps = s_c - s
    lo, hi = 0.0, w + 5
    for _ in range(50):
        mid = 0.5 * (lo + hi)
        if ignites(mid, delta, s, xc):
            hi = mid
        else:
            lo = mid
    print(f"  {s:8.5f} | {xc:7.4f} | {xu:7.4f} | {w:8.5f} | {2*sqrt(2*eps):8.5f} | {dU:10.3e} | "
          f"{4*sqrt(2)/3*eps**1.5:10.3e} | ODE threshold {hi:8.5f}")
print("  fitted exponents near the fold (s_c - s from 1e-2 to 1e-6):")
eps = np.logspace(-6, -2, 9)
ws = []; dUs = []
for e_ in eps:
    xc, xu = states(delta, s_c - e_)
    ws.append(xu - xc); dUs.append(U(xu, delta, s_c - e_) - U(xc, delta, s_c - e_))
print(f"   w* ~ (s_c-s)^{np.polyfit(np.log(eps), np.log(ws), 1)[0]:.4f};  dU ~ (s_c-s)^{np.polyfit(np.log(eps), np.log(dUs), 1)[0]:.4f}")
print(f"   classic Semenov check: unstirred critical delta = 1/e = {exp(-1):.6f}; s_c(1/e) = {log(exp(1)) - 1:.2e}")
print()

# ---------------------------------------------------------------- composite: far place stirs, near place pushes
print("== C. Composite on one strip (model A, Lambda=3, ell=0.1, rho=0): far place d=64 stirs, near place d=2 pushes ==")
import importlib.util, os
spec = importlib.util.spec_from_file_location("work_mod_core", os.path.join(os.path.dirname(os.path.abspath(__file__)), "walkcore.py"))
wc = importlib.util.module_from_spec(spec); spec.loader.exec_module(wc)
a = 0.1
Pf = sum(wc.joint(64, a)); Pn = sum(wc.joint(2, a))
cell = 1.0                      # one surface cell = one interior length unit
dx = 0.1; per = int(cell / dx)
ncell = 120
n = ncell * per
# far strip occupies cells 28..92, near strip (3 cells) at the far strip's middle
far_start = 28; near_start = far_start + 32 - 1
s_cell = np.zeros(ncell); s_cell[far_start:far_start + 65] = Pf
p_cell = np.zeros(ncell); p_cell[near_start:near_start + 3] = Pn
s_unit = np.repeat(s_cell, per) / cell       # per unit emission rate, amount per unit length per time
p_unit = np.repeat(p_cell, per) / cell       # per unit burst, amount per unit length
# steady background: D u'' - ell u + e_f s = 0 (no-flux ends)
ell = 0.1
Lmat = np.zeros((n, n))
idx = np.arange(n)
Lmat[idx, idx] = -2.0; Lmat[idx[:-1], idx[:-1] + 1] = 1.0; Lmat[idx[1:], idx[1:] - 1] = 1.0
Lmat[0, 0] = -1.0; Lmat[-1, -1] = -1.0
Amat = Lmat / dx ** 2 - ell * np.eye(n)
u_per_ef = np.linalg.solve(Amat, -s_unit)
ef_crit = 1.0 / u_per_ef.max()
print(f"steady background per unit far emission rate: max = {u_per_ef.max():.5f}; "
      f"far emission rate at which stirring ALONE reaches the barrier: e_f,crit = {ef_crit:.3f}")
print(f"(for comparison: the far place's peak per-cell arrival share is {Pf.max():.5f}; near place's {Pn.max():.4f})")
print("  e_f/e_f,crit | u0 max | critical near burst e_n* | e_n*/e_n*(0)")
base = None
for frac in [0.0, 0.25, 0.5, 0.75, 0.9]:
    ef = frac * ef_crit
    u0 = ef * u_per_ef
    s_src = ef * s_unit

    def ok(M):
        return run_A(M * p_unit, 3.0, ell, u0, dx=dx, s=s_src, half=False, x_end=n * dx - 15.0, T=60.0)
    lo, hi = 0.0, 1.0
    while not ok(hi):
        lo = hi; hi *= 2
    while hi - lo > 2e-3 * hi:
        mid = 0.5 * (lo + hi)
        if ok(mid):
            hi = mid
        else:
            lo = mid
    if base is None:
        base = hi
    print(f"  {frac:5.2f} | {u0.max():.4f} | {hi:9.4f} | {hi/base:.4f}")
