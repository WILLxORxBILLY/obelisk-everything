"""Thresholds and shapes under variant encodings. Usage: rob.py n ell variant(k=v,...)"""
import sys, subprocess
from concurrent.futures import ThreadPoolExecutor
def run(**kw):
    cmd=["./c5"]+[f"{k}={v}" for k,v in kw.items()]+["quiet=1"]
    out=subprocess.run(cmd,capture_output=True,text=True).stdout.strip().splitlines()[0]
    d=dict(kv.split("=") for kv in out.split()); return {k:(v if k=="status" else float(v)) for k,v in d.items()}
def lit(base,law,g,start): r=run(**base,law=law,gam=g,tend=6000,**start); return r['status']!='silent' and r['outside_total']>1e-6
def tipped(base,law,g): r=run(**base,law=law,gam=g,tend=6000,e0=-1,q0=1e-4); return r['inside_total']>1e-5
def bis(f,lo=1.0,hi=20.0,tol=4e-3):
    if not f(hi): return None
    if f(lo): return lo
    while hi-lo>tol:
        m=.5*(lo+hi)
        if f(m): hi=m
        else: lo=m
    return .5*(lo+hi)
if __name__=="__main__":
    n=int(sys.argv[1]); ell=float(sys.argv[2]); extra=dict(kv.split("=") for kv in sys.argv[3].split(",")) if len(sys.argv)>3 and sys.argv[3] else {}
    base=dict(n=n,ell=ell,**extra); S=dict(e0=-1,q0=5); F=dict(e0=0.01,q0=0.01)
    jobs=[("A+ strong",lambda:bis(lambda g:lit(base,0,g,S))),("A+ faint",lambda:bis(lambda g:lit(base,0,g,F))),
          ("C+ faint",lambda:bis(lambda g:lit(base,2,g,F))),("C+ strong",lambda:bis(lambda g:lit(base,2,g,S))),
          ("A- tip",lambda:bis(lambda g:tipped(base,1,g))),("C- faint",lambda:bis(lambda g:lit(base,3,g,F))),("C- strong",lambda:bis(lambda g:lit(base,3,g,S))),
          ("L4 faint",lambda:bis(lambda g:lit(base,4,g,F))),("L4 strong",lambda:bis(lambda g:lit(base,4,g,S))),("L5 faint",lambda:bis(lambda g:lit(base,5,g,F))),("L5 strong",lambda:bis(lambda g:lit(base,5,g,S)))]
    with ThreadPoolExecutor(max_workers=3) as ex:
        res=list(ex.map(lambda j:j[1](),jobs))
    print(f"n={n} ell={ell} {extra}: "+"; ".join(f"{nm} {('%.3f'%v) if v else 'none<=20'}" for (nm,_),v in zip(jobs,res)),flush=True)
