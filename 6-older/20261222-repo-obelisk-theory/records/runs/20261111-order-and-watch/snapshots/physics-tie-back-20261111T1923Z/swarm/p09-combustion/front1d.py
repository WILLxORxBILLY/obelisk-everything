"""p09 front1d: exact travelling front of the minimal burn model with loss, and a PDE check.

Model (one dimension along the burn, cross-section lumped; agent-written):
  du/dt   = D u_xx + Q k sigma chi - lam u        (u: released, mobile energy; lam: loss rate through the surface)
  dsig/dt = - k sigma chi                         (sigma: stored structure)
  chi     = 1 from the first moment u reaches the barrier u_star, else 0   ("once shifted past the barrier, it releases")
Scaled: D = k = u_star = 1.  Lambda = Q sigma0 / u_star (release over push), ell = lam / k (loss over release rate).
Exact front relation (derived in RESULT.md):  Lambda = G(c, ell) = (s/c) (1 + c (c + s)/2),  s = sqrt(c^2 + 4 ell),
c in units of sqrt(D k).  A front exists iff Lambda >= Gmin(ell).
Run: cd <this folder>; PYTHONDONTWRITEBYTECODE=1 <venv python> front1d.py
"""
import numpy as np
from scipy.optimize import minimize_scalar, brentq


def G(c, ell):
    s = np.sqrt(c * c + 4 * ell)
    return (s / c) * (1 + c * (c + s) / 2)


def Gmin(ell):
    if ell == 0:
        return 1.0, 0.0
    r = minimize_scalar(lambda lc: G(np.exp(lc), ell), bounds=(-12, 6), method="bounded",
                        options=dict(xatol=1e-12))
    return float(r.fun), float(np.exp(r.x))


def ell_q(Lam):
    """largest loss ratio at which a front still exists, for release ratio Lam > 1"""
    return brentq(lambda e: Gmin(e)[0] - Lam, 1e-12, Lam / 2 + 1e-9, xtol=1e-14)


def closed_speeds(Lam, ell):
    """closed form (RESULT.md): ell v^2 - (Lam-1-2ell) v + 2 = 0, c = sqrt(ell) v / sqrt(1+v)"""
    if ell == 0:
        return (np.sqrt(Lam - 1) if Lam > 1 else np.nan), np.nan
    a = Lam - 1 - 2 * ell
    disc = a * a - 8 * ell
    if disc < 0 or a <= 0:
        return np.nan, np.nan
    vs = [(a + np.sqrt(disc)) / (2 * ell), (a - np.sqrt(disc)) / (2 * ell)]
    return tuple(np.sqrt(ell) * v / np.sqrt(1 + v) for v in vs)


def fast_speed(Lam, ell):
    if ell == 0:
        return closed_speeds(Lam, ell)[0]
    g, cm = Gmin(ell)
    if Lam < g:
        return np.nan
    return brentq(lambda c: G(c, ell) - Lam, cm, 1e3)


def slow_speed(Lam, ell):
    if ell == 0:
        return np.nan
    g, cm = Gmin(ell)
    if Lam < g:
        return np.nan
    return brentq(lambda c: G(c, ell) - Lam, 1e-12, cm)


def pde_speed(Lam, ell, L=400.0, dx=0.05, T=None, x_ign=4.0):
    """explicit finite differences, no-flux ends; ignite x < x_ign. Returns measured speed or 0 if it dies."""
    n = int(L / dx)
    x = (np.arange(n) + 0.5) * dx
    u = np.zeros(n)
    sig = np.full(n, 1.0)
    Q = Lam  # sigma0 = 1
    lit = x < x_ign
    u[lit] = 1.0
    dt = 0.2 * dx * dx
    c0 = fast_speed(Lam, ell)
    if T is None:
        T = 0.6 * L / (c0 if np.isfinite(c0) and c0 > 0 else 1.0)
    t = 0.0
    rec = []
    nsteps = int(T / dt)
    for i in range(nsteps):
        lap = np.empty(n)
        lap[1:-1] = u[2:] - 2 * u[1:-1] + u[:-2]
        lap[0] = u[1] - u[0]
        lap[-1] = u[-2] - u[-1]
        rate = sig * lit
        u = u + dt * (lap / dx ** 2 + Q * rate - ell * u)
        sig = sig - dt * rate
        lit |= u >= 1.0
        t += dt
        if i % 200 == 0:
            front = x[lit].max() if lit.any() else 0.0
            rec.append((t, front))
    rec = np.array(rec)
    # speed from the last 40% of the record
    m = rec[:, 0] > 0.6 * rec[-1, 0]
    p = np.polyfit(rec[m, 0], rec[m, 1], 1)
    return p[0], rec[-1, 1]


