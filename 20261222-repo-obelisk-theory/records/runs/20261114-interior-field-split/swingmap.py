"""Where does the loop settle and where does it swing for good?  Main setting (everything absorbed fed in, reach 0.2, loss 0.75), n=24,
   outside rate rho varied, small time steps, traces on. Scratch."""
import subprocess, sys
from concurrent.futures import ThreadPoolExecutor
def run(**kw):
    out = subprocess.run(["./cone4"] + [f"{k}={v}" for k, v in kw.items()], capture_output=True, text=True).stdout.strip().splitlines()[-1]
    d = dict(p.split("=") for p in out.split()); return {k: (v if k == "status" else float(v)) for k, v in d.items()}
law = int(sys.argv[1]); rhos = [float(v) for v in sys.argv[2].split(",")]; gains = [float(v) for v in sys.argv[3].split(",")]
extra = dict(a.split("=") for a in sys.argv[4:])
jobs = [(rho, g) for rho in rhos for g in gains]
def job(j):
    rho, g = j
    kw = dict(n=24, law=law, ell=0.2, fed=1, gam=g, rho=rho, e0=-1, q0=0.01, efloor=1e-14, qfloor=1e-30, dt=min(0.02, 0.02/rho), tend=max(400.0, 4000.0/rho)); kw.update(extra)
    return run(**kw)
with ThreadPoolExecutor(max_workers=5) as ex:
    for (rho, g), r in zip(jobs, ex.map(job, jobs)):
        sw = ""
        if r["status"] == "moving":
            mean = 0.5*(r["swing_min"] + r["swing_max"]); rel = (r["swing_max"] - r["swing_min"])/mean if mean > 0 else 0
            sw = f"  SWINGS {r['swing_min']:.4g}..{r['swing_max']:.4g} ({100*rel:.0f}% of the mean), period {r['swing_period']:.3g}" if rel > 0.01 else f"  (still creeping, range {100*rel:.2g}%)"
        print(f"law {law} outside rate {rho:5g} gain {g:5g}: {r['status']:6s} outside {r['outside_total']:.4g} inside {r['inside_total']:.4g} first lit band {int(r['first_lit_band'])}{sw}", flush=True)
