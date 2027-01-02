import numpy as np, time, importlib.util
from math import log
sp=importlib.util.spec_from_file_location('R','/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92/runs.py')
src=open(sp.origin).read().split("rng=np.random.default_rng(152)")[0]; exec(src)
path=lambda n:[(i,i+1) for i in range(n-1)]
def copysets(n,edges):
    B=form(n,edges); K,_,_=kinds(n,edges); S=set(K); out=set()
    for a in K:
        for b in K:
            if B(a,b):
                L=(a,b,a^b); best=set(L)
                # all w silent to a and b with a+w, b+w, a+b+w kinds; closed under sums where silent to each other
                W=[w for w in range(1,1<<n) if not B(w,a) and not B(w,b) and all(l^w in S for l in L)]
                sets=[{0}]
                for w in W:
                    for T in list(sets):
                        U=T|{t^w for t in T}
                        if all(not B(p,q) for p in U for q in U) and all(l^u in S for l in L for u in U) and U not in sets and len(sets)<400: sets.append(U)
                m=max(len(T) for T in sets)
                for T in sets:
                    if len(T)==m: out.add(frozenset(l^t for l in L for t in T))
    M=max(map(len,out)); return K,[sorted(o) for o in out if len(o)==M]
def phi(x,I,J):
    P=(x[I]*x[J]).sum(1); ok=x>1e-14; return float((x[ok]*np.log(np.maximum(P[ok],1e-300)/x[ok])).sum())
rng=np.random.default_rng(5)
print('largest value of the sum of x log(P/x), found by climbing from 40 drawn mixes; log(2/3) = %.5f'%log(2/3))
for nm,n,e in (('one pair',2,path(2)),('row of 4',4,path(4)),('row of 5',5,path(5)),('row of 6',6,path(6)),('fork D5',5,[(0,1),(1,2),(2,3),(2,4)]),('E6',6,path(5)+[(2,5)])):
    K,I,J=kinds(n,e); N=len(K); best=-9; bx=None
    for tr in range(40):
        x=rng.dirichlet(np.ones(N)*rng.choice([.1,.3,1])); step=.5
        f=phi(x,I,J)
        for it in range(1500):
            P=(x[I]*x[J]).sum(1); P=np.maximum(P,1e-300); lam=np.where(x>1e-300,x/P,0)
            g=np.log(P/np.maximum(x,1e-300))-1+2*(lam[I]*x[J]).sum(1)*1.0   # gradient
            y=x*np.exp(step*(g-(x*g).sum())); y/=y.sum(); fy=phi(y,I,J)
            if fy>=f: x,f=y,fy; step=min(step*1.1,2)
            else: step*=.5
            if step<1e-9: break
        if f>best: best,bx=f,x
    print('%-9s kinds %2d | even: %.5f | largest: %.5f with %d kinds above 1%%'%(nm,N,phi(np.ones(N)/N,I,J),best,int((bx>.01).sum())),flush=True)
def smc2(n,edges,acts,P,rng,select,marks):
    K,I,J=kinds(n,edges); K2,C=copysets(n,edges); ix={m:i for i,m in enumerate(K)}; C=[[ix[m] for m in c] for c in C]
    s=np.array([1. if bin(m).count('1')==1 else 0. for m in K]); X=np.tile(s,(P,1)); out={}
    for t in range(1,acts+1):
        r=np.maximum((X[:,I]*X[:,J]).sum(2)-X+s,0); k=r.sum(1)
        if select:
            w=k/k.sum(); u=(rng.random()+np.arange(P))/P; idx=np.searchsorted(np.cumsum(w),u).clip(0,P-1); X=X[idx]; r=r[idx]; k=k[idx]
        c=np.cumsum(r,1); m=(c<(rng.random(P)*k)[:,None]).sum(1).clip(0,len(K)-1); X[np.arange(P),m]+=1
        if t in marks: T=X.sum(1); out[t]=round(float(np.max([X[:,q].sum(1)/T for q in C],0).mean()),3)
    return len(K),len(C[0]),len(C),out
for nm,n,e,A in (('row of 4',4,path(4),6000),('row of 5',5,path(5),3000)):
    for sel in (False,True):
        t=time.time(); N,c,q,o=smc2(n,e,A,1000,rng,sel,(30,300,1000,3000,6000)); print(nm,'| each','run' if sel else 'act','alike | %d copy sets of %d kinds each; share of things on the heaviest:'%(q,c),o,'(even: %.2f)'%(c/N),'%.0fs'%(time.time()-t),flush=True)
