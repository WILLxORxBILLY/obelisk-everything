import subprocess, sys, math
from concurrent.futures import ThreadPoolExecutor
from long3 import at
def run(n, ca, cd, E0=50.0, scheme=1, tend=1e6, gconst=-1.0, extra=(), R2=4, Qmax=2e4, stretch=1.08):
    Q = int(math.ceil(math.log(1 + (stretch-1)*n*Qmax)/math.log(stretch)))
    cmd = ["./j3", f"n={n}", f"R2={R2}", f"Q={Q}", f"stretch={stretch}", "join=3", "gam=4", f"tha={ca/n}", f"thd={cd/n}", f"E0={E0}", f"scheme={scheme}",
           f"gconst={gconst}", f"kap={36/n**2}", f"lam={27/n**2}", "mu=0", "mode=imp", f"tend={tend}", "tol=1e-3", "perdec=4", "t0out=0.05", "quiet=1"] + list(extra)
    out = subprocess.run(cmd, capture_output=True, text=True).stdout
    rows=[]; cross={}
    for line in out.splitlines():
        if line.startswith("t="): rows.append({k: float(v) for k, v in (kv.split("=") for kv in line.split())})
        elif line.startswith("cross:"):
            for kv in line.split()[1:]: k,v=kv.split("="); cross[k]=float(v)
        elif line.startswith(("phi","stores","coreprofile")): rows.append(line)
    return rows, cross
def summ(tag, rows, cross):
    R=[r for r in rows if isinstance(r,dict)]; last=R[-1]
    pts=[f"S({t:g})={at(R,t):.4g}" for t in (1,5,20,100,1e3,1e4,1e5) if t<=last['t']]
    st=[(r['t'], r['S']*r['t']) for r in R if r['t']>=1e3]
    sts=" ".join(f"{t:.3g}:{v:.4f}" for t,v in st[::4])
    return f"{tag} | {' '.join(pts)} | t50={cross.get('t0.5')} t10={cross.get('t0.1')} | S*t end={last['S']*last['t']:.4f} t={last['t']:.3g} | St: {sts} | peakPA={max(r['PA'] for r in R):.3f}"
if __name__=="__main__":
    jobs=[eval(a) for a in sys.argv[1:]]  # each: (tag, dict)
    with ThreadPoolExecutor(max_workers=8) as ex:
        fs=[(t, ex.submit(run, **kw)) for t,kw in jobs]
        for t,f in fs:
            rows,cross=f.result(); print(summ(t,rows,cross), flush=True)
            for r in rows:
                if isinstance(r,str): print("   ",r[:600])
