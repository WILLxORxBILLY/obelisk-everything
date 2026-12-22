#!/usr/bin/env python3
"""Track 4, Part B (revised after review, 2026-11-14): collective memory from memoryless places.

Candidate mathematics only. Studies someone else's published density law of the
sociohydrodynamic type (one and two species of AMOUNTS at fixed places; Will has
objected to amounts filling places as a model of his theory, so this is studied
as someone else's model, not as his), a memoryless lattice model of hopping
"movers" (the paper's "agents"; not the approved text's agents), and a bistable
gap-junction tissue (one voltage value at each tissue site).  None of this is a
model of the cone and nothing here is adopted theory.

Run:  /Users/will/Developer/obelisk/package/.venv/bin/python -B track4_partB_memory.py
Deterministic (fixed seeds).  Standard library + numpy + scipy only.
"""
import os
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import time
import warnings
from math import gcd
import random
from fractions import Fraction
from itertools import combinations, permutations

import numpy as np

T0 = time.time()
RESULTS = []


def check(cid, what, ok, nums):
    RESULTS.append(bool(ok))
    print(f"[{cid}] {what}: {'PASS' if ok else 'FAIL'} ({nums})", flush=True)


def neg(cid, what, confirmed, nums):
    RESULTS.append(bool(confirmed))
    print(f"[{cid}-NEG] {what}: {'CONFIRMED' if confirmed else 'NOT CONFIRMED'} ({nums})",
          flush=True)


# ---------------------------------------------------------------------------
# H1  one species on a periodic line of fixed places
#     phi_t = -d/dx[M pi_x] + T phi_xx - Gamma d/dx[M phi_xxx],  M = phi(1-phi)
#     written in gradient form  J = -M d/dx mu,
#     mu = T ln(phi/(1-phi)) - pi(phi) - Gamma phi_xx,  pi = kappa phi + nu phi^2
# ---------------------------------------------------------------------------

def lap(u, h):
    return (np.roll(u, -1, -1) - 2 * u + np.roll(u, 1, -1)) / h ** 2


def mu1(phi, h, T, kap, nu, Gam):
    return T * np.log(phi / (1 - phi)) - (kap * phi + nu * phi ** 2) - Gam * lap(phi, h)


def rhs1(phi, h, T, kap, nu, Gam):
    mu = mu1(phi, h, T, kap, nu, Gam)
    pb = 0.5 * (phi + np.roll(phi, -1, -1))
    Mh = pb * (1 - pb)
    J = -Mh * (np.roll(mu, -1, -1) - mu) / h          # flux at i+1/2
    return -(J - np.roll(J, 1, -1)) / h


def F1(phi, h, T, kap, nu, Gam):
    f = T * (phi * np.log(phi) + (1 - phi) * np.log(1 - phi)) - kap * phi ** 2 / 2 - nu * phi ** 3 / 3
    g = 0.5 * Gam * ((np.roll(phi, -1, -1) - phi) / h) ** 2
    return h * np.sum(f + g, axis=-1)


def rk4(fun, y, dt, nsteps, *args):
    for _ in range(nsteps):
        k1 = fun(y, *args)
        k2 = fun(y + 0.5 * dt * k1, *args)
        k3 = fun(y + 0.5 * dt * k2, *args)
        k4 = fun(y + dt * k3, *args)
        y = y + dt / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
    return y


def sigma_cont(k, phi0, T, kap, nu, Gam):
    m = phi0 * (1 - phi0)
    ke = kap + 2 * nu * phi0
    return (m * ke - T) * k ** 2 - Gam * m * k ** 4


def sigma_disc(k, h, phi0, T, kap, nu, Gam):
    m = phi0 * (1 - phi0)
    ke = kap + 2 * nu * phi0
    lam = 4 / h ** 2 * np.sin(k * h / 2) ** 2
    return (m * ke - T) * lam - Gam * m * lam ** 2


def measured_growth(N, L, phi0, T, kap, nu, Gam, mode, dt, tend, amp=1e-7):
    h = L / N
    x = np.arange(N) * h
    phi = phi0 + amp * np.cos(2 * np.pi * mode * x / L)
    a0 = np.abs(np.fft.rfft(phi)[mode])
    n = int(round(tend / dt))
    phi = rk4(rhs1, phi, dt, n, h, T, kap, nu, Gam)
    a1 = np.abs(np.fft.rfft(phi)[mode])
    return np.log(a1 / a0) / (n * dt)


print("== H1: linear growth of a ripple, threshold, conservation, free energy ==")
T, Gam = 1.0, 1.0
L = 20.0
# (a) discrete growth rate vs discrete formula; RK4 time order
phi0, kap, nu = 0.3, 5.5, 0.0
N = 32
k1 = 2 * np.pi * 1 / L
sd = sigma_disc(k1, L / N, phi0, T, kap, nu, Gam)
g_dt = measured_growth(N, L, phi0, T, kap, nu, Gam, 1, 0.02, 20.0)
g_dt2 = measured_growth(N, L, phi0, T, kap, nu, Gam, 1, 0.01, 20.0)
check("H1-1", "measured growth of mode 1 equals the discrete-scheme formula (phi0=0.3,kappa=5.5)",
      abs(g_dt2 - sd) < 1e-6 * max(1, abs(sd)) + 1e-8,
      f"measured={g_dt2:.10f}, formula={sd:.10f}, |diff|={abs(g_dt2-sd):.2e}, tol=1e-6 rel (amplitude 1e-7 so nonlinear error ~1e-7)")
# several modes including a decaying one and nu != 0
errs = []
for (mode, kk, nn) in [(2, 5.5, 0.0), (3, 5.5, 0.0), (6, 5.5, 0.0), (1, 3.0, 1.5), (2, 4.0, 1.5)]:
    sf = sigma_disc(2 * np.pi * mode / L, L / N, phi0, T, kk, nn, Gam)
    gm = measured_growth(N, L, phi0, T, kk, nn, Gam, mode, 0.005, min(10.0, 2.0 / abs(sf)))
    errs.append((mode, kk, nn, gm, sf))
ok = all(abs(e[3] - e[4]) < 1e-5 * max(1, abs(e[4])) + 1e-7 for e in errs)
check("H1-2", "growth rates of five further ripples (growing and decaying, nu=0 and nu=1.5) match the formula",
      ok, "; ".join(f"m{e[0]},k{e[1]},nu{e[2]}: {e[3]:.6f} vs {e[4]:.6f}" for e in errs) + ", tol 1e-5 rel")
# (b) discrete -> continuum formula converges at second order in h
errsh = []
for NN in (32, 64, 128):
    errsh.append(abs(sigma_disc(2 * np.pi * 3 / L, L / NN, phi0, T, kap, nu, Gam)
                     - sigma_cont(2 * np.pi * 3 / L, phi0, T, kap, nu, Gam)))
r1, r2 = errsh[0] / errsh[1], errsh[1] / errsh[2]
check("H1-3", "formula comparison (not a measurement): the scheme's growth-rate formula tends to the continuum formula at order h^2 (mode 3)",
      3.7 < r1 < 4.3 and 3.7 < r2 < 4.3,
      f"errors N=32,64,128: {errsh[0]:.3e},{errsh[1]:.3e},{errsh[2]:.3e}; ratios {r1:.3f},{r2:.3f} (expect 4)")
# (c) RK4 time order: error of the nonlinear state at fixed t vs dt
h = L / 32
x = np.arange(32) * h
phiI = 0.3 + 0.05 * np.cos(2 * np.pi * x / L) + 0.03 * np.sin(4 * np.pi * x / L)
ref = rk4(rhs1, phiI, 0.0025, 8000, h, T, 7.0, 0.0, Gam)
e1 = np.max(np.abs(rk4(rhs1, phiI, 0.04, 500, h, T, 7.0, 0.0, Gam) - ref))
e2 = np.max(np.abs(rk4(rhs1, phiI, 0.02, 1000, h, T, 7.0, 0.0, Gam) - ref))
check("H1-4", "RK4 time stepping is fourth order on the nonlinear flow (kappa=7, t=20, reference dt=0.0025)",
      12 < e1 / e2 < 20, f"err dt=0.04: {e1:.3e}, dt=0.02: {e2:.3e}, ratio {e1/e2:.2f} (expect 16)")
# (d) threshold: sign change of sigma at long wavelength exactly at m*kappa = T
m0 = phi0 * (1 - phi0)
kc = T / m0
kvals = np.array([kc - 0.05, kc + 0.05])
small_k = 2 * np.pi / 2000.0
s_lo = measured_growth(64, 2000.0, phi0, T, kvals[0], 0.0, Gam, 1, 0.5, 20000.0)
s_hi = measured_growth(64, 2000.0, phi0, T, kvals[1], 0.0, Gam, 1, 0.5, 20000.0)
check("H1-5", "long-wave limit only (box L=2000): the longest ripple decays just below and grows just above m*kappa=T (kappa_c=T/(phi0(1-phi0))=4.7619)",
      s_lo < 0 < s_hi, f"sigma(kappa_c-0.05)={s_lo:.3e}, sigma(kappa_c+0.05)={s_hi:.3e}, L=2000")
