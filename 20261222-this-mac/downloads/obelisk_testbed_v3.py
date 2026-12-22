"""Obelisk closed boundary law: synthetic testbed v3. All quantities dimensionless. Strictly synthetic: no data, no fitting.
State per lattice site: u+ (constructive), u- (oppositional), with u+ + u- <= 1 (the rest is apathy), fatigue h+, h-.
State per surface patch: plastic structure p (new, erodible) and crystal structure c (old, not erodible).
No directed loop, no moment field, no global budget: any rotation comes from seam contest, exhaustion and migration.
Geometries: a perimeter ring at depth D, and the 64-patch cone (metric coordinates, 45 degrees, D = 1 - y in [0,2])."""
import numpy as np
from scipy.sparse.csgraph import connected_components

P = dict(tanb=0.5, a0=0.18, kappa=0.4, shells=(0.15, 0.5), rmin=0.1, rmax=0.9, hill=2,
         eps=0.05, a=2.0, am=3.0, w=3.0, th=1.2, Dw=0.2,   # node time scale, own return (+, -), coalition gain, threshold, width
         k=6.0, km=8.0, Dsig=0.02,                         # build gain, erosion gain, surface diffusion of plastic
         zeta=1.0,                                         # collision loss on contested ground
         kc=1.0, mus=0.5, mux=1.0, muc=0.02, Eh=0.3, Eq=0.3, s0=0.1,  # crystallization; softening when abandoned / when exposed; crystal decay
         etap=1.0, etam=0.5, zh=3.0, Th=2.0,               # fatigue sensitivity (+, -), fatigue per unit burn, recovery time
         mu=5.0, Cp=1.0, Cm=1.0, bc=0.0,                   # migration mobility; capacity of each side; optional directed bias (off)
         band=False, tau_up=0.2, tau_dn=0.5, gV=0.5, mV=4,  # vertical alignment band (Part 3)
         B='off', chi0=0.6, Eon=0.3)                       # broad tent, span form (Part 3)

S = lambda x: 1 / (1 + np.exp(-np.clip(x, -60, 60)))


def finish(p, D, phi, area, dist, A, sec, ab, be, nsec, planar, up):
    I = np.arange(len(D)); ns = len(p['shells']); foot = np.tile(I, ns); d = np.repeat(p['shells'], len(D)); a = p['a0'] + d * p['tanb']
    K0 = np.exp(-dist[foot]**2 / (2 * a[:, None]**2)) * area[None, :]
    K0 /= np.maximum(K0.sum(1, keepdims=True), 2 * np.pi * a[:, None]**2) if planar else K0.sum(1, keepdims=True)   # cone: a footprint that misses is lost
    As = np.kron(np.eye(ns), A)                                   # migration links: same shell, adjacent foot patches
    return dict(D=D, phi=phi, area=area, A=A, As=As, deg=A.sum(1), ab=ab, be=be, up=up, foot=foot, d=d, K0=K0, att=np.exp(-p['kappa'] * d),
                n=area[foot] / area.mean(), ia=area.mean() / area, abar=area.mean(), sec=sec, nsec=nsec)


def ring(p, N=16, D=1.5):                                         # perimeter at depth D: circumference 2 pi D
    arc = 2 * np.pi * D / N; i = np.arange(N); sep = np.abs(i[:, None] - i[None, :]); dist = arc * np.minimum(sep, N - sep)
    A = ((np.minimum(sep, N - sep)) == 1).astype(float)
    return finish(p, np.full(N, D), 2 * np.pi * i / N, np.full(N, arc), dist, A, i, i, i, N, False, np.roll(i, -1))


