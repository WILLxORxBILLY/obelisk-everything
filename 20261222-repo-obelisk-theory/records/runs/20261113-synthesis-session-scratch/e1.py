import sys, time
sys.path.insert(0, '.')
from joins2 import *
n = 6
base = dict(tau=1.0, kappa=1.0, lam=0.75, mu=1.0/9, alpha=1.0, theta=0.0)
Lc = Lat(n, 1.0); Lo = Lat(n, 6.0)
t0 = time.time()
print(f"n={n}: core places {len(Lc.core)}, core count {Lc.acore:.6f} (1/3 - 1/(12 n^2) = {1/3-1/(12*n*n):.6f}); open lattice {Lo.N} places, {len(Lo.links)} links")
m1 = Model(Lo, 1, dict(base, gamma=4.0)); print(f"largest total leaving rate at a place (Join 1): {m1.maxrate():.3f} per unit m; step dt = 0.05")
# conservation check, medium only
m0 = Model(Lo, 3, dict(base, gamma=4.0, mu=0.0)); u, s = start(Lo, 1.0); du, ds = m0.deriv(u, s); print(f"medium only, sum of du = {sum(du):.2e} (should be 0)")
print("\nE1a. LEAST GAIN WITH A LIT REST STATE (going down in gain from the top state)")
par_tr = dict(base, mu=0.0)
r = fold(Lc, 1, par_tr, False, 12.0, 1.0, tol=0.004)
print(f"   trunk on file (no medium, no loss): silent at {r[0]:.4f}, lit at {r[1]:.4f}; undetermined runs: {r[3]};  file's bracket: {1+2*(2*0.75/n)**0.5:.4f} .. {1+2*(2*0.75)**0.5:.4f}   ({time.time()-t0:.0f}s)")
sys.stdout.flush()
r1 = fold(Lo, 1, base, True, 12.0, 1.0, tol=0.004)
print(f"   Join 1 (mu = 1/9):                 silent at {r1[0]:.4f}, lit at {r1[1]:.4f}; undetermined runs: {r1[3]}   ({time.time()-t0:.0f}s)")
sys.stdout.flush()
# monotone iteration cross-check for the trunk: e <- g(b(e)) with stores at rest
def trunk_iter(gam, lamk=0.75, iters=200000):
    L = Lc; e = dict((t, gam) for t in L.core)
    for it in range(iters):
        acc = [0.0]*n
        for t, at, ms in L.Mcore:
            for k, w in ms: acc[k] += w*at*e[t]
        arr = [acc[k]/L.omega[k] for k in range(n)]
        sg = [arr[k]/(lamk+arr[k]) for k in range(n)]
        sent = [sg[k]*arr[k]*L.omega[k]/L.reach[k] for k in range(n)]
        new = {}; dmax = 0.0
        for t, at, ms in L.Mcore:
            b = sum(w*sent[k] for k, w in ms); new[t] = gam*b/(1+b); dmax = max(dmax, abs(new[t]-e[t]))
        e = new
        if max(e.values()) < 1e-9: return 0.0, it
        if dmax < 1e-13: break
    return sum(L.a[t]*e[t] for t in L.core), it
lo, hi = 1.0, 12.0
while hi - lo > 0.004:
    mid = 0.5*(lo+hi); U, it = trunk_iter(mid)
    if U > 0: hi = mid
    else: lo = mid
print(f"   trunk, cross-check by repeated substitution from the top: silent at {lo:.4f}, lit at {hi:.4f}   ({time.time()-t0:.0f}s)")
