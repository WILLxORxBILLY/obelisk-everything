# As random_long.py, but to 1e60 or 1e120 items: beyond 2e4 items, leaps of 1% of the present items, Poisson for small expected counts, mean for >1e8.
import sys; sys.argv=[sys.argv[0]]
from random_long import setup, M
import numpy as np
from start_kept import together
def run(x,P,n,top,rng):
    out={}; marks=[1e6,1e12,1e20,1e30,1e45,1e60,1e90,1e120]
    while x.sum()<top:
        N=x.sum(); q=x/N; p=M(q,P,n); p/=p.sum()
        if N<20000: x[np.searchsorted(np.cumsum(p),rng.random()*(1-1e-15))]+=1
        else:
            e=p*N*.01; x+=np.where(e<1e8,rng.poisson(np.minimum(e,1e8)),e)
        while marks and x.sum()>=marks[0]: out['%.0e'%marks.pop(0)]=('absent %d'%(x==0).sum()) if x.min()==0 else float('%.4g'%(x.max()/x.min()))
    return x,out
path=lambda n:[(i,i+1) for i in range(n-1)]
cases=[('path 6, 21 meanings',6,path(6)),('path 8, 36 meanings (edges on 9 marks)',8,path(8)),('E6 tree, 36 meanings (quadratic)',6,path(5)+[(2,5)]),('E7 tree, 63 meanings',7,path(6)+[(2,6)]),('E8 tree, 120 meanings (quadratic)',8,path(7)+[(2,7)]),('path 4, 10 meanings',4,path(4))]
for name,n,E in cases:
    S,B,cnt,P=setup(n,E); N=len(S); assert together(S,B)
    for rep in range(4):
        rng=np.random.default_rng(100+rep); x=np.array([cnt.get(s,0) for s in S],float); a=np.flatnonzero(x)[rep%n]
        if rep: x[a]=10**rep
        x,o=run(x,P,N,1e121 if N in(36,21) else 1e61,rng); print(name,'start',10**rep if rep else 1,': 1 | largest/smallest share:',o,flush=True)
