"""Obelisk (A+) synthetic testbed v2. All quantities dimensionless. Strictly synthetic: no data, no fitting.
Unified tier: 64-patch cone surface, lattice uniform in space, thresholded nodes, switches for
  B (bridging: area | span | fiedler), C1 (az | full2d), C2 (bc), budget (kb), moment field (even | twist),
  vertical alignment (band, bV), opposition O1 (second cast um that erodes structure).
Reduced tier: 4-pole ring and single patch, used for exact Jacobians and Hopf thresholds.
Length: metric coordinates (45 degree cone, depth D = 1 - y in [0,2]). Time: structure decay time T_d."""
import sys, numpy as np
from multiprocessing import Pool
from scipy.optimize import fsolve
from scipy.sparse.csgraph import connected_components

P = dict(nD=8, nphi=8, shells=(0.15, 0.5, 1.2), tanb=0.5, a0=0.18, kappa=0.4, lattice='space',
         rmin=0.1, rmax=0.9, hill=2, eps=0.05, a=2.0, w=3.0, th=1.2, Dw=0.2, k=6.0, Dsig=0.02, Du=0.0,
         B='off', chi0=0.2, Eon=0.3, Astar=4.0,            # bridging form, floor, lit threshold, tent area scale
         c1='off', gc=2.0, m=4, bc=0.0, kb=0.0,            # C1 mode and scale, C2 loop coupling, budget
         mom='off', gM=0.5, mM=4, bM=0.0, delta=np.pi / 2,  # moment field: even penalty or twisted dipole drive
         vert='off', gV=0.5, mV=4, tau_up=0.4, tau_dn=1.4, s0=0.1, bV=0.0, bG=0.0,   # vertical band; support from below, guidance from above
         O1=False, am=2.0, km=0.0, wx=0.0)                 # opposition: own-return term, erosion gain, cross-suppression

S = lambda x: 1 / (1 + np.exp(-np.clip(x, -60, 60)))


def build(p):
    nD, nphi = p['nD'], p['nphi']; dD = 2.0 / nD
    D = np.repeat((np.arange(nD) + 0.5) * dD, nphi); phi = np.tile(np.arange(nphi) * 2 * np.pi / nphi, nD)
    area = np.sqrt(2) * D * dD * 2 * np.pi / nphi                 # d-mu = sqrt(2) D dD dphi
    r = np.sqrt(2) * D                                            # unrolled cone: slant radius, angle phi/sqrt(2)
    dth = (phi[:, None] - phi[None, :] + np.pi) % (2 * np.pi) - np.pi
    dist = np.sqrt(np.maximum(r[:, None]**2 + r[None, :]**2 - 2 * np.outer(r, r) * np.cos(dth / np.sqrt(2)), 0))
    idx = np.arange(nD * nphi).reshape(nD, nphi); I = idx.ravel()
    up, dn = np.roll(idx, -1, 1).ravel(), np.roll(idx, 1, 1).ravel()          # phi+ (upstream), phi- (downstream)
    ab, be = np.vstack([idx[:1], idx[:-1]]).ravel(), np.vstack([idx[1:], idx[-1:]]).ravel()   # toward apex, toward base
    A = np.zeros((nD * nphi,) * 2); A[I, up] = A[I, dn] = A[I, ab] = A[I, be] = 1; A = np.maximum(A, A.T); np.fill_diagonal(A, 0)
    A2 = np.maximum(A, ((dist < 0.35) & (dist > 0)).astype(float))             # contiguity plus apex shortcuts
    foot = np.tile(I, len(p['shells'])); d = np.repeat(p['shells'], nD * nphi)
    a = p['a0'] + d * p['tanb']
    K0 = np.exp(-dist[foot]**2 / (2 * a[:, None]**2)) * area[None, :] / (2 * np.pi * a[:, None]**2)
    K0 /= np.maximum(K0.sum(1, keepdims=True), 1.0)               # landing fraction <= 1; the rest washes past
    n = area[foot] / area.mean() if p['lattice'] == 'space' else np.ones(len(d))
    return dict(D=D, phi=phi, area=area, A=A, A2=A2, deg=A.sum(1), up=up, dn=dn, ab=ab, be=be, foot=foot, d=d, K0=K0,
                att=np.exp(-p['kappa'] * d), n=n, ia=area.mean() / area, abar=area.mean(), sec=I % nphi,
                f1=(1 + d)**-2.0, dist=dist)


