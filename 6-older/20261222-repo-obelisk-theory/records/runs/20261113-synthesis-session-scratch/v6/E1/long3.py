"""Join 3 long runs on the hybrid lattice (2-D lattice to radius 4, then depth-averaged cells growing by 8% out to ~2e4). Implicit stepper.
   Scratch, candidate only.  drift constants c_a, c_d per unit g per unit t; theta = c/n."""
import subprocess, sys, math
from concurrent.futures import ThreadPoolExecutor
def run(n, ca, cd, E0=50.0, scheme=0, tend=1e6, gam=4.0, gconst=-1.0, kap_t=36.0, lam_t=27.0, tol=1e-3, perdec=4, t0out=0.05, Q=None):
    if Q is None:
        Q = int(math.ceil(math.log(1 + 0.08*n*2.0e4)/math.log(1.08)))
    cmd = ["./j3", f"n={n}", "R2=4", f"Q={Q}", "stretch=1.08", "join=3", f"gam={gam}", f"tha={ca/n}", f"thd={cd/n}", f"E0={E0}", f"scheme={scheme}",
           f"gconst={gconst}", f"kap={kap_t/n**2}", f"lam={lam_t/n**2}", "mu=0", "mode=imp", f"tend={tend}", f"tol={tol}", f"perdec={perdec}", f"t0out={t0out}", "quiet=1"]
    out = subprocess.run(cmd, capture_output=True, text=True).stdout
    rows = []; cross = {}
    for line in out.splitlines():
        if line.startswith("t="):
            rows.append({k: float(v) for k, v in (kv.split("=") for kv in line.split())})
        elif line.startswith("cross:"):
            for kv in line.split()[1:]:
                k, v = kv.split("="); cross[k] = float(v)
    return rows, cross
def at(rows, t):
    """log-time interpolation of S at time t"""
    for a, b in zip(rows, rows[1:]):
        if a['t'] <= t <= b['t']:
            f = (math.log(t) - math.log(a['t']))/(math.log(b['t']) - math.log(a['t']))
            return math.exp(math.log(a['S']) + f*(math.log(b['S']) - math.log(a['S'])))
    return float('nan')
def summary(tag, rows, cross):
    last = rows[-1]
    peakPA = max(r['PA'] for r in rows)
    return (f"{tag} | S(1)={at(rows,1):.4f} S(5)={at(rows,5):.4f} S(20)={at(rows,20):.4f} S(100)={at(rows,100):.4g} | "
            f"t90={cross['t0.9']:.4g} t50={cross['t0.5']:.5g} t10={cross['t0.1']:.5g} | S*t at end={last['S']*last['t']:.4f} (t={last['t']:.3g}) | peak share near A={peakPA:.3f}")
if __name__ == "__main__":
    jobs = []
    for spec in sys.argv[1:]:
        # n,ca,cd,E0,scheme[,gconst[,tend]]
        p = spec.split(","); n = int(p[0]); ca = float(p[1]); cd = float(p[2]); E0 = float(p[3]); sch = int(p[4])
        gc = float(p[5]) if len(p) > 5 else -1.0; tend = float(p[6]) if len(p) > 6 else 1e6
        jobs.append((spec, n, ca, cd, E0, sch, gc, tend))
    with ThreadPoolExecutor(max_workers=8) as ex:
        futs = [(j[0], ex.submit(run, j[1], j[2], j[3], j[4], j[5], j[7], 4.0, j[6])) for j in jobs]
        for spec, f in futs:
            rows, cross = f.result(); print(summary(f"{spec:28s}", rows, cross), flush=True)
