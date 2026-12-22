"""How the thresholds move with the uptake (loss fixed at 0.75), reach 0.2, n=24. Scratch."""
from concurrent.futures import ThreadPoolExecutor
from scan import run
def lit(law, g, kap, start):
    r = run(n=24, law=law, ell=0.2, gam=g, kap=kap, tend=6000, **start); return r['status'] != 'silent' and r['outside_total'] > 1e-6
def tipped(law, g, kap):
    r = run(n=24, law=law, ell=0.2, gam=g, kap=kap, tend=6000, e0=-1, q0=1e-4); return r['inside_total'] > 1e-5
def bis(f, lo=1.0, hi=40.0, tol=3e-3):
    if not f(hi): return None
    while hi - lo > tol:
        m = 0.5*(lo+hi)
        if f(m): hi = m
        else: lo = m
    return 0.5*(lo+hi)
jobs = []
for kap in (0.3, 1.0, 3.0, 10.0):
    jobs.append((kap, "A+ (records' law), strong start", lambda kap=kap: bis(lambda g: lit(0, g, kap, dict(e0=-1, q0=5)))))
    jobs.append((kap, "C+ sharpening, faint start", lambda kap=kap: bis(lambda g: lit(2, g, kap, dict(e0=0.01, q0=0.01)))))
    jobs.append((kap, "A- mirror tips at", lambda kap=kap: bis(lambda g: tipped(1, g, kap))))
    jobs.append((kap, "C- softening, faint start", lambda kap=kap: bis(lambda g: lit(3, g, kap, dict(e0=0.01, q0=0.01)))))
with ThreadPoolExecutor(max_workers=9) as ex:
    for (kap, name, f), val in zip(jobs, ex.map(lambda j: j[2](), jobs)):
        print(f"uptake {kap:5.1f} (uptake/loss {kap/0.75:5.2f}): {name:34s} {('%.3f' % val) if val else 'none up to 40'}", flush=True)
