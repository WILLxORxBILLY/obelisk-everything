"""Obelisk (A+) synthetic testbed. All quantities dimensionless. Strictly synthetic: no data, no fitting.
Tier 1 (cone surface, replicator nodes): S1 symmetric baseline, S2 broad-tent bridging.
Tier 2 (4-pole ring, thresholded response): S3 gradient-driven cycle vs lock-in.
Length: metric coordinates (45 degree cone, depth D = 1 - y in [0,2]). Time: structure decay time T_d."""
import numpy as np
from scipy.sparse.csgraph import connected_components

P = dict(nD=8, nphi=8, shells=(0.15, 0.5, 1.2),    # surface grid; node departures d
         tanb=0.5, a0=0.18, kappa=0.4,              # cast aperture, minimum footprint, medium extinction
         rmin=0.1, rmax=0.9, hill=2,                # reflectance rho_A(sigma)
         eps=0.1, b=3.0, c=1.0, gam=1.0, nu=1e-3,   # node time scale, benefit, cost, effort penalty, floor
         k=3.0, Dsig=0.02, Du=0.0, lattice='cell',  # structure gain, surface diffusion, lattice coupling, node density
         B=False, chi0=0.2, Eon=0.3, Astar=4.0)     # Addition B: bridging floor, lit threshold, tent area scale

def build(p):
    nD, nphi = p['nD'], p['nphi']; dD = 2.0 / nD
    D = np.repeat((np.arange(nD) + 0.5) * dD, nphi); phi = np.tile(np.arange(nphi) * 2 * np.pi / nphi, nD)
    area = np.sqrt(2) * D * dD * 2 * np.pi / nphi                  # d-mu = sqrt(2) D dD dphi
    r = np.sqrt(2) * D                                             # unrolled cone: slant radius; angle phi/sqrt(2)
    dth = (phi[:, None] - phi[None, :] + np.pi) % (2 * np.pi) - np.pi
    dist = np.sqrt(np.maximum(r[:, None]**2 + r[None, :]**2 - 2 * np.outer(r, r) * np.cos(dth / np.sqrt(2)), 0))
    idx = np.arange(nD * nphi).reshape(nD, nphi); A = np.zeros((nD * nphi,) * 2)
    A[idx.ravel(), np.roll(idx, -1, 1).ravel()] = A[idx.ravel(), np.roll(idx, 1, 1).ravel()] = 1
    A[idx[:-1].ravel(), idx[1:].ravel()] = A[idx[1:].ravel(), idx[:-1].ravel()] = 1
    foot = np.tile(idx.ravel(), len(p['shells'])); d = np.repeat(p['shells'], nD * nphi)
    a = p['a0'] + d * p['tanb']                                    # footprint radius grows with departure
    K0 = np.exp(-dist[foot]**2 / (2 * a[:, None]**2)) * area[None, :] / (2 * np.pi * a[:, None]**2)
    K0 /= np.maximum(K0.sum(1, keepdims=True), 1.0)                # landing fraction <= 1; the rest washes past
    n = area[foot] / area.mean() if p['lattice'] == 'space' else np.ones(len(d))   # nodes per site
    return dict(D=D, phi=phi, area=area, A=A, foot=foot, d=d, K0=K0, att=np.exp(-p['kappa'] * d), n=n)

def fields(u, s, g, p):
    E = (g['K0'] * (g['att'] * g['n'] * u)[:, None]).sum(0) / g['area']             # irradiance per patch
    rho = p['rmin'] + (p['rmax'] - p['rmin']) * s**p['hill'] / (s**p['hill'] + 1); chi = 1.0
    if p['B']:                                                     # area of the connected lit cluster
        lit = E > p['Eon']; m, lab = connected_components(g['A'] * np.outer(lit, lit), directed=False)
        Acl = np.bincount(lab, weights=g['area'] * lit, minlength=m)[lab] * lit
        chi = p['chi0'] + (1 - p['chi0']) * (1 - np.exp(-Acl / p['Astar']))
    return E, rho * chi                                            # rho_eff <= rmax < 1, so rho_eff + alpha = 1 holds