def bridging(E, g, p, info=False):
    if p['B'] == 'off': return 1.0
    lit = E > p['Eon']; chi = np.full(len(E), p['chi0']); lam2 = 0.0; ncl = 0
    if lit.any():
        Al = g['A2'] * np.outer(lit, lit); ncl, lab = connected_components(Al, directed=False)
        areas = np.bincount(lab, weights=g['area'] * lit, minlength=ncl); gain = 1 - np.exp(-areas[lab] / p['Astar'])
        if p['B'] in ('span', 'fiedler') or info:
            fac = np.ones(ncl); big = int(np.argmax(areas))
            for c in np.unique(lab[lit]):
                mem = np.where((lab == c) & lit)[0]
                if p['B'] == 'span': fac[c] = (len(np.unique(g['sec'][mem])) / p['nphi'])**2
                if (p['B'] == 'fiedler' or (info and c == big)) and len(mem) > 2:
                    Ls = -Al[np.ix_(mem, mem)]; np.fill_diagonal(Ls, -Ls.sum(1)); l2 = np.linalg.eigvalsh(Ls)[1]
                    if c == big: lam2 = l2 * len(mem)
                    if p['B'] == 'fiedler': fac[c] = min(1.0, l2 * len(mem) / np.pi**2)
            gain = fac[lab] if p['B'] == 'span' else gain * fac[lab]
        ncl = len(np.unique(lab[lit])); chi = p['chi0'] + (1 - p['chi0']) * gain * lit
    return (chi, ncl, lam2, lit) if info else chi


def rhs(up, um, s, g, p):
    wgt = g['att'] * g['n']; K0 = g['K0']
    E = (wgt * up) @ K0 * g['ia']; Em = (wgt * um) @ K0 * g['ia'] if p['O1'] else np.zeros_like(E)
    rho = p['rmin'] + (p['rmax'] - p['rmin']) * s**p['hill'] / (s**p['hill'] + 1); Gam = np.ones_like(s)
    if p['c1'] != 'off':                                          # even local gradient penalty
        g2 = ((s - s[g['up']])**2 + (s - s[g['dn']])**2) / 2
        if p['c1'] == 'full2d': g2 = (2 * g2 + (s - s[g['ab']])**2 + (s - s[g['be']])**2) / 4
        Gam = Gam / (1 + (np.sqrt(g2) / p['gc'])**p['m'])
    if p['vert'] == 'band':                                       # one-sided log-ratio band: only the over-built side pays
        ls = np.log(s + p['s0'])
        ex = np.maximum(0, ls - ls[g['be']] - p['tau_up']) + np.maximum(0, ls - ls[g['ab']] - p['tau_dn'])
        Gam = Gam / (1 + (ex / p['gV'])**p['mV'])
    M1 = (s * g['area'] * np.exp(-1j * g['phi'])).sum() / g['area'].sum()
    M2 = (s * g['area'] * np.exp(-2j * g['phi'])).sum() / g['area'].sum()
    if p['mom'] == 'even': Gam = Gam / (1 + (np.hypot(abs(M1), abs(M2)) / p['gM'])**p['mM'])
    re = rho * Gam * bridging(E + Em, g, p)                       # every factor <= 1, so rho_eff + alpha = 1
    r = g['att']**2 * (K0 @ re)                                   # own-cast return per unit cast (round trip)
    odd = (p['bc'] * (s[g['up']] - s) + p['bV'] * (s[g['be']] - s) + p['bG'] * (s[g['ab']] - s))[g['foot']]
    if p['mom'] == 'twist': odd = odd + 2 * p['bM'] * g['f1'] * np.real(M1 * np.exp(1j * (g['phi'][g['foot']] + p['delta'])))
    com = odd - p['kb'] * 4 * ((E + Em) * g['area']).sum() / g['area'].sum() - p['th']
    dup = (-up + S((r * (p['a'] + p['w'] * (K0 @ E)) - p['wx'] * r * (K0 @ Em) + com) / p['Dw'])) / p['eps']
    dum = (-um + S((r * (p['am'] + p['w'] * (K0 @ Em)) - p['wx'] * r * (K0 @ E) + com) / p['Dw'])) / p['eps'] if p['O1'] else 0 * um
    if p['Du']:
        lap = lambda u: p['Du'] * ((u.reshape(len(p['shells']), -1) @ g['A']) - u.reshape(len(p['shells']), -1) * g['deg']).ravel()
        dup = dup + lap(up); dum = dum + (lap(um) if p['O1'] else 0)
    ds = p['k'] * (1 - re) * E - p['km'] * (1 - re) * Em * s - s + p['Dsig'] * g['abar'] * (g['A'] @ s - g['deg'] * s) / g['area']
    return dup, dum, ds, dict(E=E, Em=Em, re=re, r=r, rho=rho)


