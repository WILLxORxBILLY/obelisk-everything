"""Independent direct count of one table: three vectors of length^2 2, 2, 4 with x.y = -2, -4, 0 (lattice inner products -1, -2, 0).
In code coordinates.  (a) signed vectors only (entries 0, +-1).  (b) the whole space up to length^2 4, including the carry
vectors (entries +-2).  Sign changes of single places are symmetries of both sets, so the first vector is taken with entries >= 0
and counted 2^(number of nonzero entries) times."""
import numpy as np, itertools
from signs import C, pc
def vecs(W):
    words={w:[i for i in range(16) if w>>(15-i)&1] for w in W}
    def signed(pos):
        out=[]
        for s in itertools.product((-1,1),repeat=len(pos)): v=np.zeros(16,int); v[pos]=s; out.append(v)
        return out
    sig={k:[v for w,p in words.items() if len(p)==k for v in signed(p)] for k in (4,8)}
    carry2=[s*2*np.eye(16,dtype=int)[i] for i in range(16) for s in (-1,1)]
    carry4=[a*2*np.eye(16,dtype=int)[i]+b*2*np.eye(16,dtype=int)[j] for i,j in itertools.combinations(range(16),2) for a in (-1,1) for b in (-1,1)]
    mixed=[v+s*2*np.eye(16,dtype=int)[k] for w,p in words.items() if len(p)==4 for v in signed(p) for k in range(16) if k not in p for s in (-1,1)]
    return {'signed':(np.array(sig[4]),np.array(sig[8])),'full':(np.array(sig[4]+carry2),np.array(sig[8]+carry4+mixed))}
def count(R,N):
    reps=[v for v in R if (v>=0).all()]; tot=0
    for v1 in reps:
        m=2**int((v1!=0).sum()); a=R@v1; V2=R[a==-2]; b=N@v1; V3=N[b==-4]
        if len(V2)==0 or len(V3)==0: continue
        tot+=m*int(((V2@V3.T)==0).sum())
    return tot
for nm,W in C.items():
    S=vecs(W); r,n=S['full']; assert len(r)==480 and len(n)==61920, (len(r),len(n))
    print('%-6s signed vectors only: %d     whole space up to length^2 4: %d'%(nm,count(*S['signed']),count(*S['full'])))
