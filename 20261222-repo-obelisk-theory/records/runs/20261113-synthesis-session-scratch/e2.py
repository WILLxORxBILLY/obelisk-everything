import sys, time, math
sys.path.insert(0, '.')
from joins2 import *
n = 6
base = dict(tau=1.0, kappa=1.0, lam=0.75, mu=1.0/9, alpha=1.0, theta=0.0)
Lo = Lat(n, 6.0)
t0 = time.time()
cap_take = base['lam']/base['kappa']*sum(Lo.omega)
print(f"Join 2. bound on the total: tau*gamma*(core count)/mu = {base['tau']*Lo.acore/base['mu']:.4f} x gain.  Ceiling on surface taking at rest: (lambda/kappa) x (surface measure) = {cap_take:.4f} per unit m")
def lit_state(par, gam, dt):
    mdl = Model(Lo, 2, dict(par, gamma=gam), True)
    u, s = start(Lo, par['tau']*gam/par['mu'], 1.0, everywhere=True)
    u, s, st, m = mdl.settle(u, s, dt)
    return mdl, u, s, st
def least_start(par, gam, dt, lo=1e-3, hi=None):
    mdl = Model(Lo, 2, dict(par, gamma=gam), True)
    hi = hi or 2*par['tau']*gam/par['mu']
    def lit(E0):
        u, s = start(Lo, E0, 0.0); u, s, st, m = mdl.settle(u, s, dt); return st == 'lit'
    if not lit(hi): return None
    while hi/lo > 1.03:
        mid = math.sqrt(lo*hi)
        if lit(mid): hi = mid
        else: lo = mid
    return hi
for alpha in (1.0, 4.0, 12.0):
    par = dict(base, alpha=alpha)
    dt = min(0.05, 0.5/Model(Lo, 2, dict(par, gamma=6.0), True).maxrate())
    r = fold(Lo, 2, par, True, 96.0, 1.0, tol=0.02, dt=dt)
    if r is None:
        print(f"\n alpha = {alpha:g}: no lit rest state found up to gain 96 (dt {dt:.4f})   ({time.time()-t0:.0f}s)"); continue
    print(f"\n alpha = {alpha:g} (dt {dt:.4f}): least gain with a lit rest state: silent at {r[0]:.3f}, lit at {r[1]:.3f}; undetermined {r[3]}   ({time.time()-t0:.0f}s)")
    print("   gain |  U        bound     U/bound  Uc       Mc      M       Lam      Lam/mu   U-Uc    | made     taken-at-surface  (l/k)sum(w*store)  lost(mu U)  taken/made | stores min..max | least start")
    gains = [round(r[1]+0.02, 2)] + [g for g in (4.0, 6.0, 8.0, 12.0, 24.0, 48.0) if g > r[1]+0.05]
    for gam in gains:
        mdl, u, s, st = lit_state(par, gam, dt)
        b = mdl.measure(u, s)
        ident = par['lam']/par['kappa']*sum(Lo.omega[k]*b['sig'][k] for k in range(n))
        bound = par['tau']*gam*Lo.acore/par['mu']
        ls = least_start(par, gam, dt) if gam in (gains[0], 8.0, 12.0, 24.0) else None
        print(f"   {gam:5.2f} | {b['U']:8.4f} {bound:8.4f}  {b['U']/bound:.4f}  {b['Uc']:8.4f} {b['Mc']:.4f}  {b['M']:.4f}  {b['Lam']:.5f}  {b['Lam']/par['mu']:.4f}  {b['Uout']:.4f} | {b['made']:.5f}  {b['take']:.5f}           {ident:.5f}            {b['loss']:.5f}     {b['take']/b['made']:.3f}     | {b['smin']:.3f}..{b['smax']:.3f}   | {('%.3f' % ls) if ls else '-'}   [{st}, residual {b['resid']:.1e}]")
        sys.stdout.flush()
    print(f"   ({time.time()-t0:.0f}s)")