def start(g, p, init):
    secf, Df, sec, D = g['sec'][g['foot']], g['D'][g['foot']], g['sec'], g['D']
    if init == 'pole': up, s = np.where(secf == 0, .9, .1), np.where(sec == 0, 1.5, .2)
    elif init == 'poles4': up, s = np.where(secf % 2 == 0, .9, .1), np.where(sec % 2 == 0, 1.5, .2)
    elif init == 'base': up, s = np.where(Df > 1, .9, .1), np.where(D > 1, 1.5, .2)
    else: up, s = np.full(len(Df), .9), np.full(len(D), 2.0)       # 'built'
    um = np.full(len(Df), 0.3) if p['O1'] else np.zeros(len(Df))
    return up.astype(float), um, s.astype(float)


def sim(p, T=16.0, dt=0.004, every=5, init='pole'):
    g = build(p); up, um, s = start(g, p, init); nphi = p['nphi']; Nn = g['n'].sum(); resid = 0.0; clips = 0; log = []
    W = g['area'] / g['area'].sum(); top = g['D'] < 0.5; Sg = np.array([W * (g['sec'] == q) * nphi for q in range(nphi)])
    for it in range(int(T / dt)):
        dup, dum, ds, f = rhs(up, um, s, g, p)
        if it % every == 0:
            u = up + um; nu_ = g['n'] * u; M = nu_.sum(); Et = f['E'] + f['Em']; land = Et * g['area'] / g['abar']
            Ln = (nu_ * g['att'] * g['K0'].sum(1)).sum(); retn = (nu_ * f['r']).sum(); retp = (f['re'] * ((nu_ * g['att']**2) @ g['K0'])).sum()
            resid = max(resid, (abs(Ln - land.sum()) + abs(retn - retp)) / M); ab_ = (1 - f['re']) * land
            log.append(np.r_[it * dt, (g['n'] * up).sum(), (g['n'] * um).sum(), (nu_ * g['d']).sum() / M, (W * (1 - f['rho'] / p['rmax'])).sum(),
                             (Et * W)[top].sum() / W[top].sum(), (Et * W)[~top].sum() / W[~top].sum(), ab_[top].sum() / max(ab_.sum(), 1e-12),
                             (W * s).sum(), Sg @ Et])
        up = up + dt * dup; um = um + dt * dum; s2 = s + dt * ds; clips += int((s2 < 0).sum()); s = np.maximum(s2, 0)
    L = np.array(log); t = L[:, 0]; h = t > 0.6 * T; Mt = L[:, 1] + L[:, 2]; lnG = np.log(L[:, 4]); Es = L[h, 9:]; th_ = t[h]
    i0, i1 = np.searchsorted(t, 0.05), np.searchsorted(t, 1.0)
    o = dict(L2=Mt[h].mean() / Nn, net=((L[h, 1] - L[h, 2]) / Mt[h]).mean(), dbar=L[h, 3].mean(), rip_d=np.ptp(L[h, 3]) / L[h, 3].mean(),
             rip_M=np.ptp(Mt[h]) / Mt[h].mean(), Eap_ba=L[h, 5].mean() / max(L[h, 6].mean(), 1e-9), amp_ap=np.ptp(L[h, 5]),
             apex_abs=L[h, 7].mean(), sig=L[h, 8].mean(), rip_sig=np.ptp(L[h, 8]) / max(L[h, 8].mean(), 1e-9),
             sig_ap=s[top].mean(), sig_ba=s[~top].mean(), L3_early=-(lnG[i1] - lnG[i0]) / (t[i1] - t[i0]),
             L3_rms=np.std(-np.gradient(lnG[h], th_)), resid=resid, clips=clips)
    amp = np.ptp(Es, 0); q = int(np.argmax(amp)); o['amp'] = amp.max(); o['period'] = np.nan; o['leads'] = None
    if o['L2'] < 0.03: o['label'] = 'collapse'
    elif amp.max() > 0.1:
        o['label'] = 'cycle'; e = Es[:, q] - Es[:, q].mean(); z = np.where((e[:-1] < 0) & (e[1:] >= 0))[0]
        if len(z) > 3:
            Tp = np.mean(np.diff(th_[z])); sl = slice(z[0], z[-1]); wv = np.exp(-2j * np.pi * th_[sl] / Tp); o['period'] = Tp
            ph = [np.angle(((Es[sl, j] - Es[sl, j].mean()) * wv).sum()) for j in range(0, nphi, 2)]
            if amp[::2].min() > 0.2 * amp.max():
                ld = [((x - ph[0]) / (2 * np.pi)) % 1 for x in ph]; o['leads'] = [round(float(x), 2) for x in ld]
                er = max(abs(((ld[j] - j / 4 + .5) % 1) - .5) for j in range(4)); ip = max(abs(((x + .5) % 1) - .5) for x in ld)
                o['label'] = 'rotating' if er < 0.1 else ('in-phase' if ip < 0.1 else 'cycle')
    else: o['label'] = 'lock-in all-on' if Es.mean(0).min() > 0.5 * Es.mean(0).max() else 'lock-in partial'
    return o