# (e) conservation and free-energy descent along a nonlinear run
phi = phiI.copy()
Fs = [F1(phi, h, T, 5.5, 0.0, Gam)]
tot0 = phi.sum()
maxdev = 0.0
for _ in range(400):
    phi = rk4(rhs1, phi, 0.02, 10, h, T, 5.5, 0.0, Gam)
    Fs.append(F1(phi, h, T, 5.5, 0.0, Gam))
    maxdev = max(maxdev, abs(phi.sum() - tot0))
dF = np.diff(Fs)
check("H1-6", "total amount conserved along a nonlinear run (telescoping fluxes)",
      maxdev < 1e-12, f"max |sum(phi)-sum(phi0)| = {maxdev:.2e} over t=80, tol 1e-12")
check("H1-7", "discrete free energy F = h*sum[T(phi ln phi+(1-phi)ln(1-phi)) - kappa phi^2/2 + Gamma/2 (Dphi)^2] never increases",
      dF.max() < 1e-13, f"max step change {dF.max():.2e}, total drop {Fs[0]-Fs[-1]:.4e}, tol 1e-13")
# (f) dF/dt = -h sum M (D mu)^2 (dissipation identity), compared independently
phi = phiI.copy()
mu = mu1(phi, h, T, 5.5, 0.0, Gam)
pb = 0.5 * (phi + np.roll(phi, -1))
diss = -h * np.sum(pb * (1 - pb) * ((np.roll(mu, -1) - mu) / h) ** 2)
eps = 1e-4
num = (F1(rk4(rhs1, phi, eps, 1, h, T, 5.5, 0.0, Gam), h, T, 5.5, 0.0, Gam)
       - F1(rk4(rhs1, phi, -eps, 1, h, T, 5.5, 0.0, Gam), h, T, 5.5, 0.0, Gam)) / (2 * eps)
check("H1-8", "dissipation identity dF/dt = -h sum M_{i+1/2} (Dmu)^2",
      abs(num - diss) < 1e-6 * abs(diss), f"finite-difference dF/dt={num:.10e}, identity={diss:.10e}")
# (g) finite-box onset, MEASURED on the scheme: the exact linearisation of rhs1 at the level state (complex step,
#     no formula used) applied to the box's first ripple; bisection on the sign of its rate.
def scheme_rate(kap, N, Lx, mode=1):
    hh = Lx / N
    v = np.cos(2 * np.pi * mode * np.arange(N) * hh / Lx)
    Jv = np.imag(rhs1(0.3 + 1e-30j * v, hh, T, kap, 0.0, Gam)) / 1e-30
    return (v @ Jv) / (v @ v)


def measured_onset(N, Lx, lo=4.5, hi=6.0):
    for _ in range(70):
        mid = 0.5 * (lo + hi)
        if scheme_rate(mid, N, Lx) < 0:
            lo = mid
        else:
            hi = mid
    return 0.5 * (lo + hi)


ons = measured_onset(32, 20.0)
lam1 = 4 / (20.0 / 32) ** 2 * np.sin(np.pi / 32) ** 2
pred_scheme = T / m0 + Gam * lam1
pred_cont = T / m0 + Gam * (2 * np.pi / 20.0) ** 2
check("H1-9", "finite box L=20, N=32: the measured onset of the first ripple is T/m + Gamma lam_k1 (scheme), not the long-wave T/m and not the continuum T/m + Gamma (2pi/L)^2",
      abs(ons - pred_scheme) < 1e-8 and abs(ons - pred_cont) > 1e-4 and abs(ons - T / m0) > 0.05,
      f"measured {ons:.9f}; scheme formula {pred_scheme:.9f}; continuum {pred_cont:.9f}; long-wave {T/m0:.6f}; tol 1e-8")

# ---------------------------------------------------------------------------
# H2  hysteresis from memoryless places
# ---------------------------------------------------------------------------
print("== H2: hysteresis loop, its window, and where the memory is ==")
tH2 = time.time()
NS, LS, P0 = 32, 20.0, 0.3
hS = LS / NS
xS = np.arange(NS) * hS


def kappa_s(n, N=NS, Lx=LS):
    """kappa at which the level state's n-th ripple stops decaying (exact for the scheme)."""
    hh = Lx / N
    lam = 4 / hh ** 2 * np.sin(np.pi * n / N) ** 2
    return T / (P0 * (1 - P0)) + Gam * lam


def lap_matrix(N, h):
    Lm = np.eye(N, k=1) + np.eye(N, k=-1) - 2 * np.eye(N)
    Lm[0, -1] = Lm[-1, 0] = 1
    return Lm / h ** 2


def Gfun(z, N, h, nd, Lm, Dm):
    phi, mu0, s, kap = z[:N], z[N], z[N + 1], z[N + 2]
    G = T * np.log(phi / (1 - phi)) - kap * phi - Gam * (Lm @ phi) - mu0 + s * (Dm @ phi)
    i = np.arange(N)
    return np.concatenate([G, [phi.mean() - P0, np.sum(phi * np.sin(2 * np.pi * nd * i / N))]])


def Gjac(z, N, h, nd, Lm, Dm):
    phi, s, kap = z[:N], z[N + 1], z[N + 2]
    Jm = np.zeros((N + 2, N + 3))
    Jm[:N, :N] = np.diag(T / (phi * (1 - phi)) - kap) - Gam * Lm + s * Dm
    Jm[:N, N] = -1
    Jm[:N, N + 1] = Dm @ phi
    Jm[:N, N + 2] = -phi
    Jm[N, :N] = 1.0 / N
    Jm[N + 1, :N] = np.sin(2 * np.pi * nd * np.arange(N) / N)
    return Jm


def seed_profile(N, Lx, nd, a=0.1, b=0.75):
    h = Lx / N
    x = np.arange(N) * h
    per = Lx / nd
    d = np.abs(((x - per / 2) % per) - per / 2)        # distance to nearest domain centre (centres at 0, per, ...)
    w = per * (P0 - a) / (b - a)
    phi = a + (b - a) * 0.5 * (np.tanh((w / 2 - d) / 1.0) + 1)
    return phi - phi.mean() + P0


def newton_fixed(phi, kap, N, Lx, nd):
    h = Lx / N
    Lm = lap_matrix(N, h)
    Dm = (np.eye(N, k=1) - np.eye(N, k=-1))
    Dm[0, -1], Dm[-1, 0] = -1, 1
    Dm = Dm / (2 * h)
    # centre the seed so that the pinning equation holds
    z = np.concatenate([phi, [np.mean(T * np.log(phi / (1 - phi)) - kap * phi), 0.0, kap]])
    for it in range(100):
        G = Gfun(z, N, h, nd, Lm, Dm)
        Jm = Gjac(z, N, h, nd, Lm, Dm)
        dz = np.linalg.solve(Jm[:, :N + 2], -G)
        lam_ = 1.0
        while np.any(z[:N] + lam_ * dz[:N] <= 0) or np.any(z[:N] + lam_ * dz[:N] >= 1):
            lam_ /= 2
        z[:N + 2] += lam_ * dz
        if np.max(np.abs(dz)) < 1e-13:
            break
    return z, Lm, Dm


def continuation(N, Lx, nd, kap_start, ds=0.02, maxit=6000):
    h = Lx / N
    z, Lm, Dm = newton_fixed(seed_profile(N, Lx, nd), kap_start, N, Lx, nd)
    Jm = Gjac(z, N, h, nd, Lm, Dm)
    tz = np.linalg.solve(Jm[:, :N + 2], -Jm[:, N + 2])
    tan = np.concatenate([tz, [1.0]])
    tan = -tan / np.linalg.norm(tan)             # start towards smaller kappa
    branch = [(z[N + 2], np.sqrt(np.mean((z[:N] - P0) ** 2)))]
    z0 = z.copy()
    for _ in range(maxit):
        zp = z + ds * tan
        for _ in range(30):
            G = Gfun(zp, N, h, nd, Lm, Dm)
            Jm = Gjac(zp, N, h, nd, Lm, Dm)
            dz = np.linalg.solve(np.vstack([Jm, tan]), -np.concatenate([G, [tan @ (zp - z) - ds]]))
            zp += dz
            if np.max(np.abs(dz)) < 1e-12:
                break
        Jm = Gjac(zp, N, h, nd, Lm, Dm)
        tn = np.linalg.solve(np.vstack([Jm, tan]), np.concatenate([np.zeros(N + 2), [1.0]]))
        z, tan = zp, tn / np.linalg.norm(tn)
        amp = np.sqrt(np.mean((z[:N] - P0) ** 2))
        branch.append((z[N + 2], amp))
        if amp < 2e-3 or z[N + 2] > 9:
            break
    return np.array(branch), z0


def jac_flow(phi, kap, h):
    N = len(phi)
    J = np.zeros((N, N))
    e = 1e-7
    for j in range(N):
        d = np.zeros(N); d[j] = e
        J[:, j] = (rhs1(phi + d, h, T, kap, 0.0, Gam) - rhs1(phi - d, h, T, kap, 0.0, Gam)) / (2 * e)
    return J


