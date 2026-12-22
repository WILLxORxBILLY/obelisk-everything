import sys, time, math
sys.path.insert(0, '.')
from joins2 import *
n = 6
base = dict(tau=1.0, kappa=1.0, lam=0.75, mu=0.0, alpha=0.0, theta=0.0, gamma=4.0)
def run(L, par, E0, sig0, m_end, reports, pull='both', dtf=0.25):
    mdl = Model(L, 3, par, True, pull)
    dt = min(0.05, dtf/mdl.maxrate())
    u, s = start(L, E0, sig0); U0 = sum(u)
    steps = int(round(m_end/dt)); rep = dict((int(round(r/dt)), r) for r in reports)
    out = {}; half = None; tenth = None; intUc = 0.0; intLam = 0.0
    kap = mdl.kap; lam = mdl.lam; core = L.core
    for st in range(steps+1):
        Uc = sum(u[t] for t in core)
        if half is None and Uc <= 0.5*U0: half = st*dt
        if tenth is None and Uc <= 0.1*U0: tenth = st*dt
        if st in rep:
            b = mdl.measure(u, s); out[rep[st]] = b
        if st == steps: break
        du, ds = mdl.deriv(u, s)
        Lam = sum(rab*u[A] - rba*u[B] for A, B, rab, rba in L.face)
        intUc += Uc*dt; intLam += Lam*dt
        u = [x + dt*y for x, y in zip(u, du)]
        arr = mdl.arr_last; new = []
        for k, x in enumerate(s):
            rate = kap*arr[k] + lam; rest = kap*arr[k]/rate
            new.append(rest + (min(1.0, max(0.0, x)) - rest)*math.exp(-rate*dt))
        s = new
    return dict(U0=U0, out=out, half=half, tenth=tenth, intUc=intUc, intLam=intLam, Uend=sum(u), dt=dt)
t0 = time.time()
T = lambda t: t*n*n          # t (the medium's own clock) -> m
fmt = lambda x: ('%.4f' % (x/n/n)) if x is not None else 'not by t=5'
skip = int(sys.argv[2]) if len(sys.argv) > 2 else 0
cases = [
  ("no pull (open baseline)",                         dict(theta=0.0), 5.0, 0.0, 'both'),
  ("pull up to 5x, start 0.5",                        dict(theta=1.0), 0.5, 0.0, 'both'),
  ("pull up to 5x, start 5",                          dict(theta=1.0), 5.0, 0.0, 'both'),
  ("pull up to 5x, start 50",                         dict(theta=1.0), 50.0, 0.0, 'both'),
  ("pull up to 41x, start 0.5",                       dict(theta=10.0), 0.5, 0.0, 'both'),
  ("pull up to 41x, start 5",                         dict(theta=10.0), 5.0, 0.0, 'both'),
  ("pull up to 41x, start 50",                        dict(theta=10.0), 50.0, 0.0, 'both'),
  ("pull up to 41x, start 50, stores full at start",  dict(theta=10.0), 50.0, 1.0, 'both'),
  ("pull up to 41x, start 0.5, stores full at start", dict(theta=10.0), 0.5, 1.0, 'both'),
  ("pull up to 41x, start 50, radius links only",     dict(theta=10.0), 50.0, 0.0, 'radius'),
  ("pull up to 41x, start 50, depth links only",      dict(theta=10.0), 50.0, 0.0, 'depth'),
  ("ALWAYS-ON pull 5x (not fed back)",                dict(theta=1.0, const_pull=4.0), 5.0, 0.0, 'both'),
  ("ALWAYS-ON pull 41x (not fed back)",               dict(theta=10.0, const_pull=4.0), 5.0, 0.0, 'both'),
]
which = sys.argv[1]
if which == 'mu0':
    L = Lat(n, 20.0)
    print(f"JOIN 3 WITHOUT LOSS (mu = 0), n={n}, lattice out to radius 20 ({L.N} places). Start: even density inside distance 1. t = m/n^2.")
    print("   case                                             | share of the start still inside distance 1 at t =   | mean departure inside at t =        | t to half   t to a tenth | flow out at t=0.05 (per unit t, per unit start) | total kept")
    print("                                                    |   0.05    0.25    1.0     5.0                      |  0.05    0.25    1.0     5.0        |")
    for label, extra, E0, s0, pull in cases[skip:]:
        r = run(L, dict(base, **extra), E0, s0, T(5.0), [T(0.05), T(0.25), T(1.0), T(5.0)], pull)
        o = r['out']; U0 = r['U0']
        sh = "  ".join(f"{o[T(t)]['Uc']/U0:.4f}" for t in (0.05, 0.25, 1.0, 5.0))
        mc = "  ".join(f"{o[T(t)]['Mc']:.4f}" for t in (0.05, 0.25, 1.0, 5.0))
        print(f"   {label:<48} |  {sh}                    |  {mc}     |  {fmt(r['half'])}     {fmt(r['tenth'])}     |  {o[T(0.05)]['Lam']*n*n/U0:.4f}                           | {r['Uend']/U0:.6f}   (dt {r['dt']:.4f}, {time.time()-t0:.0f}s)")
        sys.stdout.flush()
    r = run(L, dict(base, theta=10.0), 50.0, 0.0, T(1.0), [T(0.05), T(0.25), T(1.0)], 'both', dtf=0.125)
    o = r['out']; print("   step-size check, 'pull up to 41x, start 50' with half the step: inside share " + "  ".join(f"{o[T(t)]['Uc']/r['U0']:.4f}" for t in (0.05, 0.25, 1.0)) + "   mean departure inside " + "  ".join(f"{o[T(t)]['Mc']:.4f}" for t in (0.05, 0.25, 1.0)) + f"   t to half {r['half']/n/n:.4f}")
else:
    L = Lat(n, 6.0); mu = 1.0/9
    print(f"JOIN 3 WITH LOSS (mu = 1/9 per unit m = 4 per unit t), n={n}, lattice out to radius 6 ({L.N} places). The total falls as exp(-mu m) whatever the pull.")
    print("   case                                             | share of what is left that is inside at t =  | mean departure inside at t =  | share of the start lost inside | net share that crossed distance 1 | amount-time inside (t units) | total at end vs exp(-mu m)")
    print("                                                    |   0.05    0.25    0.5     1.0                |  0.05    0.25    0.5          |")
    for label, extra, E0, s0, pull in cases:
        mend = T(3.0)
        r = run(L, dict(base, mu=mu, **extra), E0, s0, mend, [T(0.05), T(0.25), T(0.5), T(1.0)], pull)
        o = r['out']; U0 = r['U0']
        sh = "  ".join(f"{o[T(t)]['Uc']/o[T(t)]['U']:.4f}" for t in (0.05, 0.25, 0.5, 1.0))
        mc = "  ".join(f"{o[T(t)]['Mc']:.4f}" for t in (0.05, 0.25, 0.5))
        print(f"   {label:<48} |  {sh}              |  {mc}       |  {mu*r['intUc']/U0:.4f}                        |  {r['intLam']/U0:.4f}                           |  {r['intUc']/U0/n/n:.4f}                      | {r['Uend']/U0:.3e} vs {math.exp(-mu*mend):.3e}   ({time.time()-t0:.0f}s)")
        sys.stdout.flush()