def cone(p, nD=8, nphi=8):
    dD = 2.0 / nD; D = np.repeat((np.arange(nD) + 0.5) * dD, nphi); phi = np.tile(np.arange(nphi) * 2 * np.pi / nphi, nD)
    area = np.sqrt(2) * D * dD * 2 * np.pi / nphi; r = np.sqrt(2) * D
    dth = (phi[:, None] - phi[None, :] + np.pi) % (2 * np.pi) - np.pi
    dist = np.sqrt(np.maximum(r[:, None]**2 + r[None, :]**2 - 2 * np.outer(r, r) * np.cos(dth / np.sqrt(2)), 0))
    idx = np.arange(nD * nphi).reshape(nD, nphi); I = idx.ravel(); up, dn = np.roll(idx, -1, 1).ravel(), np.roll(idx, 1, 1).ravel()
    ab, be = np.vstack([idx[:1], idx[:-1]]).ravel(), np.vstack([idx[1:], idx[-1:]]).ravel()
    A = np.zeros((nD * nphi,) * 2); A[I, up] = A[I, dn] = A[I, ab] = A[I, be] = 1; A = np.maximum(A, A.T); np.fill_diagonal(A, 0)
    return finish(p, D, phi, area, dist, A, I % nphi, ab, be, nphi, True, up)


def fields(X, g, p):
    up, um, hp, hm, pl, cr = X; wgt = g['att'] * g['n']; K0 = g['K0']
    Ep = (wgt * up) @ K0 * g['ia']; Em = (wgt * um) @ K0 * g['ia']; sig = pl + cr
    rho = p['rmin'] + (p['rmax'] - p['rmin']) * sig**p['hill'] / (sig**p['hill'] + 1); mod = np.ones_like(sig)
    if p['band']:                                                 # one-sided log-ratio band: only the over-built side pays
        ls = np.log(sig + p['s0']); ex = np.maximum(0, ls - ls[g['be']] - p['tau_up']) + np.maximum(0, ls - ls[g['ab']] - p['tau_dn'])
        mod = mod / (1 + (ex / p['gV'])**p['mV'])
    if p['B'] == 'span':                                          # broad tent: share of sectors that the lit cluster connects
        lit = Ep > p['Eon']; chi = np.full(len(Ep), p['chi0'])
        if lit.any():
            ncl, lab = connected_components(g['A'] * np.outer(lit, lit), directed=False)
            span = np.array([len(np.unique(g['sec'][(lab == c) & lit])) for c in range(ncl)]) / g['nsec']
            chi = p['chi0'] + (1 - p['chi0']) * span[lab]**2 * lit
        mod = mod * chi
    return Ep, Em, sig, rho, rho * mod, pl / (sig + p['s0'])


def rhs(X, g, p):
    up, um, hp, hm, pl, cr = X; K0 = g['K0']; Ep, Em, sig, rho, rhoc, pi = fields(X, g, p)
    Rp = g['att']**2 * (K0 @ (rhoc / (1 + p['zeta'] * Em)))        # return that drives the constructive side
    Rm = g['att']**2 * (K0 @ (rho * pi / (1 + p['zeta'] * Ep)))    # return that drives opposition: reflection off plastic ground only
    heat = Ep * Em; Hi = K0 @ heat                                 # collision temperature of a patch; mean over a footprint
    mp = Rp * (p['a'] + p['w'] * (K0 @ Ep)) - p['th'] - p['etap'] * hp + p['bc'] * (sig[g['up']] - sig)[g['foot']]   # marginal return, constructive
    mm = Rm * (p['am'] + p['w'] * (K0 @ Em)) - p['th'] - p['etam'] * hm   # marginal return, oppositional
    Sp, Sm = S(mp / p['Dw']), S(mm / p['Dw']); free = np.maximum(1 - up - um, 0); Nn = g['n'].sum()
    capp = max(0.0, 1 - (g['n'] * up).sum() / (p['Cp'] * Nn)); capm = max(0.0, 1 - (g['n'] * um).sum() / (p['Cm'] * Nn))
    dup = (free * Sp * capp - up * (1 - Sp)) / p['eps']; dum = (free * Sm * capm - um * (1 - Sm)) / p['eps']
    if p['mu']:                                                    # conserved migration up the marginal-return gradient
        for u, m, sgn in ((up, mp, 0), (um, mm, 1)):
            flow = p['mu'] * g['As'] * np.maximum(0, m[:, None] - m[None, :]) * (g['n'] * u)[None, :] * free[:, None]
            dm = (flow.sum(1) - flow.sum(0)) / g['n']
            if sgn: dum = dum + dm
            else: dup = dup + dm
    dhp = (p['zh'] * Hi * up - hp) / p['Th']; dhm = (p['zh'] * Hi * um - hm) / p['Th']
    hold = Ep / (Ep + p['Eh']); q = hold / (1 + (Em / p['Eq'])**2)    # held by + and not contested: crystallize
    expo = (g['A'] @ np.maximum(0, sig[:, None] - sig[None, :]).T.diagonal() if False else (g['A'] * np.maximum(0, sig[:, None] - sig[None, :])).sum(1)) / g['deg'] / (sig + p['s0'])
    soft = p['mus'] * (1 - hold) + p['mux'] * expo                 # crystal softens when abandoned, and where it stands above a neighbour
    lap = p['Dsig'] * g['abar'] * (g['A'] @ pl - g['deg'] * pl) / g['area']
    dpl = p['k'] * (1 - rhoc) * Ep - p['km'] * (1 - rho) * Em * pl - pl - p['kc'] * q * pl + soft * cr + lap
    dcr = p['kc'] * q * pl - soft * cr - p['muc'] * cr
    return [dup, dum, dhp, dhm, dpl, dcr], dict(Ep=Ep, Em=Em, rho=rho, heat=heat, Rp=Rp, mp=mp, mm=mm)