def leading_eig(p, h=1e-6):                                      # leading eigenvalue at the symmetric built state
    g = build(p); up, um, s = start(g, p, 'built'); N = len(up)
    for _ in range(4000): dup, dum, ds, _f = rhs(up, um, s, g, p); up += .004 * dup; s = np.maximum(s + .004 * ds, 0)
    F = lambda x: np.r_[rhs(x[:N], um, x[N:], g, p)[0], rhs(x[:N], um, x[N:], g, p)[2]]; x = np.r_[up, s]
    J = np.array([(F(x + h * e) - F(x - h * e)) / (2 * h) for e in np.eye(len(x))]).T; ev = np.linalg.eigvals(J)
    return ev[np.argmax(ev.real)]


def bridge_static(p0):                                           # apex bridge test: fixed built structure, prescribed casts
    rows = []
    for form in ('area', 'span', 'fiedler'):
        p = dict(p0, B=form); g = build(p); secf, Df = g['sec'][g['foot']], g['D'][g['foot']]; s = np.full(len(g['area']), 2.0)
        cols = secf % 2 == 0; near = g['d'] < 1.0; ref = (g['sec'] == 0) & (g['D'] > 1)
        cfg = {'a: 4 pole columns, base half': cols & (Df > 1), 'b: 4 pole columns, full height': cols,
               'c: (a) + apex band, all sectors': (cols & (Df > 1)) | (Df < 0.5), 'd: (a) + one base ring': (cols & (Df > 1)) | (np.abs(Df - 1.125) < .01),
               'e: (a) + top ring only': (cols & (Df > 1)) | (Df < 0.25), 'f: 4 pole columns, D > 0.75': cols & (Df > 0.75),
               'g: 4 pole columns, D > 0.5': cols & (Df > 0.5), 'h: all nodes': np.ones(len(Df), bool)}
        base = None
        for name, on in cfg.items():
            u = (on & near).astype(float); E = (g['att'] * g['n'] * u) @ g['K0'] * g['ia']; chi, ncl, lam2, lit = bridging(E, g, p, info=True)
            M = (g['n'] * u).sum(); x = chi[ref].mean(); base = base or (M, x)
            rows.append((form, name, M, ncl, (g['area'] * lit).sum() / g['area'].sum(), lam2, x, (x - base[1]) / (M - base[0]) if M > base[0] else 0.0))
    return rows


