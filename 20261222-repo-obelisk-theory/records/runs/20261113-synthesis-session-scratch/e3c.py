import sys, time, math
sys.path.insert(0, '.')
from joins2 import *
n = int(sys.argv[1]); s = 36.0/(n*n)
base = dict(tau=s, kappa=s, lam=0.75*s, mu=0.0, alpha=0.0, theta=0.0, gamma=4.0)
T = lambda t: t*n*n
def run(L, par, E0, t_end, t_reports, pull):
    mdl = Model(L, 3, par, True, pull); dt = min(0.05, 0.25/mdl.maxrate())
    u, sg = start(L, E0, 0.0); U0 = sum(u); steps = int(round(T(t_end)/dt)); rep = dict((int(round(T(r)/dt)), r) for r in t_reports)
    out = {}; kap = mdl.kap; lam = mdl.lam; half = None; core = L.core
    for st in range(steps+1):
        if half is None and sum(u[t] for t in core) <= 0.5*U0: half = st*dt/n/n
        if st in rep: out[rep[st]] = mdl.measure(u, sg)
        if st == steps: break
        du, ds = mdl.deriv(u, sg); u = [x + dt*y for x, y in zip(u, du)]
        arr = mdl.arr_last; new = []
        for k, x in enumerate(sg):
            rate = kap*arr[k] + lam; rest = kap*arr[k]/rate; new.append(rest + (min(1.0, max(0.0, x)) - rest)*math.exp(-rate*dt))
        sg = new
    return U0, out, half
Rmax = float(sys.argv[2]) if len(sys.argv) > 2 else 12.0; sel = sys.argv[3:]
t0 = time.time(); L = Lat(n, Rmax)
cases = [("no pull", 0.0, 'both'), ("both directions, theta = 10 (as written)", 10.0, 'both'), ("both directions, theta = 60/n (same drift speed as n=6)", 60.0/n, 'both'),
         ("across only, theta = 1 (as written)", 1.0, 'radius'), ("across only, theta = 6/n (same drift speed as n=6)", 6.0/n, 'radius'),
         ("down only, theta = 6/n (same drift speed as n=6)", 6.0/n, 'depth')]
for ci, (label, th, pull) in enumerate(cases):
    if sel and str(ci) not in sel: continue
    U0, o, half = run(L, dict(base, theta=th), 50.0, 1.0, [0.05, 0.25, 1.0], pull)
    print(f"n={n:2d}  {label:<56} inside share at t=0.05, 0.25, 1: " + "  ".join(f"{o[t]['Uc']/U0:.4f}" for t in (0.05, 0.25, 1.0)) + "   mean departure inside: " + "  ".join(f"{o[t]['Mc']:.4f}" for t in (0.05, 0.25, 1.0)) + f"   t to half: {('%.4f' % half) if half else 'not by t=1'}   ({time.time()-t0:.0f}s)")
    sys.stdout.flush()
