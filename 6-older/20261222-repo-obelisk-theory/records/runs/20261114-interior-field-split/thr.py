"""Thresholds of the interior-field model by bisection on the gain, with the time stepper. Scratch.
   lit_gain(law, start): least gain at which the run from that start ends lit.
   tip_gain(law): least gain at which the mirror state (inside all but empty) tips, i.e. a faint inside seed grows instead of dying."""
import sys
from concurrent.futures import ThreadPoolExecutor
from scan import run
def ends_lit(n, ell, law, g, start, ring=0, tend=6000):
    r = run(n=n, law=law, ell=ell, gam=g, tend=tend, ring=ring, **start)
    return r['status'] != 'silent' and r['outside_total'] > 1e-6, r
def lit_gain(n, ell, law, start, lo=1.0, hi=12.0, ring=0, tol=2e-3):
    ok, r = ends_lit(n, ell, law, hi, start, ring)
    if not ok: return None
    while hi - lo > tol:
        mid = 0.5*(lo + hi); ok, r = ends_lit(n, ell, law, mid, start, ring)
        if ok: hi = mid
        else: lo = mid
    return 0.5*(lo + hi)
def tips(n, ell, law, g, ring=0):
    r = run(n=n, law=law, ell=ell, gam=g, tend=6000, ring=ring, e0=-1, q0=1e-4)
    return (r['inside_total'] > 1e-5) or (r['sentback_share'] < 0.999 and r['status'] != 'silent' and r['inside_total'] > 1e-7), r
def tip_gain(n, ell, law, lo=1.0, hi=12.0, ring=0, tol=2e-3):
    ok, r = tips(n, ell, law, hi, ring)
    if not ok: return None
    while hi - lo > tol:
        mid = 0.5*(lo + hi); ok, r = tips(n, ell, law, mid, ring)
        if ok: hi = mid
        else: lo = mid
    return 0.5*(lo + hi)
STARTS = {"strong (outside at the top, inside full)": dict(e0=-1, q0=5), "outside at the top, inside faint": dict(e0=-1, q0=0.01),
          "faint (outside faint, inside faint)": dict(e0=0.01, q0=0.01), "outside faint, inside full": dict(e0=0.01, q0=5)}
NAMES = {0: "A+ records' law", 1: "A- ", 2: "C+ contrast, sharpening", 3: "C- contrast, softening"}
if __name__ == "__main__":
    n = int(sys.argv[1]); ells = [float(v) for v in sys.argv[2].split(",")]; laws = [int(v) for v in sys.argv[3].split(",")]
    ring = int(sys.argv[4]) if len(sys.argv) > 4 else 0
    jobs = []
    for ell in ells:
        for law in laws:
            for sn, sd in STARTS.items(): jobs.append(("lit", ell, law, sn, sd))
            if law in (1, 3): jobs.append(("tip", ell, law, "", None))
    def job(j):
        kind, ell, law, sn, sd = j
        if kind == "lit": return j, lit_gain(n, ell, law, sd, ring=ring)
        return j, tip_gain(n, ell, law, ring=ring)
    with ThreadPoolExecutor(max_workers=9) as ex:
        for (kind, ell, law, sn, sd), val in ex.map(job, jobs):
            where = "ring stores" if ring else f"interior field, reach {ell:g}"
            if kind == "lit": print(f"n={n} {where}: {NAMES[law]:26s} least gain that ends lit from [{sn}]: {('%.3f' % val) if val else 'not lit up to gain 12'}", flush=True)
            else: print(f"n={n} {where}: {NAMES[law]:26s} gain at which the mirror state tips (a faint inside seed grows): {('%.3f' % val) if val else 'does not tip up to gain 12'}", flush=True)