# ---------------- reduced tier: 4-pole ring (sectors 0,90,180,270; loop 0 -> 270 -> 180 -> 90) and single patch ----------------
R = dict(eps=0.05, a=2.0, w=3.0, th=1.2, k=6.0, Dw=0.2, gc=np.inf, m=4, bc=0.0, kb=0.0, bM=0.0, delta=np.pi / 2,
         O1=False, am=2.0, km=0.0, weak=False)


def ring_rhs(U, V, s, p):
    th4 = np.arange(4) * np.pi / 2; rho = 0.1 + 0.8 * s**2 / (s**2 + 1)
    gr = np.sqrt(((s - np.roll(s, 1))**2 + (s - np.roll(s, -1))**2) / 2)
    re = rho * (1 / (1 + (gr / p['gc'])**p['m']) if np.isfinite(p['gc']) else 1.0)
    F = 0.5 * p['bM'] * np.real((s * np.exp(-1j * th4)).sum() * np.exp(1j * (th4 + p['delta'])))      # twisted dipole field
    com = p['bc'] * (np.roll(s, -1) - s) + F - p['kb'] * (U + V).sum() - p['th']
    dU = (-U + S((re * (p['a'] + p['w'] * U) + com) / p['Dw'])) / p['eps']
    dV = (-V + S((((1 - rho) if p['weak'] else re) * (p['am'] + p['w'] * V) + com) / p['Dw'])) / p['eps'] if p['O1'] else 0 * V
    return dU, dV, p['k'] * (1 - re) * U - p['km'] * (1 - re) * V * s - s


def ring(p, U0, s0, V0=None, T=30.0, dt=5e-4, every=20):
    U, s = np.array(U0, float), np.array(s0, float); V = np.zeros(4) if V0 is None else np.array(V0, float); log = []
    for n in range(int(T / dt)):
        dU, dV, ds = ring_rhs(U, V, s, p)
        if n % every == 0: log.append(np.r_[n * dt, U, V, s])
        U, V, s = U + dt * dU, V + dt * dV, np.maximum(s + dt * ds, 0)
    L = np.array(log); h = L[:, 0] > 0.6 * T; t, Uh, Vh, sh = L[h, 0], L[h, 1:5], L[h, 5:9], L[h, 9:]
    o = dict(U=np.round(Uh.mean(0), 2).tolist(), V=np.round(Vh.mean(0), 2).tolist(), s=np.round(sh.mean(0), 2).tolist(), amp=round(float(np.ptp(Uh, 0).max()), 2))
    q = int(np.argmax(np.ptp(Uh, 0))); e = Uh[:, q] - Uh[:, q].mean(); z = np.where((e[:-1] < 0) & (e[1:] >= 0))[0]
    if o['amp'] > 0.02 and len(z) > 3:
        Tp = np.mean(np.diff(t[z])); sl = slice(z[0], z[-1]); wv = np.exp(-2j * np.pi * t[sl] / Tp)
        ph = [np.angle(((Uh[sl, j] - Uh[sl, j].mean()) * wv).sum()) if np.ptp(Uh[:, j]) > 0.02 else np.nan for j in range(4)]
        o.update(period=round(float(Tp), 3), leads=[None if np.isnan(x) else round(float(((x - ph[q]) / (2 * np.pi)) % 1), 2) for x in ph])
    return o


def patch_rhs(y, p):                                             # one patch: constructive U, oppositional V, structure s
    U, V, s = y; rho = 0.1 + 0.8 * s**2 / (s**2 + 1); rm = (1 - rho) if p['weak'] else rho
    return np.array([(-U + S((rho * (p['a'] + p['w'] * U) - p['kb'] * (U + V) - p['th']) / p['Dw'])) / p['eps'],
                     (-V + S((rm * (p['am'] + p['w'] * V) - p['kb'] * (U + V) - p['th']) / p['Dw'])) / p['eps'],
                     p['k'] * (1 - rho) * U - p['km'] * (1 - rho) * V * s - s])