def rhs(u, s, g, p):
    E, re = fields(u, s, g, p)
    r = g['att']**2 * (g['K0'] * re[None, :]).sum(1)               # own-cast return per unit cast (round trip)
    lap = 0.0
    if p['Du']: U = u.reshape(len(p['shells']), -1); lap = p['Du'] * (U @ g['A'] - U * g['A'].sum(1)).ravel()
    du = (u * (p['b'] * r - p['c'] - p['gam'] * u) + p['nu']) / p['eps'] + lap
    ds = p['k'] * (1 - re) * E - s + p['Dsig'] * (g['A'] @ s - g['A'].sum(1) * s)
    return du, ds, E, re, r

def run(p, u0, s0=0.0, T=30.0, dt=0.004):
    g = build(p); u = u0(g).astype(float); s = np.full(len(g['area']), float(s0)); resid = 0.0
    for _ in range(int(T / dt)):
        du, ds, E, re, r = rhs(u, s, g, p)
        M = (g['n'] * u).sum(); land = (E * g['area']).sum(); absb = (1 - re) * E * g['area']; back = (g['n'] * u * r).sum()
        resid = max(resid, abs(M - (M - land) - back - ((re * E * g['area']).sum() - back) - absb.sum()) / M)
        u = np.maximum(u + dt * du, 0); s = np.maximum(s + dt * ds, 0)
    top = g['D'] < 0.5
    return g, u, s, dict(M=M, dbar=(g['n'] * u * g['d']).sum() / M, L2=land / M, apex_abs=absb[top].sum() / absb.sum(),
                         apex_E_ratio=E[top].mean() / E[~top].mean(), sig_apex=s[top].mean(), sig_base=s[~top].mean(), energy_resid=resid)

def leading_eig(g, u, s, p, h=1e-6):                               # Jacobian of (u, sigma) at the end state
    x = np.r_[u, s]; N = len(u); F = lambda x: np.r_[rhs(x[:N], x[N:], g, p)[:2]]
    J = np.array([(F(x + h * e) - F(x - h * e)) / (2 * h) for e in np.eye(len(x))]).T
    ev = np.linalg.eigvals(J); off = J - np.diag(np.diag(J))
    return ev[np.argmax(ev.real)], off.min()

def tipping(p, sig=2.0):                                           # entry margin b*r - c versus tent coverage
    g = build(p); s = np.full(len(g['area']), sig); out = []
    for ns in range(1, p['nphi'] + 1):
        on = (g['phi'][g['foot']] < ns * 2 * np.pi / p['nphi'] - 1e-9) & (g['d'] < 1.0)
        u = np.where(on, 0.5, 0.0); i = np.where(on & (g['D'][g['foot']] > 1.8) & (g['d'] < 0.2))[0][0]
        out.append(round(float(p['b'] * rhs(u, s, g, p)[4][i] - p['c']), 2))
    return out

R = dict(eps=0.05, a=2.0, w=3.0, th=1.2, k=6.0, Dw=0.2, att=(0.95, 0.6), dsh=(0.15, 1.0),   # 4 sectors x 2 shells
         gc=np.inf, m=4, Jr=0.0, bc=0.0, kb=0.0)    # C1 gradient scale/steepness, reciprocal, loop, budget couplings

