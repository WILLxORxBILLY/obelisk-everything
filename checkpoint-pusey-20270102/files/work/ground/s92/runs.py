import numpy as np, time
from math import log
def form(n,edges):
    A=[0]*n
    for a,b in edges: A[a]|=1<<b; A[b]|=1<<a
    R=[0]*(1<<n)
    for u in range(1,1<<n): l=u&-u; R[u]=R[u^l]^A[l.bit_length()-1]
    return lambda u,v:bin(R[u]&v).count('1')&1
def kinds(n,edges):
    B=form(n,edges); K={1<<i for i in range(n)}
    while True:
        N=K|{u^v for u in K for v in K if B(u,v)}
        if N==K: break
        K=N
    K=sorted(K); ix={m:i for i,m in enumerate(K)}
    I=np.array([[ix[r] for r in K if B(m,r)] for m in K]); J=np.array([[ix[r^m] for r in K if B(m,r)] for m in K]); return K,I,J
def smc(n,edges,acts,P,rng,select,marks):
    K,I,J=kinds(n,edges); s=np.array([1. if bin(m).count('1')==1 else 0. for m in K]); X=np.tile(s,(P,1)); out={}
    for t in range(1,acts+1):
        r=np.maximum((X[:,I]*X[:,J]).sum(2)-X+s,0); k=r.sum(1)
        if select:   # every run counts alike: a run is worth the product of its k
            w=k/k.sum(); u=(rng.random()+np.arange(P))/P; idx=np.searchsorted(np.cumsum(w),u).clip(0,P-1); X=X[idx]; r=r[idx]; k=k[idx]
        c=np.cumsum(r,1); m=(c<(rng.random(P)*k)[:,None]).sum(1).clip(0,len(K)-1); X[np.arange(P),m]+=1
        if t in marks:
            Y=np.sort(X/X.sum(1)[:,None],1)[:,::-1]; out[t]=(round(float(Y[:,:3].sum(1).mean()),3),round(float((X@np.ones(len(K))).mean()),0))
            # share of the heaviest line
    return len(K),out
rng=np.random.default_rng(152)
for nm,n,e in (('one pair',2,[(0,1)]),('row of 4',4,[(0,1),(1,2),(2,3)]),('row of 5',5,[(i,i+1) for i in range(4)])):
    for sel in (False,True):
        t=time.time(); N,o=smc(n,e,3000,2000,rng,sel,(30,100,300,1000,2000,3000)); print(nm,'kinds',N,'| each',('run' if sel else 'act'),'alike | share of the three most common kinds:',{a:b[0] for a,b in o.items()},'(even: %.3f)'%(3/N),'%.0fs'%(time.time()-t),flush=True)