def patch(p, y0=(0.9, 0.3, 1.5), T=40.0, dt=5e-4):
    y = np.array(y0, float); log = []
    for n in range(int(T / dt)):
        if n % 20 == 0: log.append(np.r_[n * dt, y])
        y = y + dt * patch_rhs(y, p); y[2] = max(y[2], 0)
    L = np.array(log); h = L[:, 0] > 0.6 * T; Y = L[h, 1:]; amp = np.ptp(Y, 0); t = L[h, 0]
    yf = fsolve(lambda y: patch_rhs(y, p), Y.mean(0), xtol=1e-12); hh = 1e-6
    J = np.array([(patch_rhs(yf + hh * e, p) - patch_rhs(yf - hh * e, p)) / (2 * hh) for e in np.eye(3)]).T; ev = np.linalg.eigvals(J)
    o = dict(mean=np.round(Y.mean(0), 2).tolist(), amp=np.round(amp, 2).tolist(), fp=np.round(yf, 2).tolist(),
             eig=np.round(ev[np.argsort(-ev.real)], 2).tolist(), signs=np.sign(np.round(J, 6)).astype(int).tolist())
    if amp[0] > 0.02:
        e = Y[:, 0] - Y[:, 0].mean(); z = np.where((e[:-1] < 0) & (e[1:] >= 0))[0]
        if len(z) > 3:
            Tp = np.mean(np.diff(t[z])); sl = slice(z[0], z[-1]); wv = np.exp(-2j * np.pi * t[sl] / Tp)
            ph = [np.angle(((Y[sl, j] - Y[sl, j].mean()) * wv).sum()) for j in range(3)]
            o.update(period=round(float(Tp), 2), V_lag_U=round(float(((ph[0] - ph[1]) / (2 * np.pi)) % 1), 2), s_lag_U=round(float(((ph[0] - ph[2]) / (2 * np.pi)) % 1), 2))
    return o


def hopf_check():                                                # twisted dipole versus local loop, near the fold
    p = dict(R, Dw=1.0, th=2.2); one = lambda y: np.array([c[0] for c in ring_rhs(np.full(4, y[0]), np.zeros(4), np.full(4, y[1]), p)])[[0, 2]]
    ys = fsolve(one, [0.6, 1.5], xtol=1e-12); h = 1e-6
    def f1(y):                                                   # single-sector map with neighbours frozen at the uniform state
        U = np.full(4, ys[0]); s = np.full(4, ys[1]); U[0], s[0] = y; dU, _, ds = ring_rhs(U, np.zeros(4), s, p); return np.array([dU[0], ds[0]])
    J = np.array([(f1(ys + h * e) - f1(ys - h * e)) / (2 * h) for e in np.eye(2)]).T; tr, det = np.trace(J), np.linalg.det(J)
    rho = 0.1 + 0.8 * ys[1]**2 / (ys[1]**2 + 1); Sv = S((rho * (p['a'] + p['w'] * ys[0]) - p['th']) / p['Dw']); q = Sv * (1 - Sv) / (p['Dw'] * p['eps'])
    x_loc = tr**2 / 2 * (1 + np.sqrt(1 + 4 * det / tr**2)); x_tw = abs(tr) * np.sqrt(det); out = []
    rng = np.random.default_rng(1)
    for name, key, xc, wc in (('local loop (C2)', 'bc', x_loc, x_loc / abs(tr)), ('twisted dipole, 90 deg', 'bM', x_tw, np.sqrt(det))):
        bcrit = xc / (J[1, 0] * q)
        for f in (0.9, 1.1):
            o = ring(dict(p, **{key: f * bcrit}), ys[0] + 0.01 * rng.standard_normal(4), ys[1] + 0.01 * rng.standard_normal(4), T=60.0)
            out.append((name, round(float(bcrit), 3), round(float(2 * np.pi / wc), 3), f, o['amp'], o.get('period'), o.get('leads')))
    return dict(state=np.round(ys, 3).tolist(), tr=round(float(tr), 3), det=round(float(det), 3)), out


