import subprocess, sys
from concurrent.futures import ThreadPoolExecutor
def prof(p):
    out=subprocess.run(["./c5"]+[f"{k}={v}" for k,v in p.items()]+["prof=1"],capture_output=True,text=True).stdout.splitlines()
    head=dict(kv.split("=") for kv in out[0].split())
    rows={}
    for l in out[1:]:
        if ':' in l:
            k,v=l.rsplit(':',1); rows[k.strip()]=[float(x) for x in v.split()]
    return head,rows
NM=["A+","A-","C+","C-","L4","L5"]
def summary(p):
    h,r=prof(p); Q=r['inside Q']; R=r['sent back R']; E=r['outside E']; n=len(Q)
    def at(L,fr): return L[min(n-1,int(fr*n))]
    kQ=max(range(n),key=lambda k:Q[k]); kE=max(range(n),key=lambda k:E[k])
    cl=r.get('inside on the centre line by depth band',[])
    return (f"{h['status']:6s} out={float(h['outside_total']):.4f} Q[A]={Q[0]:.4f} Q[1/3]={at(Q,1/3):.4f} Q[mid]={at(Q,.5):.4f} Q[rim]={Q[-1]:.4f} fullest={kQ/n:.2f}"
            f" | R[A]={R[0]:.3f} R[mid]={at(R,.5):.3f} R[rim]={R[-1]:.3f} | E[A]={E[0]:.3f} E[mid]={at(E,.5):.3f} E[rim]={E[-1]:.3f} brightest={kE/n:.2f}"
            + (f" | centreline top {cl[0]:.4f} base {cl[-1]:.4f}" if cl else ""))
if __name__=="__main__":
    jobs=[]
    base=dict(kv.split("=") for kv in sys.argv[1].split()) if len(sys.argv)>1 else {}
    for law in [int(x) for x in __import__("os").environ.get("LAWS","0,1,2,3").split(",")]:
        for ell in [float(x) for x in sys.argv[2].split(",")]:
            for n in [int(x) for x in sys.argv[3].split(",")]:
                p=dict(n=n,law=law,ell=ell,gam=4,tend=6000,**base)
                if law==1: p.setdefault("q0",1e-4)
                if law in (2,3,4,5): p.setdefault("e0",0.01); p.setdefault("q0",0.01)
                if law==0: p.setdefault("q0",5)
                jobs.append(p)
    W=int(__import__("os").environ.get("W","3"))
    with ThreadPoolExecutor(max_workers=W) as ex:
        for p,s in zip(jobs,ex.map(summary,jobs)):
            print(f"{NM[p['law']]} ell={p['ell']} n={p['n']}: {s}",flush=True)
