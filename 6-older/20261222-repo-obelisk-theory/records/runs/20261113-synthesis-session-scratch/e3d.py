import sys, time, math
sys.path.insert(0, '.')
from joins2 import *
n = 6
base = dict(tau=1.0, kappa=1.0, lam=0.75, mu=0.0, alpha=0.0, theta=0.0, gamma=4.0)
T = lambda t: t*n*n
def run(L, par, E0, t_end, t_reports, pull):
    mdl = Model(L, 3, par, True, pull); dt = min(0.05, 0.25/mdl.maxrate())
    u, s = start(L, E0, 0.0); U0 = sum(u); steps = int(round(T(t_end)/dt)); rep = dict((int(round(T(r)/dt)), r) for r in t_reports)
    out = {}; kap = mdl.kap; lam = mdl.lam
    for st in range(steps+1):
        if st in rep: out[rep[st]] = mdl.measure(u, s)
        if st == steps: break
        du, ds = mdl.deriv(u, s); u = [x + dt*y for x, y in zip(u, du)]
        arr = mdl.arr_last; new = []
        for k, x in enumerate(s):
            rate = kap*arr[k] + lam; rest = kap*arr[k]/rate; new.append(rest + (min(1.0, max(0.0, x)) - rest)*math.exp(-rate*dt))
        s = new
    return U0, out
ts = (0.05, 0.25, 1.0, 5.0)
cases = [("no pull", dict(theta=0.0), 5.0, 'both'), ("both, up to 5x, start 5", dict(theta=1.0), 5.0, 'both'), ("both, up to 41x, start 50", dict(theta=10.0), 50.0, 'both'),
         ("across only, up to 41x, start 50", dict(theta=10.0), 50.0, 'radius'), ("down only, up to 41x, start 50", dict(theta=10.0), 50.0, 'depth')]
for mu, Rmax in ((0.0, 20.0), (1.0/9, 6.0)):
    L = Lat(n, Rmax)
    print(f"\nJoin 3, mu = {mu:.4f} per unit m (n=6, lattice to radius {Rmax:g}). Per unit of starting amount.")
    print("   case                               | M (everything) at t = 0.05 0.25 1 5      | model gap G/U0 at those t          | model gap inside, Gc/U0            | face flow Lam n^2/U0 (per unit t) at those t")
    for label, extra, E0, pull in cases:
        U0, o = run(L, dict(base, mu=mu, **extra), E0, 5.0 if mu == 0 else 1.0, ts if mu == 0 else ts[:3], pull)
        tt = ts if mu == 0 else ts[:3]
        print(f"   {label:<34} | " + "  ".join(f"{o[t]['M']:.4f}" for t in tt) + "   | " + "  ".join(f"{o[t]['G']/U0:.4f}" for t in tt) + "   | " + "  ".join(f"{o[t]['Gc']/U0:.4f}" for t in tt) + "   | " + "  ".join(f"{o[t]['Lam']*n*n/U0:.4f}" for t in tt))
        sys.stdout.flush()