if __name__ == "__main__":
    print("== Gmin(ell) and the lower bound Gmin >= 2 ell (+ check G increasing in ell) ==")
    for ell in [0.0, 1e-3, 0.01, 0.05, 0.1, 0.2, 0.5, 1.0, 2.0, 5.0]:
        g, cm = Gmin(ell)
        print(f"ell={ell:7.3f}  Gmin={g:10.5f}  c_at_min={cm:8.5f}  2*ell={2*ell:7.3f}  Gmin-2ell={g-2*ell:8.5f}")
    cs = np.logspace(-4, 3, 2000)
    ok = all(np.all(G(cs, e2) > G(cs, e1)) for e1, e2 in [(0.0, 1e-3), (0.1, 0.2), (1, 2)])
    print("G strictly increasing in ell on test grid:", ok)
    print("closed form Gmin = (1+sqrt(2 ell))^2, max abs deviation from numerical min:",
          max(abs(Gmin(e)[0] - (1 + np.sqrt(2 * e)) ** 2) for e in [1e-3, 0.01, 0.05, 0.1, 0.2, 0.5, 1, 2, 5]))
    print()
    print("== quench loss ratio ell_q(Lambda), front speed there, and lossless speed sqrt(Lambda-1) ==")
    for Lam in [1.2, 1.5, 2.0, 3.0, 5.0, 10.0, 20.0, 50.0]:
        eq = ell_q(Lam)
        cq = Gmin(eq)[1]
        print(f"Lambda={Lam:6.2f}  ell_q={eq:9.5f}  ell_q/Lambda={eq/Lam:7.4f}  c_at_quench={cq:8.5f}  "
              f"c_lossless={np.sqrt(Lam-1):8.5f}  ratio={cq/np.sqrt(Lam-1):6.4f}  "
              f"closed ell_q=(sqrtL-1)^2/2={(np.sqrt(Lam)-1)**2/2:9.5f}  closed c_q={np.sqrt(2*(np.sqrt(Lam)-1)/(np.sqrt(Lam)+1)):8.5f}")
    print()
    print("== closed-form speeds vs numerical root of G = Lambda ==")
    for Lam, ell in [(3.0, 0.1), (3.0, 0.25), (5.0, 0.5), (10.0, 2.0), (50.0, 10.0)]:
        cf, cs_ = closed_speeds(Lam, ell)
        print(f"Lambda={Lam} ell={ell}: closed fast={cf:.8f} numeric fast={fast_speed(Lam, ell):.8f}  "
              f"closed slow={cs_:.8f} numeric slow={slow_speed(Lam, ell):.8f}")
    print()
    print("== PDE check of the exact speed (D=k=u*=1), fast branch prediction vs measured ==")
    for Lam, ell in [(3.0, 0.0), (3.0, 0.1), (3.0, 0.3), (3.0, 0.5), (5.0, 0.5), (5.0, 1.0)]:
        cpred = fast_speed(Lam, ell)
        meas, front = pde_speed(Lam, ell)
        print(f"Lambda={Lam} ell={ell}: predicted fast c={cpred:.4f}  slow c={slow_speed(Lam, ell):.4f}  "
              f"PDE c={meas:.4f}  final front x={front:.1f}  ell_q={ell_q(Lam):.4f}")
    print()
    print("== PDE just above / below quench (Lambda=3) ==")
    eq = ell_q(3.0)
    for f in [0.9, 0.97, 1.03, 1.1]:
        meas, front = pde_speed(3.0, f * eq, L=300.0, T=300.0)
        print(f"ell = {f:.2f} ell_q = {f*eq:.4f}: PDE speed over late window={meas:.4f}, front at t=300: x={front:.1f}")
