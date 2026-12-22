import sys, time, math
sys.path.insert(0, '.')
from joins2 import *
n = int(sys.argv[1]); join = int(sys.argv[2]) if len(sys.argv) > 2 else 1; FIX = len(sys.argv) > 3
# rates fixed per unit of t = m/n^2 (the medium's own clock): tau_t = 36, kappa_t = 36, lambda_t = 27, mu_t = 4
s = 36.0/(n*n)
t0 = time.time()
for mode in ('file', 'round'):
    L = Lat(n, 6.0, share_mode=mode)
    if join == 1: par = dict(tau=s, kappa=s, lam=0.75*s, mu=s/9.0)
    else:         par = dict(tau=s, kappa=1.0, lam=0.75*s, mu=s/9.0, alpha=6.0/n, reply_scale=(n*n/36.0 if FIX else 1.0))     # Join 2: surface speed held fixed (alpha = 2v/n, v = 3), kappa a pure number; FIX: reply conversion held fixed too
    dt = 0.9/Model(L, join, dict(par, gamma=6.0), True).maxrate(); dt = min(dt, 0.15)
    g_hi = 12.0 if join == 1 else 64.0
    r = fold(L, join, par, True, g_hi, 1.0, tol=0.004 if join == 1 else 0.02, dt=dt, m_max=6000.0*n*n/36.0*4)
    gam = 6.0 if join == 1 else 32.0
    mdl = Model(L, join, dict(par, gamma=gam), True)
    top = (par['tau']*gam/par['mu']) if join == 2 else gam
    u, sg = start(L, top, 1.0, everywhere=True); u, sg, st, m = mdl.settle(u, sg, dt, chunk=25.0*n*n/36.0, m_max=6000.0*n*n/36.0*4)
    b = mdl.measure(u, sg)
    Mcount = sum(L.dep[t]*L.a[t] for t in L.core)/L.acore
    fr = f"{r[0]:.3f}..{r[1]:.3f}" if r else "none found below %g" % g_hi
    print(f"join {join}  n={n:2d} share={mode:5s}  least lit gain {fr}   at gain {gam:g}: U {b['U']:.4f}  Uc {b['Uc']:.4f}  Mc {b['Mc']:.4f} (bare count {Mcount:.4f})  M {b['M']:.4f}  Lam {b['Lam']*n*n:.4f} per unit t  take {b['take']*n*n:.4f} per unit t  [{st}]  ({time.time()-t0:.0f}s)")
    sys.stdout.flush()