def job(a): return a[0], sim(dict(P, **a[1]), **a[2])


def table(title, jobs, pool):
    print(f"\n== {title} ==")
    print(f"{'case':40s} {'label':16s} {'L2':>5s} {'net':>6s} {'dbar':>5s} {'rip_d':>6s} {'rip_M':>6s} {'period':>6s} {'Eap/ba':>6s} {'amp_ap':>6s} {'apexab':>6s} {'sig':>5s} {'rip_s':>5s} {'L3ear':>6s} {'L3rms':>6s} {'resid':>8s} leads")
    for name, o in pool.map(job, jobs):
        print(f"{name:40s} {o['label']:16s} {o['L2']:5.2f} {o['net']:6.2f} {o['dbar']:5.2f} {o['rip_d']:6.2f} {o['rip_M']:6.2f} {o['period']:6.2f} {o['Eap_ba']:6.2f} "
              f"{o['amp_ap']:6.2f} {o['apex_abs']:6.3f} {o['sig']:5.2f} {o['rip_sig']:5.2f} {o['L3_early']:6.2f} {o['L3_rms']:6.2f} {o['resid']:8.1e} {o['leads']}", flush=True)


CYC = dict(bc=1.0, kb=0.3)                                        # unified rotating baseline: directed loop plus budget

