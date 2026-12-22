import sys
from concurrent.futures import ThreadPoolExecutor
from rob import lit, tipped, bis
S=dict(e0=-1,q0=5); F=dict(e0=0.01,q0=0.01)
jobs=[]
for ell in [float(x) for x in sys.argv[2].split(",")]:
    for n in [int(x) for x in sys.argv[1].split(",")]:
        base=dict(n=n,ell=ell)
        jobs+= [((n,ell,"A+ strong"),lambda b=base:bis(lambda g:lit(b,0,g,S))),((n,ell,"C+ faint"),lambda b=base:bis(lambda g:lit(b,2,g,F))),
                ((n,ell,"A- tip"),lambda b=base:bis(lambda g:tipped(b,1,g))),((n,ell,"C- faint"),lambda b=base:bis(lambda g:lit(b,3,g,F)))]
with ThreadPoolExecutor(max_workers=3) as ex:
    for (k,_),v in zip(jobs,ex.map(lambda j:j[1](),jobs)): print(k, ('%.3f'%v) if v else None, flush=True)
