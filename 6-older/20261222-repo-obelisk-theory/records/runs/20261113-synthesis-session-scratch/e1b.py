import sys, time, math
sys.path.insert(0, '.')
from joins2 import *
n = 6
base = dict(tau=1.0, kappa=1.0, lam=0.75, mu=1.0/9, alpha=1.0, theta=0.0)
Lc = Lat(n, 1.0); Lo = Lat(n, 6.0)
t0 = time.time()
Mcount = sum(Lc.dep[t]*Lc.a[t] for t in Lc.core)/Lc.acore
print(f"mean departure of the bare count over the core: {Mcount:.4f}  (3(n^2-1)/(2(4n^2-1)) = {3*(n*n-1)/(2.0*(4*n*n-1)):.4f})")
def lit_state(L, join, par, medium, gam):
    mdl = Model(L, join, dict(par, gamma=gam), medium)
    top = (par['tau']*gam/par['mu']) if join == 2 else gam
    u, s = start(L, top, 1.0, everywhere=True)
    u, s, st, m = mdl.settle(u, s, 0.05)
    return mdl, u, s, st
print("\nE1b. RESTING LIT STATE, trunk on file (no medium) against Join 1 (mu = 1/9). U = total amount, Uc = amount inside distance 1,")
print("      Mc = mean departure inside distance 1, M = mean departure of everything, Lam = flow out through the face at distance 1 per unit m.")
print("   gain | trunk: Uc      Mc     | Join 1: U       Uc      Mc      M       Lam      Lam/mu   U-Uc     made    given-up  lost    stores(min..max)")
for gam in (3.76, 4.0, 5.0, 6.0, 8.0, 12.0):
    mt, ut, st_, stt = lit_state(Lc, 1, dict(base, mu=0.0), False, gam)
    a = mt.measure(ut, st_) if stt == 'lit' else None
    m1, u1, s1, st1 = lit_state(Lo, 1, base, True, gam)
    b = m1.measure(u1, s1)
    ta = f"{a['Uc']:.4f}  {a['Mc']:.4f}" if a else "silent        "
    print(f"   {gam:5.2f} | {ta}       | {b['U']:.4f}  {b['Uc']:.4f}  {b['Mc']:.4f}  {b['M']:.4f}  {b['Lam']:.5f}  {b['Lam']/base['mu']:.4f}  {b['Uout']:.4f}   {b['made']:.4f}  {b['relax']:.4f}   {b['loss']:.4f}  {b['smin']:.3f}..{b['smax']:.3f}   [{st1}, budget residual {b['resid']:.1e}]")
    sys.stdout.flush()
    if gam == 6.0: keep = (m1, u1, s1, b)
print(f"   ({time.time()-t0:.0f}s)")
print("\nE1c. TAIL BEYOND DISTANCE 1 (Join 1, gain 6): band density ratio phi[i+1]/phi[i], run against the medium's own decaying solution")
b = keep[3]; ex = tail_exact(base['mu'], n, n+30)
for q in (0, 1, 2, 5, 10, 20):
    i = n+q; r = b['phi'][q+1]/b['phi'][q]; e = ex[i+1]/ex[i]
    print(f"   band {i:2d} -> {i+1:2d}: run {r:.6f}   exact {e:.6f}   local decay length {-1/math.log(r):.3f} cells = {-1/math.log(r)/n:.3f} of the base radius")
print(f"   far-field decay length 1/arccosh(1+mu/2) = {1/math.acosh(1+base['mu']/2):.3f} cells")
print("\nE1d. LEAST START (stores empty, even density E0 inside distance 1, nothing outside) that ends lit")
print("   gain    trunk on file     Join 1")
def least_start(L, join, par, medium, gam, lo=1e-4, hi=200.0):
    mdl = Model(L, join, dict(par, gamma=gam), medium)
    def lit(E0):
        u, s = start(L, E0, 0.0); u, s, st, m = mdl.settle(u, s, 0.05); return st == 'lit'
    if not lit(hi): return None
    if lit(lo): return lo
    while hi/lo > 1.02:
        mid = math.sqrt(lo*hi)
        if lit(mid): hi = mid
        else: lo = mid
    return hi
for gam in (4.0, 6.0, 8.0, 12.0):
    x = least_start(Lc, 1, dict(base, mu=0.0), False, gam); y = least_start(Lo, 1, base, True, gam)
    print(f"   {gam:5.1f}   {x:.3f}             {y:.3f}"); sys.stdout.flush()
print(f"   ({time.time()-t0:.0f}s)")
print("\nE1e. WHAT MOVES THE JOIN 1 NUMBERS (gain 6 unless stated)")
def row(label, L, par, dt=0.05):
    r = fold(L, 1, par, True, 12.0, 1.0, tol=0.004, dt=dt, m_max=40000.0)
    mdl = Model(L, 1, dict(par, gamma=6.0), True); u, s = start(L, 6.0, 1.0, everywhere=True); u, s, st, m = mdl.settle(u, s, dt, chunk=25.0*(L.n/6.0)**2, m_max=40000.0)
    b = mdl.measure(u, s)
    print(f"   {label:<58} least lit gain {r[0]:.3f}..{r[1]:.3f}   U {b['U']:.4f}  Uc {b['Uc']:.4f}  Mc {b['Mc']:.4f}  M {b['M']:.4f}  Lam {b['Lam']*L.n**2:.4f} per unit t   [{st}]")
    sys.stdout.flush()
row("as above (n=6, file's half share, cut at radius 6)", Lo, base)
row("outer cut moved to radius 9", Lat(n, 9.0), base)
row("diagonal cells given their true share 1/2 + 1/(12(i+1/2))", Lat(n, 6.0, share_mode='round'), base)
row("loss 4 times weaker (mu = 1/36), cut at radius 12", Lat(n, 12.0), dict(base, mu=1.0/36))
row("loss 4 times stronger (mu = 4/9)", Lo, dict(base, mu=4.0/9))
row("split all to the down arm (not the even split on record)", Lat(n, 6.0, split='down'), base)
row("split all to the across arm", Lat(n, 6.0, split="across"), base)
print(f"   ({time.time()-t0:.0f}s)")