if __name__ == "__main__":
    K, BU, BA, P4 = dict(T=40.0), dict(T=40.0, init='built'), dict(T=40.0, init='base'), dict(T=40.0, init='poles4')
    O = lambda am, km, **k: dict(O1=True, am=am, km=km, **k); BA2 = dict(T=80.0, init='base'); TB = dict(vert='band', tau_up=.2, tau_dn=.5)
    print("== reduced: O1 single patch, reactive opposition (rows U, V, sigma) ==")
    for kb, am, km in ((0, 2.0, 2.0), (0, 2.0, 6.0), (0, 1.0, 6.0), (.3, 2.0, 2.0), (.3, 2.0, 6.0), (.3, 1.4, 2.0), (.3, 1.4, 6.0), (.3, 1.0, 6.0)):
        print(f"kb={kb} am={am} km={km}:", patch(dict(R, O1=True, am=am, km=km, kb=kb)))
    print("== reduced: O1 single patch, weakness-fed opposition ==")
    for am, km, y0 in ((2.0, 2.0, (.9, .3, 1.5)), (2.0, 2.0, (.3, .9, .3)), (4.0, 0.5, (.9, .3, 1.5)), (4.0, 6.0, (.9, .3, 1.5))):
        o = patch(dict(R, O1=True, weak=True, am=am, km=km, kb=.3), y0=y0); print(f"am={am} km={km} start={y0}:", {k: o[k] for k in ('mean', 'amp', 'eig', 'signs')})
    print("== reduced: Hopf thresholds on the 4-pole ring (name, threshold, predicted period, factor, amplitude, period, leads) ==")
    st, rows = hopf_check(); print(st); [print(r) for r in rows]
    with Pool(1) as pool:
        table("unified baseline (start: one pole)", [("no C terms", {}, K), ("C1 az gc=2.5", dict(c1='az', gc=2.5), K), ("C1 az gc=2.0", dict(c1='az', gc=2.0), K),
              ("budget 0.3 only", dict(kb=.3), K), ("C2 + budget 0.2", dict(bc=1.0, kb=.2), K), ("C2 + budget 0.3 (CYC)", CYC, K),
              ("C2 bc=2 + budget 0.3", dict(bc=2.0, kb=.3), K), ("C1 az gc=1 + CYC", dict(c1='az', gc=1.0, **CYC), K)], pool)
        table("Task 1: opposition", [("no O1, built (reference)", {}, BU), ("O1 am=2 km=2 (pole)", O(2, 2), K), ("O1 am=2 km=6, built", O(2, 6), BU), ("O1 am=2 km=12, built", O(2, 12), BU),
              ("O1 am=1.4 km=12, built", O(1.4, 12), BU), ("O1 am=1.4 km=24, built", O(1.4, 24), BU), ("O1 am=1.4 km=6 kb=0.2, built", O(1.4, 6, kb=.2), BU),
              ("O1 am=1.4 km=2 + CYC", O(1.4, 2, **CYC), K), ("O2 four poles, budget 0.3", dict(kb=.3), P4), ("O2 four poles + CYC", CYC, P4)], pool)
        table("Task 2.1: moment field", [("even m=4 gM=2", dict(mom='even', gM=2.0), K), ("even m=4 gM=0.7", dict(mom='even', gM=.7), K), ("even m=4 gM=0.2", dict(mom='even', gM=.2), K),
              ("even m=1 gM=1", dict(mom='even', mM=1, gM=1.0), K), ("even m=1 gM=0.2", dict(mom='even', mM=1, gM=.2), K), ("even m=4 gM=0.2, built", dict(mom='even', gM=.2), BU),
              ("even m=4 gM=0.5 + CYC", dict(mom='even', gM=.5, **CYC), K), ("twist 90 bM=4, no budget", dict(mom='twist', bM=4.0), K), ("twist 90 bM=1 + budget", dict(mom='twist', bM=1.0, kb=.3), K),
              ("twist 90 bM=4 + budget", dict(mom='twist', bM=4.0, kb=.3), K), ("twist 90 bM=10 + budget", dict(mom='twist', bM=10.0, kb=.3), K),
              ("twist 135 bM=4 + budget", dict(mom='twist', bM=4.0, delta=3 * np.pi / 4, kb=.3), K)], pool)
        table("Task 2.2: vertical alignment (start: base half)", [("none", {}, BA), ("raw 2D C1 gc=0.5", dict(c1='full2d', gc=.5), BA), ("raw 2D C1 gc=0.3 + budget", dict(c1='full2d', gc=.3, kb=.3), BA),
              ("band, tolerance 0/0", dict(vert='band', tau_up=0, tau_dn=0, gV=.2), BA), ("band, tolerance 0.2/0.5", TB, BA), ("band + budget", dict(kb=.3, **TB), BA2),
              ("smoothing bL=0.5 + budget", dict(bV=.5, bG=.5, kb=.3), BA2), ("smoothing bL=1 + band + budget", dict(bV=1, bG=1, kb=.3, **TB), BA2),
              ("band + CYC (start: pole)", dict(**TB, **CYC), K), ("raw 2D gc=0.5 + CYC (start: pole)", dict(c1='full2d', gc=.5, **CYC), K)], pool)
        table("Task 2.3: bridging forms, dynamic", [("CYC, B off", CYC, K), ("CYC, B area chi0=0.2", dict(B='area', **CYC), K), ("CYC, B area chi0=0.6", dict(B='area', chi0=.6, **CYC), K),
              ("CYC, B span chi0=0.6", dict(B='span', chi0=.6, **CYC), K), ("CYC, B knit chi0=0.6", dict(B='fiedler', chi0=.6, **CYC), K),
              ("four poles + CYC, B off", CYC, P4), ("four poles + CYC, B span chi0=0.2", dict(B='span', **CYC), P4), ("four poles + CYC, B area chi0=0.2", dict(B='area', **CYC), P4)], pool)
    print("\n== Task 2.3: apex bridge, static (form, casts, total cast, clusters, lit area share, n*lambda2 of largest cluster, chi at base poles, d chi / d cast) ==")
    for r in bridge_static(P): print(f"{r[0]:8s} {r[1]:34s} M={r[2]:6.1f} clusters={r[3]} lit={r[4]:.3f} n*lam2={r[5]:6.2f} chi={r[6]:.3f} dchi/dM={r[7]:.4f}")
    print("\n== leading eigenvalue of the full Jacobian at the symmetric built state (256 variables) ==")
    for nm, pp in (("no extra term", {}), ("even moment", dict(mom='even', gM=.2)), ("vertical band", TB), ("C1 az", dict(c1='az', gc=1.0)), ("C1 raw 2D", dict(c1='full2d', gc=1.0))):
        print(f"{nm:16s}", np.round(leading_eig(dict(P, **pp)), 4))
