"""Up and down gain sweeps with cone3 (traces on both sides, state carried from gain to gain). Scratch.
   usage: python3 sweep3.py <setting> <laws> [n]      settings are defined below."""
import subprocess, sys
from concurrent.futures import ThreadPoolExecutor
SET = {
  "main":   dict(ell=0.2, fed=1),                  # everything absorbed is fed in, reach 0.2
  "r01":    dict(ell=0.1, fed=1),
  "r05":    dict(ell=0.5, fed=1),
  "match":  dict(ell=0.2, kap=1),                  # the ring-matched feed of the first runs (28% of the absorbed amount at reach 0.2)
  "ring":   dict(ell=0.2, kap=1, ring=1),          # the old ring stores
  "fast":   dict(ell=0.2, fed=1, rho=10, dt=0.004),    # outside 10x faster
  "slow":   dict(ell=0.2, fed=1, rho=0.1),             # outside 10x slower
  "qslow":  dict(ell=0.2, fed=1, qrate=0.1),           # inside 10x slower
  "fed03":  dict(ell=0.2, fed=0.3),
  "fed3":   dict(ell=0.2, fed=3),
}
TEND = {"slow": 30000, "qslow": 30000}
def sweep(setting, law, direction, n, lo=1.05, hi=4.0, step=0.05):
    kw = dict(n=n, law=law, efloor=1e-14, qfloor=1e-30, tend=TEND.get(setting, 6000), **SET[setting])
    if direction == "up": kw.update(gam=lo, gstep=step, gto=hi, e0=0.01, q0=0.01)
    else: kw.update(gam=hi, gstep=-step, gto=lo, e0=-1, q0=0.01)
    out = subprocess.run(["./cone3"] + [f"{k}={v}" for k, v in kw.items()], capture_output=True, text=True).stdout
    fn = f"sw3/{setting}_n{n}_law{law}_{direction}.txt"; open(fn, "w").write(out); return fn
if __name__ == "__main__":
    setting = sys.argv[1]; laws = [int(v) for v in sys.argv[2].split(",")]; n = int(sys.argv[3]) if len(sys.argv) > 3 else 24
    rng = [float(v) for v in sys.argv[4].split(",")] if len(sys.argv) > 4 else [1.05, 4.0, 0.05]
    jobs = [(setting, law, d, n, rng[0], rng[1], rng[2]) for law in laws for d in ("up", "down")]
    with ThreadPoolExecutor(max_workers=len(jobs)) as ex:
        for fn in ex.map(lambda j: sweep(*j), jobs): print("wrote", fn, flush=True)
