import sys, time, math
sys.path.insert(0, '.')
from joins2 import *
n = 6
base = dict(tau=1.0, kappa=1.0, lam=0.75, mu=0.0, alpha=0.0, theta=0.0, gamma=4.0)
T = lambda t: t*n*n
def run(L, par, E0, sig0, t_end, t_reports, pull):
    mdl = Model(L, 3, par, True, pull)
    dt = min(0.05, 0.25/mdl.maxrate())
    u, s = start(L, E0, sig0); U0 = sum(u)
    steps = int(round(T(t_end)/dt)); rep = dict((int(round(T(r)/dt)), r) for r in t_reports)
    out = {}; kap = mdl.kap; lam = mdl.lam
    for st in range(steps+1):
        if st in rep:
            b = mdl.measure(u, s); b['apex'] = u[L.idx[(0, 0)]]/U0; b['surfshare'] = sum(u[x] for x in L.surf)/U0; out[rep[st]] = b
        if st == steps: break
        du, ds = mdl.deriv(u, s)
        u = [x + dt*y for x, y in zip(u, du)]
        arr = mdl.arr_last; new = []
        for k, x in enumerate(s):
            rate = kap*arr[k] + lam; rest = kap*arr[k]/rate
            new.append(rest + (min(1.0, max(0.0, x)) - rest)*math.exp(-rate*dt))
        s = new
    return U0, out
t0 = time.time()
L = Lat(n, 30.0)
print(f"JOIN 3 WITHOUT LOSS, the pull split by link direction. n={n}, lattice out to radius 30 ({L.N} places).")
print("   case                                              | share of the start inside distance 1 at t =      | mean departure inside at t =     | at t = 20: share on surface places, share at the place nearest A, stores min..max")
print("                                                     |   0.25    1.0     5.0     20.0                  |  0.25    1.0     5.0     20.0    |")
cases = [
  ("no pull",                                      dict(theta=0.0), 5.0, 'both'),
  ("both directions, up to 5x, start 50",          dict(theta=1.0), 50.0, 'both'),
  ("both directions, up to 41x, start 50",         dict(theta=10.0), 50.0, 'both'),
  ("across (radius) links only, up to 5x, start 0.5",  dict(theta=1.0), 0.5, 'radius'),
  ("across (radius) links only, up to 5x, start 5",    dict(theta=1.0), 5.0, 'radius'),
  ("across (radius) links only, up to 5x, start 50",   dict(theta=1.0), 50.0, 'radius'),
  ("across (radius) links only, up to 41x, start 0.5", dict(theta=10.0), 0.5, 'radius'),
  ("across (radius) links only, up to 41x, start 5",   dict(theta=10.0), 5.0, 'radius'),
  ("across (radius) links only, up to 41x, start 50",  dict(theta=10.0), 50.0, 'radius'),
  ("across only, ALWAYS ON at 5x",                 dict(theta=1.0, const_pull=4.0), 5.0, 'radius'),
  ("down (depth) links only, up to 5x, start 50",  dict(theta=1.0), 50.0, 'depth'),
  ("down (depth) links only, up to 41x, start 50", dict(theta=10.0), 50.0, 'depth'),
]
sel = sys.argv[1:] 
for ci, (label, extra, E0, pull) in enumerate(cases):
    if sel and str(ci) not in sel: continue
    U0, o = run(L, dict(base, **extra), E0, 0.0, 20.0, [0.25, 1.0, 5.0, 20.0], pull)
    sh = "  ".join(f"{o[t]['Uc']/U0:.4f}" for t in (0.25, 1.0, 5.0, 20.0))
    mc = "  ".join(f"{o[t]['Mc']:.4f}" for t in (0.25, 1.0, 5.0, 20.0))
    e = o[20.0]
    print(f"   {label:<49} |  {sh}                 |  {mc}  |  {e['surfshare']:.4f}   {e['apex']:.4f}   {e['smin']:.3f}..{e['smax']:.3f}   total kept {e['U']/U0:.6f}  ({time.time()-t0:.0f}s)")
    sys.stdout.flush()