folds = {}
for nd in (1, 2):
    br, z0 = continuation(NS, LS, nd, 5.5)
    folds[nd] = (br[:, 0].min(), br[-1, 0], br[-1, 1], br)
    print(f"   branch with {nd} dense domain(s): fold kappa_d={folds[nd][0]:.5f}; branch ends at kappa={folds[nd][1]:.5f} "
          f"(amplitude {folds[nd][2]:.1e}); kappa_s for ripple {nd} = {kappa_s(nd):.5f}")
kd1, ks1 = folds[1][0], kappa_s(1)
check("H2-1", "one-domain branch folds at kappa_d below kappa_s, where the level state loses stability: a non-empty window of two resting states",
      kd1 < ks1 - 0.05, f"kappa_d={kd1:.5f}, kappa_s={ks1:.5f}, window width {ks1-kd1:.4f} (N={NS}, L={LS}, phi0={P0})")
def branch_end_extrapolated(br):
    """kappa on the branch near the level state goes like kappa_end + c amp^2; extrapolate the last two points to amp 0."""
    (ka, aa), (kb, ab) = br[-2], br[-1]
    return kb - (ka - kb) / (aa ** 2 - ab ** 2) * ab ** 2


ends = {n: branch_end_extrapolated(folds[n][3]) for n in (1, 2)}
check("H2-2", "each branch, continued past its fold, ends on the level state exactly where the matching ripple goes unstable (end extrapolated to amplitude 0)",
      all(abs(ends[n] - kappa_s(n)) < 1e-5 and folds[n][2] < 3e-3 for n in (1, 2)),
      "; ".join(f"n={n}: last point {folds[n][1]:.5f}, extrapolated end {ends[n]:.7f} vs kappa_s {kappa_s(n):.7f}" for n in (1, 2)) + "; tol 1e-5 (was 0.02 before review)")
kds = []
for NN in (32, 64, 128):
    brN, _ = continuation(NN, LS, 1, 5.5, ds=0.02)
    kds.append(brN[:, 0].min())
rr = (kds[0] - kds[1]) / (kds[1] - kds[2])
check("H2-3", "fold position converges at second order under grid refinement (N=32,64,128; one domain)",
      2.8 < rr < 5.5, f"kappa_d = {kds[0]:.5f}, {kds[1]:.5f}, {kds[2]:.5f}; difference ratio {rr:.2f} (expect 4); extrapolated continuum value {kds[2]+(kds[2]-kds[1])/3:.5f}")


def n_domains(phi):
    up = (phi > P0) & (np.roll(phi, 1, -1) <= P0)
    return up.sum(axis=-1)