def ring(p, T=40.0, dt=5e-4, every=20):             # sectors q = 0,1,2,3 at 0,90,180,270 deg; loop 0 -> 270 -> 180 -> 90
    att = np.array(p['att'])[:, None]; d = np.array(p['dsh'])[:, None]; log = []
    U = np.array([[0.9, 0.1, 0.1, 0.1], [0.5, 0.05, 0.05, 0.05]]); s = np.array([1.5, 0.2, 0.2, 0.2])
    for n in range(int(T / dt)):
        E = (att * U).sum(0); grad = np.sqrt(((s - np.roll(s, 1))**2 + (s - np.roll(s, -1))**2) / 2)
        re = (0.1 + 0.8 * s**2 / (s**2 + 1)) * (1 / (1 + (grad / p['gc'])**p['m']) if np.isfinite(p['gc']) else 1.0)
        arg = (att * re * (p['a'] + p['w'] * E) + p['Jr'] * (np.roll(E, 1) + np.roll(E, -1))
               + p['bc'] * (np.roll(s, -1) - s) - p['kb'] * E.sum() - p['th'])      # roll(-1): sector q is driven by q+1
        if n % every == 0: log.append(np.r_[n * dt, U.sum(), (U * d).sum() / U.sum(), E])
        U += dt * (-U + 1 / (1 + np.exp(-np.clip(arg / p['Dw'], -60, 60)))) / p['eps']; s += dt * (p['k'] * (1 - re) * E - s)
    L = np.array(log); h = L[:, 0] > 0.6 * T; t, M, db, E = L[h, 0], L[h, 1], L[h, 2], L[h, 3:]
    out = dict(E_end=np.round(E[-1], 2).tolist(), amp=round(float(np.ptp(E, 0).max()), 2))
    q = int(np.argmax(np.ptp(E, 0))); e = E[:, q] - E[:, q].mean(); z = np.where((e[:-1] < 0) & (e[1:] >= 0))[0]
    if out['amp'] > 0.02 and len(z) > 3:
        Tp = np.mean(np.diff(t[z])); sl = slice(z[0], z[-1]); w = np.exp(-2j * np.pi * t[sl] / Tp)
        ph = [np.angle(((E[sl, j] - E[sl, j].mean()) * w).sum()) for j in range(4)]
        Mz = M[sl] - M[sl].mean(); zc = np.where((Mz[:-1] < 0) & (Mz[1:] >= 0))[0]
        out.update(period=round(float(Tp), 2), lead_vs_q=[round(float(((ph[j] - ph[q]) / (2 * np.pi)) % 1), 2) if np.ptp(E[:, j]) > 0.02
                   else None for j in range(4)], ripple_M=round(float(np.ptp(M) / M.mean()), 2),
                   ripple_dbar=round(float(np.ptp(db) / db.mean()), 2), M_period_over_T=round(float(np.mean(np.diff(t[sl][zc])) / Tp), 2))
    return out

if __name__ == "__main__":
    f = lambda o: {k: (round(float(v), 4) if k != 'energy_resid' else float(f"{v:.1e}")) for k, v in o.items()}
    uni = lambda g: np.full(len(g['d']), 0.5)
    seed = lambda g: np.where((g['D'][g['foot']] > 1.5) & (g['phi'][g['foot']] < 0.1), 1.0, 0.0)
    band = lambda g: np.where(g['D'][g['foot']] > 1.0, 1.0, 0.0)
    for lat in ('cell', 'space'):
        g, u, s, o = run(dict(P, lattice=lat), uni); ev, off = leading_eig(g, u, s, dict(P, lattice=lat))
        print(f"S1 baseline, lattice={lat}:", f(o), f"leading eig={ev:.3f} min off-diagonal={off:.1e}")
    PB = dict(P, B=True)
    for name, u0, s0 in [("S2a narrow seed, built surface", seed, 2.0), ("S2b broad band, built surface", band, 2.0),
                         ("S2c broad band, unworked surface", band, 0.0), ("S2d uniform, unworked surface", uni, 0.0)]:
        print(f"{name:34s}", f(run(PB, u0, s0=s0, T=12.0)[3]))
    print("S2 entry margin b*r-c for 1..8 lit sectors, b=3, 2, 1.7:", tipping(PB), tipping(dict(PB, b=2.0)), tipping(dict(PB, b=1.7)),
          "| without bridging, b=3:", tipping(P))
    for name, ch in [("S3a no C (lock-in)", {}), ("S3b C1, narrow coalition", dict(gc=2.0)), ("S3c C1 too strong", dict(gc=1.2)),
                     ("S3d C1 + loop, can spread", dict(gc=2.0, bc=1.0)), ("S3e C1 + loop + budget", dict(gc=2.0, bc=1.0, kb=0.6)),
                     ("S3f loop + budget, no C1", dict(bc=1.0, kb=0.6)), ("S3g C1 + reciprocal + budget", dict(gc=2.0, Jr=1.0, kb=0.6))]:
        print(f"{name:30s}", ring(dict(R, **ch)))
