"""Optional independent resynthesis. The exported finite witness is checked without a solver."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from engine import O as Q, B, f as F, H as head, D as data
from random import Random
from itertools import product
N={x:{y for y in Q if B(x,y)}for x in Q}
pairs=list(product(range(4),range(8)))
from scipy.optimize import milp,LinearConstraint,Bounds
import numpy as np
def fit(H,D,P):
 opts=[[(i,j)for j,l in enumerate(P)if l in N[D[b]]and l in N[H[F(x,b)[0]]]]for i,(x,b)in enumerate(pairs)]
 if min(map(len,opts))==0:return
 vs=sum(opts,[]);n=len(P);m=len(vs)
 A=np.zeros((32+12*n,m+n))
 for k,(i,j)in enumerate(vs):
    A[i,k]=A[32+i//8*n+j,k]=A[32+4*n+F(*pairs[i])[1]*n+j,k]=1
 A[32:,m:]=-np.tile(np.eye(n),(12,1))
 res=milp(np.r_[np.zeros(m),np.ones(n)],integrality=1,bounds=Bounds(0,1),constraints=LinearConstraint(A,np.r_[np.ones(32),np.full(12*n,-np.inf)],np.r_[np.ones(32),np.zeros(12*n)]),options={'time_limit':2.0})
 if res.x is None:return
 return [P[j]for (i,j),v in zip(vs,res.x)if v>.5]
def candidates():
    yield head,data
    rng=Random(51)
    for _ in range(15000):
        H=rng.sample(Q,4);n=sorted(set.intersection(*(N[x]for x in H)))
        if len(n)>=8:yield H,rng.sample(n,8)
if __name__=='__main__':
    for H,D in candidates():
        for a in Q:
            if any(B(a,h)for h in H) or not all(B(a,d)for d in D):continue
            for b in Q:
                if any(B(b,h) for h in H+D):continue
                P=sorted(N[a]&N[b])
                if len(P)<8:continue
                z=fit(H,D,P)
                if z and len(set(z))==8:
                    assert all(B(z[i],D[d])and B(z[i],H[F(x,d)[0]]) for i,(x,d)in enumerate(pairs))
                    assert len(set(zip(z,[x for x,d in pairs])))==len(set(zip(z,[F(x,d)[1]for x,d in pairs])))==32
                    print('eight-color witness',H,D,a,b,z);sys.exit(0)
    raise RuntimeError("No solution in this bounded search")
