import sys, time, math
sys.path.insert(0, '.')
from joins2 import *
n = 6
base = dict(tau=1.0, kappa=1.0, lam=0.75, mu=1.0/9, alpha=1.0, theta=0.0)
Lc = Lat(n, 1.0); Lo = Lat(n, 6.0); DT = 0.0125
def least_start(L, join, par, medium, gam, lo, hi):
    mdl = Model(L, join, dict(par, gamma=gam), medium)
    def lit(E0):
        u, s = start(L, E0, 0.0); u, s, st, m = mdl.settle(u, s, DT); return st == 'lit'
    if not lit(hi): return None
    while hi/lo > 1.01:
        mid = math.sqrt(lo*hi)
        if lit(mid): hi = mid
        else: lo = mid
    return math.sqrt(lo*hi)
t0 = time.time()
print(f"Least start that ends lit (even density inside distance 1, stores empty), step {DT}")
for gam in (4.0, 6.0, 8.0, 12.0):
    x = least_start(Lc, 1, dict(base, mu=0.0), False, gam, 0.02, 2.0); y = least_start(Lo, 1, base, True, gam, 0.05, 4.0)
    print(f"   gain {gam:5.2f}: trunk on file {x:.4f}   Join 1 {y:.4f}   ({time.time()-t0:.0f}s)"); sys.stdout.flush()
for alpha, gains in ((1.0, (8.59, 12.0, 24.0)), (4.0, (3.78, 8.0, 12.0)), (12.0, (2.56, 8.0, 12.0))):
    for gam in gains:
        z = least_start(Lo, 2, dict(base, alpha=alpha), True, gam, 0.1, 60.0)
        print(f"   gain {gam:5.2f}: Join 2 with alpha = {alpha:g}: {z:.4f}   ({time.time()-t0:.0f}s)"); sys.stdout.flush()
