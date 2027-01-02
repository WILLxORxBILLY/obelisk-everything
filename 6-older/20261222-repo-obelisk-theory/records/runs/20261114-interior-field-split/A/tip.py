import sys, subprocess
from concurrent.futures import ThreadPoolExecutor
from profs import prof
def job(p):
    h,r=prof(p); n=p['n']; Q=r['inside Q']; R=r['sent back R']; E=r['outside E']
    pts=[0.003,0.006,0.01,0.02,0.04,0.06,0.1,0.15,0.2,0.3,0.5]
    def at(L,z): k=min(n-1,int(z*n)); return L[k]
    s=" ".join(f"z{z}:Q{at(Q,z):.3f}/R{at(R,z):.3f}/E{at(E,z):.3f}" for z in pts)
    return f"{['A+','A-','C+','C-'][p['law']]} ell={p['ell']} n={n} ring={p.get('ring',0)} {h['status']} out={float(h['outside_total']):.4f} band0 Q{Q[0]:.3f} R{R[0]:.3f} E{E[0]:.3f} | {s}"
jobs=[]
for spec in sys.argv[1:]:
    p=dict(kv.split("=") for kv in spec.split(",")); 
    for k in ('n','law'): p[k]=int(p[k])
    p['ell']=float(p['ell']); p.setdefault('gam',4); p.setdefault('tend',6000)
    if p['law']==1: p.setdefault('q0',1e-4)
    elif p['law']==0: p.setdefault('q0',5)
    else: p.setdefault('e0',0.01); p.setdefault('q0',0.01)
    jobs.append(p)
with ThreadPoolExecutor(max_workers=3) as ex:
    for s in ex.map(job,jobs): print(s,flush=True)
