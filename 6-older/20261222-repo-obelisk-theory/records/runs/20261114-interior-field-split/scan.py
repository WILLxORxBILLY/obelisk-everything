"""Driver for cone2: runs many cases in parallel and prints one compact line each. Scratch."""
import subprocess, sys, itertools
from concurrent.futures import ThreadPoolExecutor
def run(**kw):
    cmd = ["./cone2"] + [f"{k}={v}" for k, v in kw.items()] + ["quiet=1"]
    out = subprocess.run(cmd, capture_output=True, text=True).stdout.strip().splitlines()[0]
    d = dict(kv.split("=") for kv in out.split())
    return {k: (v if k == "status" else float(v)) for k, v in d.items()}
def line(tag, r):
    s = (f"{tag:46s} {r['status']:6s} t={r['t']:7.1f} outside={r['outside_total']:.4g} (e {r['emin']:.3g}..{r['emax']:.3g}, brightest band {int(r['brightest_band'])})"
         f" sent back {r['sentback_share']:.3f} [A {r['R_A']:.3f} mid {r['R_mid']:.3f} rim {r['R_rim']:.3f}] inside={r['inside_total']:.4g} fullest band {int(r['inside_fullest_band'])}")
    if r['status'] == 'moving': s += f" SWING {r['swing_rel']:.3g}"
    return s
if __name__ == "__main__":
    laws = {0: "A+ records", 1: "A- ", 2: "C+ sharpen", 3: "C- soften"}
    n = int(sys.argv[1]); ell = float(sys.argv[2]); gains = [float(g) for g in sys.argv[3].split(",")]
    which = [int(v) for v in sys.argv[4].split(",")] if len(sys.argv) > 4 else [0, 1, 2, 3]
    starts = [("top, inside empty", dict(e0=-1, q0=0)), ("top, inside faint", dict(e0=-1, q0=0.01)), ("top, inside full", dict(e0=-1, q0=5)),
              ("faint, inside faint", dict(e0=0.01, q0=0.01)), ("faint, inside full", dict(e0=0.01, q0=5))]
    jobs = [(law, g, sn, sd) for law in which for g in gains for sn, sd in starts]
    def job(j):
        law, g, sn, sd = j
        return j, run(n=n, law=law, ell=ell, gam=g, tend=3000, **sd)
    with ThreadPoolExecutor(max_workers=8) as ex:
        for (law, g, sn, sd), r in ex.map(job, jobs):
            print(line(f"{laws[law]} gain {g:g} [{sn}]", r), flush=True)
