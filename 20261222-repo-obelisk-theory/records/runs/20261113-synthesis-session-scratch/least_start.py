"""Least even starting density inside distance 1 that lights (stores empty, or full), by bisection with the time-stepping engine. Scratch, candidate only."""
import subprocess, sys, math
def pars(join, n, gam, alpha6=1.0):
    p = dict(tau=36.0/n**2, lam=27.0/n**2, mu=4.0/n**2, gam=gam)
    if join == 1: p.update(kap=36.0/n**2, alpha=0.0, rscale=1.0)
    else: p.update(kap=1.0, alpha=6.0*alpha6/n, rscale=n*n/36.0)
    return p
def lights(join, n, gam, E0, sig0=0.0):
    p = pars(join, n, gam)
    cmd = ["./j3", f"n={n}", "R2=6", f"join={join}", "mode=settle", "tend=20000", "quiet=1", "tol=2e-3", "rest=1e-8", f"E0={E0}", f"sig0={sig0}"] + [f"{k}={v}" for k, v in p.items()]
    out = subprocess.run(cmd, capture_output=True, text=True).stdout.splitlines()[0]
    return out.split()[0].split("=")[1]
def least(join, n, gam, sig0=0.0, lo=1e-4, hi=1e4):
    assert lights(join, n, gam, hi, sig0) == 'lit'
    for _ in range(40):
        mid = math.sqrt(lo*hi); st = lights(join, n, gam, mid, sig0)
        if st == 'lit': hi = mid
        elif st == 'silent': lo = mid
        else: return (lo, hi, 'slow')
        if hi/lo < 1.004: break
    return (lo, hi, 'ok')
if __name__ == "__main__":
    join = int(sys.argv[1]); n = int(sys.argv[2]); gains = [float(v) for v in sys.argv[3].split(",")]; sig0 = float(sys.argv[4]) if len(sys.argv) > 4 else 0.0
    for g in gains:
        lo, hi, st = least(join, n, g, sig0)
        print(f"join {join} n={n} gain {g:g} stores start at {sig0:g}: least start density between {lo:.4g} and {hi:.4g} ({st})", flush=True)
