"""Does the outcome depend on how fast the outside reacts relative to the inside?  Full cone, n=24, reach 0.2. Scratch.
   speeds: (rho, kap, lam): default (1, 1, 0.75); outside 10x faster (10, 1, 0.75); outside 10x slower (0.1, 1, 0.75); inside 10x slower (1, 0.1, 0.075)."""
import sys
from concurrent.futures import ThreadPoolExecutor
from scan import run
speeds = {"default": dict(rho=1, kap=1, lam=0.75), "outside 10x faster": dict(rho=10, kap=1, lam=0.75), "outside 10x slower": dict(rho=0.1, kap=1, lam=0.75), "inside 10x slower": dict(rho=1, kap=0.1, lam=0.075)}
tends = {"default": 6000, "outside 10x faster": 6000, "outside 10x slower": 30000, "inside 10x slower": 40000}
laws = {0: "A+", 1: "A-", 2: "C+", 3: "C-"}
starts = {"top/faint": dict(e0=-1, q0=0.01), "faint/faint": dict(e0=0.01, q0=0.01), "top/full": dict(e0=-1, q0=5)}
which = [int(v) for v in sys.argv[1].split(",")]
gains = [float(v) for v in sys.argv[2].split(",")]
jobs = [(law, sp, g, sn) for law in which for sp in speeds for g in gains for sn in starts]
def job(j):
    law, sp, g, sn = j
    return run(n=24, law=law, ell=0.2, gam=g, tend=tends[sp], **speeds[sp], **starts[sn])
with ThreadPoolExecutor(max_workers=7) as ex:
    for (law, sp, g, sn), r in zip(jobs, ex.map(job, jobs)):
        extra = f" SWING rel {r['swing_rel']:.3g}" if r['status'] == 'moving' else ""
        print(f"{laws[law]} {sp:20s} gain {g:<5} {sn:12s} {r['status']:6s} t={r['t']:8.1f} outside={r['outside_total']:.5g} inside={r['inside_total']:.5g} sent back {r['sentback_share']:.3f} [A {r['R_A']:.3f} rim {r['R_rim']:.3f}]{extra}", flush=True)
