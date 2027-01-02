"""Three loose ends, scratch: (a) ring-store tipping under A- (the old detector looked at the interior total, which is 0 with ring stores);
   (b) is A+ strong = C- strong/full at reach 0.5 a coincidence?  (c) a first look at the unsigned contrast law (law 4)."""
import sys
from concurrent.futures import ThreadPoolExecutor
from scan import run, line
def bis(f, lo, hi, tol):
    if not f(hi): return None
    while hi - lo > tol:
        m = 0.5*(lo + hi)
        if f(m): hi = m
        else: lo = m
    return 0.5*(lo + hi)
def lit(n, ell, law, g, start, ring=0, **kw):
    r = run(n=n, law=law, ell=ell, gam=g, tend=8000, ring=ring, **start, **kw); return r['status'] != 'silent' and r['outside_total'] > 1e-6
def ringtip(g):   # A- with ring stores: seed the stores faintly under the mirror state; tipped if the surface ends sending back visibly less than all
    r = run(n=24, law=1, ell=0.2, gam=g, tend=8000, ring=1, e0=-1, q0=1e-4); return r['sentback_share'] < 0.99
what = sys.argv[1]
if what == "a":
    print("ring stores, A-: mirror tips at gain", bis(ringtip, 1.0, 12.0, 1e-3))
    for g in (1.5, 1.6, 1.7, 1.8, 2.0, 3.0, 4.0, 6.0):
        print(line(f"ring A- gain {g}", run(n=24, law=1, ell=0.2, gam=g, tend=8000, ring=1, e0=-1, q0=1e-4)))
if what == "b":
    jobs = []
    for ell in (0.3, 0.4, 0.45, 0.5, 0.55, 0.6, 0.8):
        jobs.append((ell, "A+ strong", lambda ell=ell: bis(lambda g: lit(24, ell, 0, g, dict(e0=-1, q0=5)), 1.0, 12.0, 4e-4)))
        jobs.append((ell, "C- top/full", lambda ell=ell: bis(lambda g: lit(24, ell, 3, g, dict(e0=-1, q0=5)), 1.0, 12.0, 4e-4)))
        jobs.append((ell, "C- faint/faint", lambda ell=ell: bis(lambda g: lit(24, ell, 3, g, dict(e0=0.01, q0=0.01)), 1.0, 12.0, 4e-4)))
        jobs.append((ell, "C- top/faint", lambda ell=ell: bis(lambda g: lit(24, ell, 3, g, dict(e0=-1, q0=0.01)), 1.0, 12.0, 4e-4)))
    with ThreadPoolExecutor(max_workers=6) as ex:
        for (ell, name, f), val in zip(jobs, ex.map(lambda j: j[2](), jobs)): print(f"reach {ell}: {name:16s} {val}", flush=True)
if what == "c":
    starts = [("top, inside empty", dict(e0=-1, q0=0)), ("top, inside faint", dict(e0=-1, q0=0.01)), ("top, inside full", dict(e0=-1, q0=5)),
              ("faint, inside faint", dict(e0=0.01, q0=0.01)), ("faint, inside full", dict(e0=0.01, q0=5))]
    jobs = [(g, sn, sd) for g in (1.2, 1.5, 2.0, 3.0, 4.0, 6.0, 10.0) for sn, sd in starts]
    with ThreadPoolExecutor(max_workers=6) as ex:
        for (g, sn, sd), r in zip(jobs, ex.map(lambda j: run(n=24, law=4, ell=0.2, gam=j[0], tend=4000, **j[2]), jobs)):
            print(line(f"|contrast| gain {g:g} [{sn}]", r), flush=True)