def start(g, plus, minus, built=2.0):
    secf = g['sec'][g['foot']]; n = len(secf); inm, inp = np.isin(secf, minus), np.isin(secf, plus); pm, pp = np.isin(g['sec'], minus), np.isin(g['sec'], plus)
    return [np.where(inm, 0.3, np.where(inp, 0.9, 0.0)), np.where(inm, 0.6, 0.0), np.zeros(n), np.zeros(n),
            np.where(pm, built, 0.05), np.where(pp & ~pm, built, 0.0)]


def sim(g, p, plus, minus, T=60.0, dt=0.004, every=5, trace=False):
    X = [x.astype(float) for x in start(g, plus, minus)]; W = g['area'] / g['area'].sum(); Nn = g['n'].sum(); log = []; resid = 0.0; viol = 0.0
    top = g['D'] < 0.5; z = np.exp(1j * g['phi'])
    for it in range(int(T / dt)):
        dX, f = rhs(X, g, p)
        if it % every == 0:
            up, um = X[0], X[1]; nu_ = g['n'] * (up + um); Et = f['Ep'] + f['Em']
            Ln = (nu_ * g['att'] * g['K0'].sum(1)).sum(); Lp = (Et * g['area'] / g['abar']).sum(); resid = max(resid, abs(Ln - Lp) / max(nu_.sum(), 1e-12))
            viol = max(viol, float(np.max(up + um - 1)), float(-min(up.min(), um.min(), X[4].min(), X[5].min())))
            Zp = (W * f['Ep'] * z).sum(); Zm = (W * f['Em'] * z).sum(); hw = (f['heat'] > 0.5 * f['heat'].max()).mean() if f['heat'].max() > 1e-3 else 0.0
            log.append([it * dt, (g['n'] * up).sum() / Nn, (g['n'] * um).sum() / Nn, (W * (1 - f['rho'] / p['rmax'])).sum(), (W * f['heat']).sum(), f['heat'].max(), hw,
                        np.angle(Zp), abs(Zp) / max((W * f['Ep']).sum(), 1e-9), np.angle(Zm), (W * (X[4] + X[5])).sum(), (W * X[5]).sum(),
                        (f['Ep'] * W)[top].sum() / max(W[top].sum(), 1e-12) if top.any() else 0.0, (f['Ep'] * W)[~top].sum() / W[~top].sum(),
                        (nu_ * g['d']).sum() / max(nu_.sum(), 1e-12)])
        X = [x + dt * dx for x, dx in zip(X, dX)]
        X[0], X[1] = np.clip(X[0], 0, 1), np.clip(X[1], 0, 1); X[4], X[5] = np.maximum(X[4], 0), np.maximum(X[5], 0)
    L = np.array(log); t = L[:, 0]; h = t > 0.6 * T; th = t[h]; lnG = np.log(L[:, 3]); i0, i1 = np.searchsorted(t, 0.05), np.searchsorted(t, 1.0)
    e0, e1 = np.searchsorted(t, 1.0), np.searchsorted(t, min(15.0, 0.5 * T)); a_e = np.unwrap(L[e0:e1, 7]); drift = (a_e[-1] - a_e[0]) / (2 * np.pi)
    ang = np.unwrap(L[h, 7]); om = (ang[-1] - ang[0]) / (th[-1] - th[0]); turns = (ang[-1] - ang[0]) / (2 * np.pi); asym = L[h, 8].mean()
    angm = np.unwrap(L[h, 9]); turns_m = (angm[-1] - angm[0]) / (2 * np.pi)
    lagm = np.angle(np.exp(1j * (L[h, 9] - L[h, 7]))).mean()        # angle of the opposition centre relative to the constructive centre
    o = dict(Mp=L[h, 1].mean(), Mm=L[h, 2].mean(), L2=(L[h, 1] + L[h, 2]).mean(), net=((L[h, 1] - L[h, 2]) / np.maximum(L[h, 1] + L[h, 2], 1e-9)).mean(),
             heat=L[h, 4].mean(), heat_max=L[h, 5].mean(), seam_w=L[h, 6].mean(), omega=om, turns=turns, asym=asym, lag=lagm,
             sig=L[h, 10].mean(), cryst=L[h, 11].mean() / max(L[h, 10].mean(), 1e-9), rip_M=np.ptp(L[h, 1] + L[h, 2]) / max((L[h, 1] + L[h, 2]).mean(), 1e-9),
             rip_sig=np.ptp(L[h, 10]) / max(L[h, 10].mean(), 1e-9), Eap_ba=L[h, 12].mean() / max(L[h, 13].mean(), 1e-9), rip_d=np.ptp(L[h, 14]) / max(L[h, 14].mean(), 1e-9),
             L3_early=-(lnG[i1] - lnG[i0]) / (t[i1] - t[i0]), L3_rms=np.std(-np.gradient(lnG[h], th)), resid=resid, viol=viol, drift=drift)
    osc = max(o['rip_M'], o['rip_sig']) > 0.05
    if o['L2'] < 0.02: o['label'] = 'collapse'
    elif (abs(turns) >= 1.5 and asym > 0.05) or (abs(turns_m) >= 1.5 and o['Mm'] > 0.005): o['label'] = 'rotating'
    elif o['Mm'] < 0.005: o['label'] = 'lock-in (+ only)' if not osc else 'pulsing (+ only)'
    elif o['heat_max'] > 0.05: o['label'] = 'hot seam, steady' if not osc else 'hot seam, cycling'
    else: o['label'] = 'coexist, cold' if not osc else 'cycle'
    if o['label'] == 'rotating' and abs(turns_m) > abs(turns): o['omega'] = (angm[-1] - angm[0]) / (th[-1] - th[0]); o['turns'] = turns_m
    o['period'] = 2 * np.pi / abs(o['omega']) if o['label'] == 'rotating' else np.nan
    return (o, L) if trace else o