def sweep(rate, eps_list, seeds, klo=4.0, khi=7.0, dt=0.04, nrec=300):
    rows = [(e, s) for e in eps_list for s in seeds]
    B = len(rows)
    rng = np.random.default_rng(1000 + int(1 / rate))
    amp = np.array([np.sqrt(2 * e * dt) / hS for e, _ in rows])[:, None]
    phi = np.full((B, NS), P0)
    nsteps = int(round((khi - klo) / rate / dt))
    rec = max(1, nsteps // nrec)
    out = {+1: ([], [], []), -1: ([], [], [])}
    top = None
    for direction in (+1, -1):
        for n in range(nsteps):
            kap = klo + rate * dt * n if direction > 0 else khi - rate * dt * n
            pb = 0.5 * (phi + np.roll(phi, -1, -1))
            nf = amp * np.sqrt(pb * (1 - pb)) * rng.standard_normal((B, NS))
            phi = phi + dt * rhs1(phi, hS, T, kap, 0.0, Gam) - (nf - np.roll(nf, 1, -1))
            if n % rec == 0:
                out[direction][0].append(kap)
                out[direction][1].append(np.sqrt(np.mean((phi - P0) ** 2, axis=1)))
                out[direction][2].append(n_domains(phi))
        if direction > 0:
            top = n_domains(phi)
    return rows, out, top


THR = 0.08
rates = [1e-2, 3e-3, 1e-3]
epss = [1e-8, 1e-7, 1e-6, 1e-5]
seeds = [1, 2]
summary = {}
for rate in rates:
    rows, out, top = sweep(rate, epss, seeds)
    ku, Su = np.array(out[1][0]), np.array(out[1][1])
    kdn, Sdn, Ddn = np.array(out[-1][0]), np.array(out[-1][1]), np.array(out[-1][2])
    for r, (e, s) in enumerate(rows):
        up = ku[np.argmax(Su[:, r] > THR)] if (Su[:, r] > THR).any() else np.nan
        idn = int(np.argmax(Sdn[:, r] < THR))
        dn = kdn[idn] if (Sdn[:, r] < THR).any() else np.nan
        # domains on the segregated branch shortly before the drop (when S was still above 0.15)
        above = np.where(Sdn[:idn, r] > 0.15)[0]
        nd_last = int(Ddn[above[-1], r]) if len(above) else -1
        order = np.argsort(kdn)
        area = np.trapezoid(Sdn[order, r], kdn[order]) - np.trapezoid(Su[:, r], ku)
        summary[(rate, e, s)] = (up, dn, area, int(top[r]), nd_last)
print("   sweeps (kappa 4 -> 7 -> 4), segregation threshold S=0.08: rate, noise, seed: up-jump, down-jump, width, area, domains at top, domains before the drop")
for k in sorted(summary):
    u, d, a, nd, nl = summary[k]
    print(f"   rate={k[0]:.0e} eps={k[1]:.0e} seed={k[2]}: up={u:.4f} down={d:.4f} width={u-d:.4f} area={a:.4f} domains top={nd} before drop={nl}")
allv = list(summary.values())
check("H2-4", "every one of the 24 sweeps shows a loop: up-jump above down-jump, positive enclosed area",
      all(v[0] - v[1] > 0.05 and v[2] > 0 for v in allv),
      f"min width {min(v[0]-v[1] for v in allv):.4f}, min area {min(v[2] for v in allv):.4f}")
upm = {(r, e): np.mean([summary[(r, e, s)][0] for s in seeds]) for r in rates for e in epss}
check("H2-5", "the level state leaves later the faster the sweep: up-jump falls as the rate drops a decade (1e-2 -> 3e-3 -> 1e-3), at every noise level",
      all(upm[(1e-2, e)] > upm[(3e-3, e)] > upm[(1e-3, e)] for e in epss),
      "; ".join(f"eps={e:.0e}: " + ",".join(f"{upm[(r, e)]:.3f}" for r in rates) for e in epss))
check("H2-6", "more noise lets the level state leave earlier: up-jump falls from eps=1e-8 to 1e-5 (three decades), at every rate",
      all(upm[(r, 1e-8)] > upm[(r, 1e-7)] > upm[(r, 1e-6)] > upm[(r, 1e-5)] for r in rates),
      "; ".join(f"rate={r:.0e}: " + ",".join(f"{upm[(r, e)]:.3f}" for e in epss) for r in rates))
slow = [v for k, v in summary.items() if k[0] in (3e-3, 1e-3)]
fast = [v for k, v in summary.items() if k[0] == 1e-2]
check("H2-7a", "the 16 sweeps at rates 3e-3 and 1e-3 contain the one-domain window: every up-jump at or beyond kappa_s and every down-jump at or below the fold kappa_d",
      len(slow) == 16 and all(v[0] >= ks1 and v[1] <= kd1 for v in slow),
      f"window [{kd1:.4f}, {ks1:.4f}]; slow sweeps: min up {min(v[0] for v in slow):.4f}, max down {max(v[1] for v in slow):.4f}")
neg("H2-7b", "the claim 'every one of the 24 measured loops contains the window' is false: the 8 sweeps at rate 1e-2 came down on the two-domain branch and dropped inside the one-domain window",
    len(fast) == 8 and all(v[4] == 2 and kd1 < v[1] < ks1 for v in fast),
    f"rate 1e-2 down-jumps {sorted(set(round(float(v[1]), 4) for v in fast))}, all inside ({kd1:.4f}, {ks1:.4f}); domains before the drop {sorted(set(v[4] for v in fast))}")
limit = {1: kd1, 2: folds[2][0]}
ok7 = all(v[0] >= ks1 - 1e-9 for v in allv) and all(v[4] in limit and v[1] <= limit[v[4]] + 1e-9 for v in allv)
check("H2-7c", "every up-jump at or beyond kappa_s; every down-jump at or below the lowest kappa at which the branch it was on exists (one domain: the fold kappa_d; two domains: its end, 5.1516); this does not make every loop contain the one-domain window (H2-7b)",
      ok7, f"window [{kd1:.4f}, {ks1:.4f}]; min up-jump {min(v[0] for v in allv):.4f}; one-domain drops: max {max([v[1] for v in allv if v[4]==1] or [np.nan]):.4f} (limit {kd1:.4f}); "
      f"two-domain drops: max {max([v[1] for v in allv if v[4]==2] or [np.nan]):.4f} (limit {folds[2][0]:.4f}); counts before drop {sorted(set(v[4] for v in allv))}")
widths_by_rate = {r: np.mean([summary[(r, e, s)][0] - summary[(r, e, s)][1] for e in epss for s in seeds]) for r in rates}
print("   mean loop width by rate: " + ", ".join(f"{r:.0e}: {w:.4f}" for r, w in widths_by_rate.items())
      + f"; quasi-static limit is the window {ks1-kd1:.4f} (one domain) / {ks1-folds[2][0]:.4f} (two domains)")

# where the memory is: one-domain state and level state at the same kappa
kmid = 0.5 * (kd1 + ks1)
zseg, _, _ = newton_fixed(seed_profile(NS, LS, 1), kmid, NS, LS, 1)
seg = zseg[:NS]
ev = np.linalg.eigvals(jac_flow(seg, kmid, hS)).real
ev_lev = np.linalg.eigvals(jac_flow(np.full(NS, P0), kmid, hS)).real
n_pos = int(np.sum(ev > 1e-7))
check("H2-8", "inside the window the level state and the one-domain state are both resting and both stable (no growing direction)",
      n_pos == 0 and np.max(ev_lev) < 1e-9 and np.max(np.abs(rhs1(seg, hS, T, kmid, 0, Gam))) < 1e-10,
      f"kappa={kmid:.4f}: largest eigenvalue segregated {np.max(ev):.2e} (zero modes: mass, shift), level {np.max(ev_lev):.2e}; S_segregated={np.sqrt(np.mean((seg-P0)**2)):.4f}")


def relax(phi, kap, tend, dt=0.04):
    for _ in range(int(tend / dt)):
        phi = phi + dt * rhs1(phi, hS, T, kap, 0.0, Gam)
    return phi


rng = np.random.default_rng(7)
scr = seg[rng.permutation(NS)]
a50 = relax(seg.copy(), kmid, 50.0)
b50 = relax(scr.copy(), kmid, 50.0)
c50 = relax(seg.copy(), kmid, 50.0)
blong = relax(scr.copy(), kmid, 3000.0)
check("H2-9", "same list of place values, different arrangement: identical histograms, different futures",
      np.array_equal(np.sort(scr), np.sort(seg)) and np.max(np.abs(a50 - b50)) > 0.05,
      f"histograms identical: {np.array_equal(np.sort(scr), np.sort(seg))}; max|difference| at t=50: {np.max(np.abs(a50-b50)):.3f}; "
      f"scrambled copy at t=3000 has S={np.sqrt(np.mean((blong-P0)**2)):.1e} (it went to the level state) vs {np.sqrt(np.mean((seg-P0)**2)):.4f} for the original")
rng_sh = np.random.default_rng(77)
shuf = np.stack([seg[rng_sh.permutation(NS)] for _ in range(50)])
shuf_end = relax(shuf, kmid, 3000.0)
Sshuf = np.sqrt(np.mean((shuf_end - P0) ** 2, axis=1))
n_level, n_seg = int(np.sum(Sshuf < 0.01)), int(np.sum(Sshuf > 0.1))
check("H2-9b", "the shuffle of H2-9 is one instance: over 50 fresh shuffles of the same values, some go to the level state and some return to a one-domain state",
      n_level > 0 and n_seg > 0 and n_level + n_seg == 50,
      f"{n_level} went to the level state, {n_seg} to a segregated state (of 50)")
check("H2-10", "same arrangement, same parameters: identical futures (the configuration is predictively sufficient for this law)",
      np.max(np.abs(a50 - c50)) == 0.0, f"max|difference| = {np.max(np.abs(a50-c50)):.1e} (exact)")


def sweep_to(rate, eps, seedv, kstop, klo=4.0, khi=7.0, dt=0.04):
    """kappa up from klo to khi, then down until kstop, with noise; returns the configuration."""
    rng_ = np.random.default_rng(seedv)
    phi = np.full(NS, P0)
    amp = np.sqrt(2 * eps * dt) / hS
    n = int(round((khi - klo) / rate / dt))
    seq = [klo + rate * dt * i for i in range(n)]
    seq += [khi - rate * dt * i for i in range(n) if khi - rate * dt * i > kstop]
    for kap in seq:
        pb = 0.5 * (phi + np.roll(phi, -1))
        nf = amp * np.sqrt(pb * (1 - pb)) * rng_.standard_normal(NS)
        phi = phi + dt * rhs1(phi, hS, T, kap, 0, Gam) - (nf - np.roll(nf, 1))
    return phi


# find a slow sweep that carried one domain, stop it at kmid on the way down, relax at fixed kmid
ds_ = None
for sv in range(20, 40):
    st = sweep_to(3e-3, 1e-7, sv, kmid)
    if n_domains(st) == 1:
        ds_ = relax(st, kmid, 3000.0)
        break
best = min(np.max(np.abs(np.roll(ds_, s) - seg)) for s in range(NS))
F_sw, F_nw = F1(ds_, hS, T, kmid, 0.0, Gam), F1(seg, hS, T, kmid, 0.0, Gam)
mu_sw, mu_nw = np.mean(mu1(ds_, hS, T, kmid, 0.0, Gam)), np.mean(mu1(seg, hS, T, kmid, 0.0, Gam))
check("H2-11", "a one-domain state reached by a long noisy sweep and relaxed at fixed kappa is the same resting state as the one computed directly by Newton, up to its position: same free energy and same chemical potential",
      abs(F_sw - F_nw) < 1e-8 and abs(mu_sw - mu_nw) < 1e-7 and np.max(np.abs(rhs1(ds_, hS, T, kmid, 0, Gam))) < 1e-10,
      f"F {F_sw:.12f} vs {F_nw:.12f}; mu {mu_sw:.10f} vs {mu_nw:.10f}; it sits at a fractional grid shift (integer-shift distance {best:.2e}; the shift mode has eigenvalue ~1e-9, so positions form a near-continuous family) (sweep seed {sv})")
# the fixed-ratio test of H3-6 applied to the density law, whose two-resting-state window is shown above (H2-1, H2-8)
rows_s, out_s, top_s = sweep(1e-4, [1e-8], [1, 2])
ku_s, Su_s = np.array(out_s[1][0]), np.array(out_s[1][1])
kd_s, Sd_s = np.array(out_s[-1][0]), np.array(out_s[-1][1])
order_s = np.argsort(kd_s)
area_slow = [np.trapezoid(Sd_s[order_s, r], kd_s[order_s]) - np.trapezoid(Su_s[:, r], ku_s) for r in range(2)]
up_slow = [ku_s[np.argmax(Su_s[:, r] > THR)] for r in range(2)]
dn_slow = [kd_s[np.argmax(Sd_s[:, r] < THR)] for r in range(2)]
area_fast = [summary[(1e-2, 1e-8, s)][2] for s in seeds]
ratio_law = np.mean(area_slow) / np.mean(area_fast)
neg("H2-12", "the claim 'a loop whose area falls below half over two decades of slowing shows there is no bistability' is false: the density law, which has a two-resting-state window, fails that same test",
    ratio_law < 0.5 and all(u >= ks1 and d <= kd1 for u, d in zip(up_slow, dn_slow)),
    f"density law, noise 1e-8: mean area {np.mean(area_fast):.3f} at rate 1e-2, {np.mean(area_slow):.3f} at rate 1e-4 (ratio {ratio_law:.2f}); slow loops still contain the window (up {[round(float(u), 3) for u in up_slow]}, down {[round(float(d), 3) for d in dn_slow]})")
print(f"   H2 time {time.time()-tH2:.1f} s")

# ---------------------------------------------------------------------------
# H3  bottom-up: memoryless agents (Schelling-type lattice gas, 2D, Glauber hops)
# ---------------------------------------------------------------------------
print("== H3: memoryless movers (the paper's 'agents'; not the approved text's agents) versus the density law ==")
tH3 = time.time()
import math


class Grid:
    """Lg x Lg periodic grid, at most one agent per site. An agent's utility is (kappa'/8) times the
    number of agents among its 8 surrounding sites. A step: pick an agent at random, pick one of its 4
    adjacent sites; if empty, hop with probability 1/(1+exp(-dU/T)), dU its utility gain (T=1).
    No agent stores anything."""

    def __init__(self, Lg, nag, seed):
        self.Lg, self.N = Lg, Lg * Lg
        self.rng = random.Random(seed)
        occ = [0] * self.N
        for s in self.rng.sample(range(self.N), nag):
            occ[s] = 1
        self.occ, self.pos = occ, [s for s in range(self.N) if occ[s]]
        self.nb8 = [[((s // Lg + dy) % Lg) * Lg + (s % Lg + dx) % Lg for dy in (-1, 0, 1) for dx in (-1, 0, 1) if dx or dy]
                    for s in range(self.N)]
        self.nb4 = [[((s // Lg + dy) % Lg) * Lg + (s % Lg + dx) % Lg for dy, dx in ((0, 1), (0, -1), (1, 0), (-1, 0))]
                    for s in range(self.N)]
        self.C = [sum(occ[t] for t in self.nb8[s]) for s in range(self.N)]

    def sweeps(self, bk, ns):
        rnd, occ, C, pos, nb8, nb4 = self.rng.random, self.occ, self.C, self.pos, self.nb8, self.nb4
        na, sc, ex = len(pos), bk / 8, math.exp
        for _ in range(ns * na):
            a = int(rnd() * na)
            i = pos[a]
            j = nb4[i][int(rnd() * 4)]
            if occ[j]:
                continue
            dC = C[j] - 1 - C[i]
            if rnd() * (1.0 + ex(-sc * dC)) < 1.0:
                occ[i] = 0
                for t in nb8[i]:
                    C[t] -= 1
                occ[j] = 1
                for t in nb8[j]:
                    C[t] += 1
                pos[a] = j

    def pairs(self):
        return sum(self.C[i] for i in self.pos) // 2

    def experienced(self):
        return np.mean([self.C[i] for i in self.pos]) / 8 - (len(self.pos) - 1) / (self.N - 1)

    def sk(self):
        p = np.array(self.pos)
        x, y = p % self.Lg, p // self.Lg
        k = 2 * np.pi / self.Lg
        return np.array([abs(np.exp(1j * k * x).sum()) ** 2, abs(np.exp(1j * k * y).sum()) ** 2]) / len(p)


Lg = 24
nagA = int(0.3 * Lg * Lg)
mA = (nagA / Lg ** 2) * (1 - nagA / Lg ** 2)
# (a) the mover's gain equals minus the change of the pair count (so the rule obeys detailed balance)
g_ = Grid(Lg, nagA, 5)
okdb, nmov = True, 0
for _ in range(3000):
    a = g_.rng.randrange(nagA); i = g_.pos[a]; j = g_.nb4[i][g_.rng.randrange(4)]
    if g_.occ[j]:
        continue
    before = g_.pairs(); dC = g_.C[j] - 1 - g_.C[i]
    g_.occ[i] = 0
    for t in g_.nb8[i]:
        g_.C[t] -= 1
    g_.occ[j] = 1
    for t in g_.nb8[j]:
        g_.C[t] += 1
    g_.pos[a] = j
    okdb &= (g_.pairs() - before == dC)
    nmov += 1
check("H3-1", "mover rule: the mover's change of neighbour count equals the change of the total number of neighbouring pairs (exact, integers)",
      okdb, f"{nmov} random moves, all equal; with Glauber rates w(d)/w(-d)=exp(d) this is detailed balance for exp(+kappa'*pairs/8)")
# (b) structure factor of the mixed state against the density law's (RPA) prediction 1/S = 1/m - kappa' hhat(k1)
k1g = 2 * np.pi / Lg
hh = (6 * np.cos(k1g) + 2) / 8
kgrid = [0.0, 0.5, 1.0, 2.0, 3.0, 3.5]
S0_exact = (Lg ** 2 - nagA) / (Lg ** 2 - 1)
invS, seS = [], []
for bk in kgrid:
    vals = []
    for sdv in (1, 2, 3, 4):
        gg = Grid(Lg, nagA, 50 + sdv)
        gg.sweeps(bk, 300)
        acc = []
        for _ in range(300):
            gg.sweeps(bk, 20)
            acc.append(gg.sk())
        vals.extend(np.mean(acc, axis=0).tolist())       # x and y directions: 8 estimates
    vals = np.array(vals)
    invS.append(1 / np.mean(vals))
    seS.append(np.std(1 / vals, ddof=1) / np.sqrt(len(vals)))
print("   1/S(k1) measured: " + ", ".join(f"kappa'={k}: {v:.4f}" for k, v in zip(kgrid, invS))
      + "; standard errors " + ", ".join(f"{v:.4f}" for v in seS) + f"; density-law (RPA) line 1/S = (1/S0)(1 - m hhat kappa') = {1/S0_exact:.4f} - {mA*hh/S0_exact:.4f} kappa'")
check("H3-2", "estimator check: at kappa'=0 the measured S(k1) equals the exact value for random placement (N-n)/(N-1)",
      abs(invS[0] - 1 / S0_exact) < 2.5 * seS[0], f"measured 1/S {invS[0]:.4f} +- {seS[0]:.4f}, exact {1/S0_exact:.4f}; tol 2.5 standard errors (8 estimates: 4 seeds x 2 directions)")
slope = (invS[2] - invS[0]) / (kgrid[2] - kgrid[0])     # kappa' = 0 and 1
se_sl = np.hypot(seS[2], seS[0]) / (kgrid[2] - kgrid[0])
rpa_slope = -mA * hh / S0_exact
check("H3-3", "weak coupling: the measured fall of 1/S between kappa'=0 and 1 agrees with the density law's slope -m hhat(k1)/S0 within 2.5 standard errors",
      abs(slope - rpa_slope) < 2.5 * se_sl, f"measured slope {slope:.4f} +- {se_sl:.4f}, density law {rpa_slope:.4f}")
lin = np.polyfit(kgrid[3:], invS[3:], 1)
k_star = -lin[1] / lin[0]
k_rpa = 1 / (mA * hh)
print(f"   movers' 1/S extrapolated to zero (from kappa'=2..3.5): kappa'* = {k_star:.3f}; density-law threshold 1/(m hhat) = {k_rpa:.3f}; "
      f"exclusion-corrected mean field 1/(m(hhat+1/8)) = {1/(mA*(hh+1/8)):.3f}")
check("H3-4", "threshold: 1/S of the movers' mixed state, extrapolated linearly from kappa'=2..3.5, reaches zero within 10 percent of the density-law threshold 1/(m hhat) (a weak test: see H3-7)",
      abs(k_star / k_rpa - 1) < 0.1, f"kappa'* = {k_star:.3f} vs {k_rpa:.3f} (ratio {k_star/k_rpa:.3f}); exclusion-corrected closure would give {1/(mA*(hh+1/8)):.3f}")
# error bar on the extrapolation (Monte Carlo on this run's own 1/S values and standard errors)
rng_mc = np.random.default_rng(0)
kx = np.array(kgrid[3:]); vx = np.array(invS[3:]); sx = np.array(seS[3:])
draws = []
for _ in range(20000):
    cc = np.polyfit(kx, vx + sx * rng_mc.standard_normal(3), 1)
    draws.append(-cc[1] / cc[0])
draws = np.array(draws)
lo95, hi95 = np.percentile(draws, 2.5), np.percentile(draws, 97.5)
k_excl = 1 / (mA * (hh + 1 / 8))
neg("H3-7", "the claim 'the movers extrapolate to the density-law threshold within 3 percent, so they pick out that closure' is not supported: the 95 percent interval of the extrapolation contains both the RPA threshold and the exclusion-corrected one",
    lo95 < k_excl < hi95 and lo95 < k_rpa < hi95,
    f"median {np.median(draws):.3f}, 68% [{np.percentile(draws, 16):.3f}, {np.percentile(draws, 84):.3f}], 95% [{lo95:.3f}, {hi95:.3f}]; RPA {k_rpa:.3f}, exclusion-corrected {k_excl:.3f}; "
    f"draws within 10% of RPA {np.mean(np.abs(draws / k_rpa - 1) < 0.1):.2f}, of exclusion-corrected {np.mean(np.abs(draws / k_excl - 1) < 0.1):.2f}")
# (c) sweeps at three rates
gridk = np.arange(3.0, 11.01, 0.5)
areas = {}
for per in (40, 400, 4000):
    av = []
    for sdv in (1, 2):
        gg = Grid(Lg, nagA, 900 + sdv)
        up, dn = [], []
        for bk in gridk:
            gg.sweeps(bk, per); up.append(gg.experienced())
        for bk in gridk[::-1]:
            gg.sweeps(bk, per); dn.append(gg.experienced())
        dn = dn[::-1]
        av.append(np.trapezoid(np.array(dn) - np.array(up), gridk))
        if sdv == 1:
            print(f"   {per} sweeps per step, up:   " + " ".join(f"{v:.2f}" for v in up))
            print(f"   {per} sweeps per step, down: " + " ".join(f"{v:.2f}" for v in dn))
    areas[per] = av
print("   loop areas: " + "; ".join(f"{p} sweeps/step: {np.round(a, 3).tolist()}" for p, a in areas.items()))
check("H3-5", "memoryless movers show a loop (down branch above up branch) at the fastest sweep",
      min(areas[40]) > 0.1, f"areas {np.round(areas[40], 3).tolist()}")
neg("H3-6", "the claim 'the movers' loop, like the density law's, keeps a finite width as the sweep slows' is not supported at these sweep times (lag shown; bistability neither shown nor excluded, since the density law fails the same fixed-ratio test, H2-12)",
    np.mean(areas[4000]) < 0.5 * np.mean(areas[40]),
    f"mean areas 40/400/4000 sweeps per step: {np.mean(areas[40]):.3f}, {np.mean(areas[400]):.3f}, {np.mean(areas[4000]):.3f}")
print(f"   H3 time {time.time()-tH3:.1f} s")

# ---------------------------------------------------------------------------
# H4  two species, reciprocal versus non-reciprocal
# ---------------------------------------------------------------------------
print("== H4: two species; free energy when reciprocal; travelling states and loop affinities when not ==")
tH4 = time.time()


def rhs2(ph, h, T, K, Gam):
    p0 = 1 - ph[0] - ph[1]
    out = np.empty_like(ph)
    q0 = 0.5 * (p0 + np.roll(p0, -1))
    for a in range(2):
        mu = T * np.log(ph[a] / p0) - (K[a, 0] * ph[0] + K[a, 1] * ph[1]) - Gam * lap(ph[a], h)
        pa = 0.5 * (ph[a] + np.roll(ph[a], -1))
        J = -pa * q0 * (np.roll(mu, -1) - mu) / h
        out[a] = -(J - np.roll(J, 1)) / h
    return out


def F2(ph, h, T, K, Gam):
    p0 = 1 - ph[0] - ph[1]
    f = T * (ph[0] * np.log(ph[0]) + ph[1] * np.log(ph[1]) + p0 * np.log(p0))
    f -= 0.5 * sum(K[a, b] * ph[a] * ph[b] for a in range(2) for b in range(2))
    g = 0.5 * Gam * sum(((np.roll(ph[a], -1) - ph[a]) / h) ** 2 for a in range(2))
    return h * np.sum(f + g)


N2, L2 = 40, 20.0
h2 = L2 / N2
x2 = np.arange(N2) * h2
init = np.stack([0.25 + 0.01 * np.cos(2 * np.pi * x2 / L2) + 0.005 * np.sin(4 * np.pi * x2 / L2),
                 0.25 + 0.01 * np.sin(2 * np.pi * x2 / L2)])
Krec = np.array([[7.0, 2.0], [2.0, 7.0]])
Knr = np.array([[7.0, 6.0], [-2.0, 7.0]])
dt2, chunk, nrec2 = 0.02, 20, 3250          # records every 0.4, up to t=1300


def run2(K):
    ph = init.copy()
    phases, Fv, states, rms = [], [], [], []
    for n in range(nrec2):
        ph = rk4(rhs2, ph, dt2, chunk, h2, T, K, Gam)
        phases.append(np.angle(np.fft.rfft(ph[0])[1]))
        Fv.append(F2(ph, h2, T, K, Gam))
        states.append(ph.copy())
        rms.append(np.sqrt(np.mean(rhs2(ph, h2, T, K, Gam) ** 2)))
    return np.unwrap(np.array(phases)), np.array(Fv), states, np.array(rms)


tt = (np.arange(nrec2) + 1) * dt2 * chunk
late = tt > 700
phr, Fr, str_, rmsr = run2(Krec)
omr = np.polyfit(tt[late], phr[late], 1)[0]
phn, Fn, stn, rmsn = run2(Knr)
coef = np.polyfit(tt[late], phn[late], 1)
check("H4-1", "reciprocal couplings (kappa12 = kappa21 = 2): the free energy never increases and the pattern slows towards rest instead of travelling",
      np.diff(Fr).max() < 1e-12 and abs(omr) < 0.05 * abs(coef[0]) and rmsr[-1] < 0.1 * rmsr[len(rmsr) // 4],
      f"max change of F per 0.4 time {np.diff(Fr).max():.1e}; late phase drift {omr:.1e} rad/time (vs {coef[0]:.1e} non-reciprocal); rms dphi/dt {rmsr[len(rmsr)//4]:.1e} at t=325 -> {rmsr[-1]:.1e} at t=1300 (slow coarsening)")
resid = np.max(np.abs(np.polyval(coef, tt[late]) - phn[late]))
check("H4-2", "non-reciprocal couplings at the one pair tuned for it (kappa12 = 6, kappa21 = -2): a pattern that travels at constant speed over t = 700..1300 and does not come to rest there",
      abs(coef[0]) > 1e-2 and resid < 0.02 and rmsn[late].min() > 1e-3,
      f"phase speed {coef[0]:.5f} rad/time (wave speed {abs(coef[0])*L2/(2*np.pi):.4f}), max phase residual over t=700..1300 {resid:.1e}, min late rms dphi/dt {rmsn[late].min():.2e}")
P_ = 2 * np.pi / abs(coef[0])
i0 = int(np.argmax(tt > 700))
i1 = i0 + int(round(P_ / (dt2 * chunk)))
rec_err = np.max(np.abs(stn[i1] - stn[i0])) if i1 < nrec2 else np.inf
drift = np.max(np.abs(stn[i0 + int(round(P_ / (4 * dt2 * chunk)))] - stn[i0]))
check("H4-3", "the travelling state returns to itself after one period (a closed orbit), while a quarter period later it is far from where it was",
      rec_err < 0.02 and drift > 0.1, f"period {P_:.2f}; max|state(t+P)-state(t)| = {rec_err:.2e} (P sampled to 0.4), after P/4: {drift:.3f}")
dFn = np.diff(Fn[late])
neg("H4-4", "the claim 'the same free energy still descends when the couplings are non-reciprocal' is false",
    dFn.max() > 1e-6, f"along the travelling state F rises by up to {dFn.max():.2e} per 0.4 time (and falls by up to {dFn.min():.2e})")
p = np.array([0.2, 0.3])


def mu_local(p, K):
    p0 = 1 - p.sum()
    return np.array([T * np.log(p[a] / p0) - K[a] @ p for a in range(2)])


e_ = 1e-6
d12 = (mu_local(p + [0, e_], Knr)[0] - mu_local(p - [0, e_], Knr)[0]) / (2 * e_)
d21 = (mu_local(p + [e_, 0], Knr)[1] - mu_local(p - [e_, 0], Knr)[1]) / (2 * e_)
check("H4-5", "obstruction: d mu1/d phi2 - d mu2/d phi1 = kappa21 - kappa12 (= -8 here), so no F has mu^a = dF/dphi^a",
      abs((d12 - d21) - (Knr[1, 0] - Knr[0, 1])) < 1e-6, f"finite differences {d12 - d21:.8f} vs {Knr[1,0]-Knr[0,1]}")
mM = 0.25 * 0.5
Hm = np.array([[1 / 0.25 + 1 / 0.5, 1 / 0.5], [1 / 0.5, 1 / 0.25 + 1 / 0.5]]) - Knr
kk = 2 * np.pi / L2
evl = np.linalg.eigvals(-kk ** 2 * mM * Hm - Gam * kk ** 4 * mM * np.eye(2))
# measured complex growth of a tiny ripple
ph = np.stack([0.25 + 1e-7 * np.cos(2 * np.pi * x2 / L2), 0.25 + 0 * x2])
c0 = np.fft.rfft(ph, axis=1)[:, 1]
ph = rk4(rhs2, ph, 0.01, 1000, h2, T, Knr, Gam)
c1 = np.fft.rfft(ph, axis=1)[:, 1]
lam_d = 4 / h2 ** 2 * np.sin(kk * h2 / 2) ** 2
evd = np.linalg.eigvals(-lam_d * mM * Hm - Gam * lam_d ** 2 * mM * np.eye(2))
Mx = -lam_d * mM * Hm - Gam * lam_d ** 2 * mM * np.eye(2)
w_, V_ = np.linalg.eig(Mx)
pred = V_ @ (np.exp(w_ * 10.0) * np.linalg.solve(V_, c0))
check("H4-6", "linear check: a tiny ripple on the level state grows and turns as the 2x2 matrix -lam M H - Gamma lam^2 M predicts (complex rates: an oscillatory instability)",
      np.max(np.abs(c1 - pred)) < 1e-4 * np.max(np.abs(c1)) and abs(evd[0].imag) > 1e-3,
      f"rates {evd[0]:.5f}, {evd[1]:.5f}; max|measured - predicted| / |mode| = {np.max(np.abs(c1-pred))/np.max(np.abs(c1)):.1e}")


def ring_chain(Nr, nA, nB, K, Tq, R=1):
    states = []
    for posA in combinations(range(Nr), nA):
        rest = [i for i in range(Nr) if i not in posA]
        for posB in combinations(rest, nB):
            s = [0] * Nr
            for i in posA:
                s[i] = 1
            for i in posB:
                s[i] = 2
            states.append(tuple(s))
    index = {s: i for i, s in enumerate(states)}

    def U(s, x):
        a = s[x]
        tot = Fraction(0)
        for d in range(1, R + 1):
            for y in ((x + d) % Nr, (x - d) % Nr):
                if s[y]:
                    tot += K[a - 1][s[y] - 1]
        return tot

    edges = {}
    for s in states:
        for x in range(Nr):
            if not s[x]:
                continue
            for y in ((x + 1) % Nr, (x - 1) % Nr):
                if s[y]:
                    continue
                t = list(s)
                t[y], t[x] = s[x], 0
                t = tuple(t)
                edges[(index[s], index[t])] = (U(t, y) - U(s, x)) / (2 * Tq)   # log of the hop rate
    return states, edges


def cycle_affinities(nst, edges):
    adj = {i: [] for i in range(nst)}
    for (i, j) in edges:
        adj[i].append(j)
    parent = {0: None}
    order = [0]
    for u in order:
        for v in adj[u]:
            if v not in parent:
                parent[v] = u
                order.append(v)
    pot = {0: Fraction(0)}
    for u in order[1:]:
        pu = parent[u]
        pot[u] = pot[pu] + edges[(pu, u)] - edges[(u, pu)]
    affs, seen = [], set()
    for (i, j) in edges:
        if (j, i) in seen or parent.get(j) == i or parent.get(i) == j:
            seen.add((i, j))
            continue
        seen.add((i, j))
        affs.append(pot[i] + (edges[(i, j)] - edges[(j, i)]) - pot[j])
    return affs, len(parent)


Kr = [[Fraction(7, 2), Fraction(1)], [Fraction(1), Fraction(5, 2)]]
Kn = [[Fraction(7, 2), Fraction(3)], [Fraction(-1), Fraction(5, 2)]]
st_r, ed_r = ring_chain(6, 2, 1, Kr, Fraction(1))
aff_r, conn = cycle_affinities(len(st_r), ed_r)
nE = len(ed_r) // 2
check("H4-7", "lattice, reciprocal couplings: every independent loop affinity is exactly zero (Kolmogorov criterion of C-050 holds)",
      all(a == 0 for a in aff_r) and len(aff_r) == nE - len(st_r) + 1 and conn == len(st_r),
      f"{len(st_r)} configurations, {nE} links, {len(aff_r)} independent loops, all exactly 0 (Fraction arithmetic)")
st_n, ed_n = ring_chain(6, 2, 1, Kn, Fraction(1))
aff_n, _ = cycle_affinities(len(st_n), ed_n)
nz = [a for a in aff_n if a != 0]
unit = (Kn[0][1] - Kn[1][0]) / Fraction(1)
g_aff = 0
for a_ in nz:
    assert a_.denominator == 1
    g_aff = gcd(g_aff, abs(a_.numerator))
check("H4-8", "lattice, non-reciprocal couplings (kappa_AB=3, kappa_BA=-1): nonzero loop affinities, each an exact integer multiple of (kappa_AB - kappa_BA)/T = 4, and that unit is attained (greatest common divisor exactly 4)",
      len(nz) > 0 and all((a / unit).denominator == 1 for a in aff_n) and g_aff == unit,
      f"{len(nz)} of {len(aff_n)} independent loops nonzero, values {sorted(set(int(a) for a in nz))}; gcd {g_aff}, unit {unit}")


def stationary_currents(states, edges):
    n = len(states)
    Q = np.zeros((n, n))
    for (i, j), lr in edges.items():
        Q[i, j] = np.exp(float(lr))
    np.fill_diagonal(Q, -Q.sum(axis=1))
    w, v = np.linalg.eig(Q.T)
    p = np.real(v[:, np.argmin(np.abs(w))])
    p = p / p.sum()
    return max(abs(p[i] * Q[i, j] - p[j] * Q[j, i]) for (i, j) in edges)


cur_r, cur_n = stationary_currents(st_r, ed_r), stationary_currents(st_n, ed_n)
check("H4-9", "stationary net currents: zero on every link when reciprocal; a standing loop current when not",
      cur_r < 1e-12 and cur_n > 1e-4, f"max net link current reciprocal {cur_r:.1e}, non-reciprocal {cur_n:.3e}")
# scope of H4-2: other non-reciprocal pairs with the same law, start and times
def lin_rates(K):
    Hk = np.array([[1 / 0.25 + 1 / 0.5, 1 / 0.5], [1 / 0.5, 1 / 0.25 + 1 / 0.5]]) - K
    return np.linalg.eigvals(-lam_d * mM * Hk - Gam * lam_d ** 2 * mM * np.eye(2))


other = {}
for lab, Kx in (("(3,-1)", np.array([[7.0, 3.0], [-1.0, 7.0]])), ("(6,2)", np.array([[7.0, 6.0], [2.0, 7.0]]))):
    phx, Fx, stx, rmsx = run2(Kx)
    omx = np.polyfit(tt[late], phx[late], 1)[0]
    other[lab] = (lin_rates(Kx), omx, rmsx[late].min())
v31 = other["(3,-1)"]
neg("H4-10", "the claim 'non-reciprocal couplings with an oscillatory linear instability give a travelling state' is false: at (kappa12, kappa21) = (3, -1) the linear rates are complex, yet the same run comes to near rest",
    abs(v31[0][0].imag) > 1e-3 and abs(v31[1]) < 1e-3 and v31[2] < 1e-3,
    f"(3,-1): linear rates {np.round(v31[0], 5).tolist()}, late phase speed {v31[1]:.1e}, min late rms dphi/dt {v31[2]:.1e} (travelling pair: speed {coef[0]:.1e}, rms {rmsn[late].min():.1e})")
v62 = other["(6,2)"]
print(f"   observation, not a check: (6,2) (non-reciprocal, linear rates {np.round(v62[0], 5).tolist()}): min late rms dphi/dt {v62[2]:.1e}, "
      f"late phase speed {v62[1]:.1e} over t=700..1300; slowed, but whether it comes to rest is not shown")
print(f"   H4 time {time.time()-tH4:.1f} s")

# ---------------------------------------------------------------------------
# H5  a tissue that holds a target voltage pattern
#     dV_i/dt = -I(V_i) + sum_j g_ij (V_j - V_i),  I(V) = V^3 - V,  C = 1
# ---------------------------------------------------------------------------
print("== H5: bistable tissue (one voltage at each tissue site): attractor, regeneration, rewriting ==")
tH5 = time.time()
nT, g = 40, 0.1


def Gmat(n, g, closed=()):
    Gm = np.zeros((n, n))
    for i in range(n - 1):
        if i in closed or (i + 1) in closed:
            continue
        Gm[i, i + 1] = Gm[i + 1, i] = g
    return Gm


def tissue_rhs(V, Gm, bias):
    return -(V ** 3 - V) + V @ Gm - V * Gm.sum(1) + bias


def tissue_run(V, Gm, bias, tend, dt=0.01):
    return rk4(tissue_rhs, V, dt, int(round(tend / dt)), Gm, bias)


def tjac(V, Gm):
    return np.diag(1 - 3 * V ** 2) + Gm - np.diag(Gm.sum(1))


G0 = Gmat(nT, g)
zero = np.zeros(nT)
P_init = np.where(np.arange(nT) < 20, 1.0, -1.0)
P = tissue_run(P_init, G0, zero, 200.0)
lmax = np.max(np.linalg.eigvalsh(tjac(P, G0)))
check("H5-1", "the non-uniform pattern (+ on sites 0-19, - on 20-39) is a resting state and an attractor",
      np.max(np.abs(tissue_rhs(P, G0, zero))) < 1e-10 and lmax < 0,
      f"max|dV/dt|={np.max(np.abs(tissue_rhs(P, G0, zero))):.1e}, largest Jacobian eigenvalue {lmax:.4f}, g={g}")
E = lambda V, Gm: np.sum(V ** 4 / 4 - V ** 2 / 2) + 0.25 * np.sum(Gm * (V[:, None] - V[None, :]) ** 2)
Vr = P + 0.3 * np.random.default_rng(3).standard_normal(nT)
Es = []
for _ in range(200):
    Vr = tissue_run(Vr, G0, zero, 0.5)
    Es.append(E(Vr, G0))
check("H5-2", "the tissue law is downhill flow of E = sum(V^4/4 - V^2/2) + (1/2) sum_links g (V_i - V_j)^2: E never increases",
      np.diff(Es).max() < 1e-12, f"max change per 0.5 time {np.diff(Es).max():.1e}")
Vd = P.copy(); Vd[5:11] = 0.0
Vreg = tissue_run(Vd, G0, zero, 300.0)
check("H5-3", "regeneration: sites 5-10 reset to 0 return, and the whole pattern is restored",
      np.max(np.abs(Vreg - P)) < 1e-8, f"max|V - pattern| after t=300: {np.max(np.abs(Vreg-P)):.1e}")
Vd2 = P.copy(); Vd2[5:11] = -1.0
Vreg2 = tissue_run(Vd2, G0, zero, 300.0)
neg("H5-4", "the claim 'any block disturbance regenerates' is false: sites 5-10 set to the other rest value stay there",
    np.max(np.abs(Vreg2 - P)) > 1.0, f"max|V - pattern| after t=300: {np.max(np.abs(Vreg2-P)):.3f} (a second pinned domain)")
G1c = Gmat(nT, 1.0)
P_g1 = tissue_run(P_init, G1c, zero, 200.0)
Vd2b = P_g1.copy(); Vd2b[5:11] = -1.0
Vreg2b = tissue_run(Vd2b, G1c, zero, 1500.0)
check("H5-4b", "H5-4 depends on the coupling: at g=1 the same forced block regenerates (the half-and-half pattern is still a stable rest there)",
      np.max(np.linalg.eigvalsh(tjac(P_g1, G1c))) < 0 and np.max(np.abs(Vreg2b - P_g1)) < 1e-6,
      f"g=1: largest eigenvalue at the pattern {np.max(np.linalg.eigvalsh(tjac(P_g1, G1c))):.4f}; max|V - pattern| after t=1500: {np.max(np.abs(Vreg2b - P_g1)):.1e}")
Vd3 = P.copy(); Vd3[16:22] = 0.0
Vreg3 = tissue_run(Vd3, G0, zero, 300.0)
iface = lambda V: int(np.argmax(V < 0))
check("H5-5", "reset straddling the boundary (sites 16-21) regrows the boundary at the reset block's centre, one site off the original: its place is not stored",
      iface(Vreg3) != iface(P) and np.max(np.abs(tissue_rhs(Vreg3, G0, zero))) < 1e-8,
      f"original first '-' site {iface(P)}, after regrowth {iface(Vreg3)}")
block = tuple(range(30, 38))
Gc = Gmat(nT, g, closed=block)
bias = np.zeros(nT); bias[list(block)] = 0.6
V1 = tissue_run(P.copy(), Gc, bias, 30.0)
V2 = tissue_run(V1, G0, zero, 400.0)
P2_init = P_init.copy(); P2_init[30:38] = 1.0
P2 = tissue_run(P2_init, G0, zero, 400.0)
check("H5-6", "rewriting: junctions of sites 30-37 closed and a bias 0.6 applied for t=30, then everything restored: a different resting attractor (a second '+' region)",
      np.max(np.abs(V2 - P)) > 1.5 and np.max(np.linalg.eigvalsh(tjac(V2, G0))) < 0 and np.max(np.abs(tissue_rhs(V2, G0, zero))) < 1e-10,
      f"max|V - old pattern|={np.max(np.abs(V2-P)):.3f}, largest eigenvalue {np.max(np.linalg.eigvalsh(tjac(V2, G0))):.4f}; law afterwards identical (same g, zero bias)")
check("H5-7", "the rewritten state equals the attractor reached from a direct start in the new pattern: the intervention's history is not in the state",
      np.max(np.abs(V2 - P2)) < 1e-8, f"max|difference| = {np.max(np.abs(V2-P2)):.1e}")
Vd4 = V2.copy(); Vd4[31:36] = 0.0
Vreg4 = tissue_run(Vd4, G0, zero, 300.0)
check("H5-8", "the rewritten pattern regenerates itself the same way (sites 31-35 reset to 0 return to the new pattern, not the old)",
      np.max(np.abs(Vreg4 - V2)) < 1e-8 and np.max(np.abs(Vreg4 - P)) > 1.5,
      f"max|V - new|={np.max(np.abs(Vreg4-V2)):.1e}, max|V - old|={np.max(np.abs(Vreg4-P)):.3f}")
V2s = tissue_run(tissue_run(P.copy(), Gc, bias, 1.0), G0, zero, 400.0)
check("H5-9", "a short intervention is undone: the same intervention for t=1 only returns the tissue to the old pattern, so the response does not depend on it",
      np.max(np.abs(V2s - P)) < 1e-8, f"max|V - old pattern|={np.max(np.abs(V2s-P)):.1e}")
n10 = 10
bits = np.array([[1.0 if (b >> i) & 1 else -1.0 for i in range(n10)] for b in range(2 ** n10)])
G10 = Gmat(n10, g)
V = bits.copy()
for _ in range(30):
    Fv = tissue_rhs(V, G10, 0.0)
    J3 = np.zeros((2 ** n10, n10, n10))
    J3[:, range(n10), range(n10)] = 1 - 3 * V ** 2
    J3 += (G10 - np.diag(G10.sum(1)))[None]
    V = V - np.linalg.solve(J3, Fv[..., None])[..., 0]
J3 = np.zeros((2 ** n10, n10, n10))
J3[:, range(n10), range(n10)] = 1 - 3 * V ** 2
J3 += (G10 - np.diag(G10.sum(1)))[None]
stab = np.linalg.eigvalsh(J3).max(axis=1) < 0
rest = np.abs(tissue_rhs(V, G10, 0.0)).max(axis=1) < 1e-12
sgn = np.all(np.sign(V) == bits, axis=1)
cnt = int(np.sum(stab & rest & sgn))
check("H5-10", "the law has many attractors: on 10 sites at g=0.1 every one of the 1024 sign patterns is a stable resting state",
      cnt == 1024, f"{cnt}/1024")
G_STRONG = 1.0
Vs = tissue_run(bits.copy(), Gmat(n10, G_STRONG), 0.0, 200.0, dt=0.02)
kept_rk4 = np.all(np.sign(Vs) == bits, axis=1)
cnt_s = int(np.sum(kept_rk4))
neg("H5-11", "the claim 'the tissue holds any pattern whatever the junction strength' is false: at g=1 most sign patterns are lost",
    cnt_s < 1024 // 4, f"{cnt_s}/1024 sign patterns keep their sign to t=200 at g={G_STRONG} under RK4 (dt 0.02); see H5-12 for the integrator-free count")
# integrator-free count: Newton from every sign pattern plus Jacobian eigenvalues
from scipy.optimize import fsolve


def newton_stable_set(gval):
    Gm_ = Gmat(n10, gval)
    found = set()
    with warnings.catch_warnings():
        warnings.simplefilter("ignore")
        for b in range(2 ** n10):
            V0 = bits[b]
            Vn = fsolve(lambda v: tissue_rhs(v, Gm_, 0.0), V0, fprime=lambda v: tjac(v, Gm_), xtol=1e-13)
            if (np.max(np.abs(tissue_rhs(Vn, Gm_, 0.0))) < 1e-10 and np.all(np.sign(Vn) == V0)
                    and np.max(np.linalg.eigvalsh(tjac(Vn, Gm_))) < 0):
                found.add(b)
    return found


patt = lambda b: "".join("+" if bits[b][i] > 0 else "-" for i in range(n10))
counts_g = {gv: len(newton_stable_set(gv)) for gv in (0.1, 0.25, 0.5)}
stab1 = newton_stable_set(G_STRONG)
expect = {"-" * 10, "+" * 10}
for cut in (4, 5, 6):
    expect.add("+" * cut + "-" * (10 - cut)); expect.add("-" * cut + "+" * (10 - cut))
extra = [b for b in np.where(kept_rk4)[0] if b not in stab1]
extra_ok = all(np.max(np.abs(Vs[b])) < 1e-50 and np.array_equal(bits[b][::-1], -bits[b]) for b in extra)
check("H5-12", "integrator-free count at g=1: exactly 8 sign patterns are stable resting states (both uniform states and the single kinks after site 4, 5 or 6); the RK4 survivors are these 8 plus patterns mapped to themselves by reflection and sign flip whose values have decayed to the unstable zero state",
      {patt(b) for b in stab1} == expect and set(np.where(kept_rk4)[0]) >= stab1 and len(extra) == cnt_s - 8 and extra_ok
      and counts_g[0.1] == 1024 and 1024 > counts_g[0.25] > counts_g[0.5] > len(stab1),
      f"stable sets by coupling: g=0.1: {counts_g[0.1]}, 0.25: {counts_g[0.25]}, 0.5: {counts_g[0.5]}, 1: {len(stab1)} {sorted(patt(b) for b in stab1)}; "
      f"RK4 extras {[patt(b) for b in extra]} with max|V| {max([float(np.max(np.abs(Vs[b]))) for b in extra] or [0]):.1e}")
print(f"   H5 time {time.time()-tH5:.1f} s")

# ---------------------------------------------------------------------------
# H6  bridge: double-well interface is a logistic layer with thickness ~ 1/(density step)
# ---------------------------------------------------------------------------
print("== H6: inside the amounts picture only (not offered for Track 2's wave-picture surface): a double-well interface is a logistic layer ==")


def interface_profile(pa, pb, lam, Gam, N=400, Lx=40.0):
    # relax a Neumann-boundary gradient flow (non-conserved, same steady states) of
    # F = int lam/4 (phi-pa)^2 (phi-pb)^2 + Gam/2 phi_x^2, from a step; pin centre by antisymmetry
    hx = Lx / N
    xx = (np.arange(N) + 0.5) * hx - Lx / 2
    phi = np.where(xx < 0, pa, pb).astype(float)
    dt = 0.2 * hx ** 2 / Gam
    for _ in range(40000):
        ph_ext = np.concatenate([[phi[0]], phi, [phi[-1]]])
        lp = (ph_ext[2:] - 2 * phi + ph_ext[:-2]) / hx ** 2
        fp = lam * (phi - pa) * (phi - pb) * (2 * phi - pa - pb) / 2
        phi = phi + dt * (Gam * lp - fp)
    return xx, phi


ws = []
for (pa, pb) in [(0.2, 0.4), (0.15, 0.55), (0.1, 0.9)]:
    xx, phi = interface_profile(pa, pb, lam=40.0, Gam=1.0)
    u = (phi - pa) / (pb - pa)
    sel = (u > 0.05) & (u < 0.95)
    w_fit = 1.0 / np.polyfit(xx[sel], np.log(u[sel] / (1 - u[sel])), 1)[0]
    w_th = np.sqrt(2 * 1.0 / 40.0) / (pb - pa)
    ws.append((pb - pa, w_fit, w_th))
ok6 = all(abs(w[1] / w[2] - 1) < 0.01 for w in ws)
check("H6-1", "quartic double well: the relaxed interface is logistic with thickness w = sqrt(2 Gamma/lambda)/(step)",
      ok6, "; ".join(f"step {d:.2f}: fitted w {wf:.4f}, formula {wt:.4f}" for d, wf, wt in ws) + "; tol 1 percent (grid h=0.1)")
prods = [w[0] * w[1] for w in ws]
check("H6-2", "thickness times step is the same for all three steps (inverse proportionality)",
      (max(prods) - min(prods)) / np.mean(prods) < 0.01, f"products {[round(p, 5) for p in prods]}")

dt_total = time.time() - T0
npass = sum(RESULTS)
print(f"runtime {dt_total:.1f} s")
print(f"SUMMARY T4b: {npass}/{len(RESULTS)} checks passed")
sys.exit(0 if npass == len(RESULTS) else 1)
