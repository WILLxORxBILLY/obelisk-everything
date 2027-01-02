import subprocess, sys
from concurrent.futures import ThreadPoolExecutor
def run(**kw):
    cmd=["./c4"]+[f"{k}={v}" for k,v in kw.items()]+["quiet=1"]
    out=subprocess.run(cmd,capture_output=True,text=True).stdout.strip().splitlines()[0]
    d=dict(kv.split("=") for kv in out.split()); return {k:(v if k=="status" else float(v)) for k,v in d.items()}
n=int(sys.argv[1]); ell=float(sys.argv[2]); extra=dict(kv.split("=") for kv in sys.argv[3].split(",")) if len(sys.argv)>3 and sys.argv[3] else {}
starts=[]
for e0 in (-1,1.0,0.1,0.01):
    for q0 in (1e-4,0.01,0.1,0.5,1,5,50): starts.append(dict(e0=e0,q0=q0))
for es in (0.01,1,10): 
    for q0 in (1e-4,0.1,5): starts.append(dict(eseed=es,q0=q0))
for qa in (0.01,1,100): starts.append(dict(e0=-1,qA=qa)); starts.append(dict(e0=0.01,qA=qa))
jobs=[(law,g,s) for law in (1,3) for g in (1.2,1.5,2,3,4,6) for s in starts]
def job(j):
    law,g,s=j; return j,run(n=n,ell=ell,law=law,gam=g,tend=20000,**s,**extra)
res={}
with ThreadPoolExecutor(max_workers=2) as ex:
    for (law,g,s),r in ex.map(job,jobs):
        res.setdefault((law,g),[]).append((s,r))
for (law,g),L in sorted(res.items()):
    outs=sorted(set(round(r['outside_total'],4) if r['outside_total']>1e-6 else 0.0 for s,r in L))
    st=set(r['status'] for s,r in L)
    print(f"law {'A-' if law==1 else 'C-'} gain {g}: distinct settled outside totals {outs} statuses {st}")
    if len(outs)>1:
        for s,r in L: print("    ",s,r['status'],round(r['outside_total'],5),"inside",round(r['inside_total'],5))