HDR = f"{'case':44s} {'label':18s} {'L2':>5s} {'M+':>5s} {'M-':>5s} {'net':>5s} {'heat':>5s} {'seamw':>5s} {'omega':>6s} {'turns':>6s} {'period':>6s} {'drift':>6s} {'sig':>5s} {'cryst':>5s} {'ripM':>5s} {'rips':>5s} {'L3ear':>6s} {'L3rms':>6s} {'Eap/ba':>6s} {'resid':>8s} {'viol':>8s}"


def row(name, o):
    print(f"{name:44s} {o['label']:18s} {o['L2']:5.2f} {o['Mp']:5.2f} {o['Mm']:5.2f} {o['net']:5.2f} {o['heat']:5.2f} {o['seam_w']:5.2f} {o['omega']:6.2f} {o['turns']:6.1f} "
          f"{o['period']:6.2f} {o['drift']:6.2f} {o['sig']:5.2f} {o['cryst']:5.2f} {o['rip_M']:5.2f} {o['rip_sig']:5.2f} {o['L3_early']:6.2f} {o['L3_rms']:6.2f} {o['Eap_ba']:6.2f} {o['resid']:8.1e} {o['viol']:8.1e}", flush=True)


if __name__ == "__main__":
    B = dict(P, km=2.0, mux=4.0); g = ring(P); arc = list(range(8)); K = dict(T=80.0)
    print("== perimeter ring, 16 patches at depth D = 1.5; start: + on sectors 0-7, - seeded on the listed sectors ==\n" + HDR)
    for name, ch, mn, kw in [
            ("no opposition", dict(am=5.0), [], K),
            ("weak opposition (a- = 3.5), C+ = 1", dict(am=3.5), [0, 1], K),
            ("weak opposition (a- = 3.5), C+ = 0.5", dict(am=3.5, Cp=.5), [0, 1], K),
            ("seam law (a- = 5), C+ = 1", dict(am=5.0), [0, 1], K),
            ("seam law, C+ = 0.5", dict(am=5.0, Cp=.5), [0, 1], K),
            ("seam law, C+ = 0.5, no fatigue", dict(am=5.0, Cp=.5, etap=0, etam=0), [0, 1], K),
            ("seam law, C+ = 0.5, fatigue 3 / 1", dict(am=5.0, Cp=.5, etap=3.0, etam=1.0), [0, 1], K),
            ("seam law, C+ = 0.5, no migration", dict(am=5.0, Cp=.5, mu=0.0), [0, 1], K),
            ("seam law, C+ = 0.5, migration 20", dict(am=5.0, Cp=.5, mu=20.0), [0, 1], K),
            ("seam law, slow fatigue (T_h = 10), eta+ = 8", dict(am=4.0, Cp=.5, etap=8.0, etam=0, Th=10.0), [0, 1], K),
            ("+ outworked (eta+ = 8), a- = 5", dict(am=5.0, Cp=.5, etap=8.0, etam=0), [0, 1], dict(T=30.0)),
            ("+ outworked, a- = 5, mirror start", dict(am=5.0, Cp=.5, etap=8.0, etam=0), [6, 7], dict(T=30.0)),
            ("+ outworked (eta+ = 8), a- = 4", dict(am=4.0, Cp=.5, etap=8.0, etam=0), [0, 1], K),
            ("+ outworked, a- = 4, mirror start", dict(am=4.0, Cp=.5, etap=8.0, etam=0), [6, 7], K),
            ("seam law + directed bias 0.3", dict(am=5.0, Cp=.5, bc=.3), [0, 1], K),
            ("seam law + directed bias 1.0", dict(am=5.0, Cp=.5, bc=1.0), [0, 1], K),
            ("seam law + directed bias 3.0", dict(am=5.0, Cp=.5, bc=3.0), [0, 1], K),
            ("seam law + directed bias 1.0, C+ = 1", dict(am=5.0, bc=1.0), [0, 1], K),
            ("seam law + bias 1.0, mirror start", dict(am=5.0, Cp=.5, bc=1.0), [6, 7], K)]:
        row(name, sim(g, dict(B, **ch), arc, mn, **kw))
    print("== ring depth: same law (a- = 5, C+ = 0.5) on perimeters of different length ==\n" + HDR)
    for D in (0.5, 1.0, 3.0):
        row(f"D = {D}, no bias", sim(ring(P, D=D), dict(B, am=5.0, Cp=.5), arc, [0, 1], **K))
        row(f"D = {D}, bias 1.0", sim(ring(P, D=D), dict(B, am=5.0, Cp=.5, bc=1.0), arc, [0, 1], **K))
    gc = cone(P); K4 = dict(T=40.0)
    print("== 64-patch cone; start: + on sectors 0-3 at all depths, - seeded on sector 0 ==\n" + HDR)
    for name, ch, mn in [("no opposition", dict(am=5.0), []), ("seam law", dict(am=5.0), [0]), ("seam law + vertical band", dict(am=5.0, band=True), [0]),
                         ("seam law + band + span tent", dict(am=5.0, band=True, B='span'), [0]), ("seam law + band + bias 1.0", dict(am=5.0, band=True, bc=1.0), [0]),
                         ("seam law + bias 1.0", dict(am=5.0, bc=1.0), [0]), ("seam law, + outworked (eta+ = 8)", dict(am=5.0, etap=8.0, etam=0), [0])]:
        row(name, sim(gc, dict(B, **ch), [0, 1, 2, 3], mn, **K4))
