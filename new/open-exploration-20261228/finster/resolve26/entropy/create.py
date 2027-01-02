"""Generate integer NNLS dual data. Certification needs only read.py and generated files."""
from itertools import product,combinations
from functools import cache
from math import gcd
from pathlib import Path
import numpy as np
from scipy.optimize import nnls
F=np.array([x for x in product((0,1,-1),repeat=5) if sum(z*z for z in x)==3])
d=abs(F[None,:,:]-F[:,None,:])
d=sum(np.maximum(d[:,:,i],d[:,:,j]) for i,j in combinations(range(5),2))
l=max(np.roots([1,-62,808,-3168,2432])).real
t=(l**3+268*l**2-6160*l+28224)/(4*(7*l**2-140*l+608))
W=d+l*np.eye(80)-t+2*F@F.T
R=np.linalg.cholesky(W)
S=np.linalg.solve(R,2*F)
V=np.tril(np.ones((5,5),int))
K=F@V[3]>0
Z=np.zeros((80,5));Z[K]=np.linalg.solve(W[K][:,K],2*F[K])
dual=(W@Z-2*F)[~K]
@cache
def sol(x):
    y,v=nnls(R.T,S@x)
    return y
@cache
def val(x,y):
    return (2*sum(z*w for z,w in zip(x,y))-sol(x)@W@sol(y))/sum(x)/sum(y)
@cache
def gap(x):return min(dual@x)/sum(x)
lines=[]
rays=set()
def check(T,d):
    assert d<40
    if min(map(gap,T))>1e-8:
        lines.append('P');return
    n,i,j=min((val(T[i],T[j]),i,j) for i,j in combinations(range(5),2))
    if n>=1e-9 and min(val(x,x) for x in T)>1e-8:
        lines.append('N');rays.update(T);return
    if n>=-1e-10:
        i,j=max(combinations(range(5),2),key=lambda p:abs(gap(T[p[0]])-gap(T[p[1]])))
    lines.append(f'S {i} {j}')
    x,y=T[i],T[j];z=[sum(y)*h+sum(x)*k for h,k in zip(x,y)];b=gcd(*z)
    for k in [i,j]:
        U=T.copy();U[k]=tuple(t//b for t in z);check(U,d+1)
check([tuple(map(int,i)) for i in V],0)
Path('tree.txt').write_text('\n'.join(lines)+'\n')
with open('dual.txt','w') as f:
 for x in sorted(rays):
    # A tiny move in a strictly dual-feasible direction. All signs rechecked exactly.
    yy=[int(round(v*10**13/sum(x)))+12 for v in sol(x)]
    print(*x,*yy,file=f)
