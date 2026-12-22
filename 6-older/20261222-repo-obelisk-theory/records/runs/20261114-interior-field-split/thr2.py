"""Onset gains recomputed with a trace of background (no place sends less than 1e-14) and no early 'silent' stop, so exact zero cannot trap a run. Scratch.
   lit(g): the run from 'outside at the top, inside faint' ends with outside total > 1e-6."""
import subprocess, sys
from concurrent.futures import ThreadPoolExecutor
def run(**kw):
    out = subprocess.run(["./cone2s"] + [f"{k}={v}" for k, v in kw.items()] + ["quiet=1"], capture_output=True, text=True).stdout
    line = [l for l in out.splitlines() if l.startswith("EXTRA")][-1]
    return dict(p.split("=") for p in line.split()[1:] if p.count("=") == 1)
def lit(n, law, ell, g, ring, start):
    r = run(n=n, law=law, ell=ell, gam=g, ring=ring, tend=20000, efloor=1e-14, nosilent=1, **start); return float(r["outside_total"]) > 1e-6
def bis(f, lo, hi, tol=3e-3):
    if not f(hi): return None
    while hi - lo > tol:
        m = 0.5*(lo + hi)
        if f(m): hi = m
        else: lo = m
    return 0.5*(lo + hi)
n = int(sys.argv[1])
cases = [("ring stores", 0.2, 1), ("reach 0.1", 0.1, 0), ("reach 0.2", 0.2, 0), ("reach 0.5", 0.5, 0)]
starts = {"top/faint": dict(e0=-1, q0=0.01), "faint/full": dict(e0=0.01, q0=5)}
jobs = [(law, name, ell, ring, sn) for law in (3, 2) for (name, ell, ring) in cases for sn in starts]
def job(j):
    law, name, ell, ring, sn = j
    return bis(lambda g: lit(n, law, ell, g, ring, starts[sn]), 1.0, 8.0)
with ThreadPoolExecutor(max_workers=6) as ex:
    for (law, name, ell, ring, sn), val in zip(jobs, ex.map(job, jobs)):
        print(f"n={n} {'C- softening' if law == 3 else 'C+ sharpening'} {name:12s} start {sn:10s}: onset gain {('%.3f' % val) if val else 'none up to 8'}", flush=True)
