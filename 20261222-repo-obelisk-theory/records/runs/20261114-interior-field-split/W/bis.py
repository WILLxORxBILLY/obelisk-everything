import subprocess, sys
from concurrent.futures import ThreadPoolExecutor
def run(**kw):
    out = subprocess.run(["./cone2w"]+[f"{k}={v}" for k,v in kw.items()]+["quiet=1"],capture_output=True,text=True).stdout.split()
    d=dict(s.split("=") for s in out); return d
def lit(law,g,kap,e0,q0):
    d=run(n=24,law=law,ell=0.2,gam=g,kap=kap,e0=e0,q0=q0,tend=6000)
    return d['status']!='silent' and float(d['outside_total'])>1e-6
def bis(law,kap,e0,q0,lo=1.0,hi=12.0):
    if not lit(law,hi,kap,e0,q0): return None
    while hi-lo>3e-3:
        m=(lo+hi)/2
        if lit(law,m,kap,e0,q0): hi=m
        else: lo=m
    return (lo+hi)/2
if __name__!="__main__": pass
K=1/(2**0.5*0.2)
jobs=[(law,kap,st) for law in (2,3) for kap in (1.0,K) for st in ((0.01,0.01),(-1,5))]
with ThreadPoolExecutor(max_workers=3) as ex:
    for (law,kap,st),v in zip(jobs, ex.map(lambda j: bis(j[0],j[1],*j[2]), jobs)):
        print(f"law {law} kap {kap:.4f} start e0={st[0]} q0={st[1]}: least lit gain {v}", flush=True)
