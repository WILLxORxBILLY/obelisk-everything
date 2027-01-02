"""things by the number of acts that went into them, each act once"""
import sys, math, time; sys.dont_write_bytecode=True
import numpy as np, LineScan as Q
J,st=Q.J4,[1,2,4,8,5]; B,X,K,ix,A,h,lam,T=Q.frame(J,st); t0=time.time()
mean=list(st); past=[frozenset() for _ in st]; by=[[0,1,2,3,4]]      # past: the made things behind it and itself
seen={}
for n in range(1,7):
    new=[]
    # [u, v] has |P(u) + P(v)| + 1 acts
    c=by; 
    for a in range(n):
        for b in range(n):
            if max(a,b)!=n-1 and a+b<n-1: continue
            for u in c[a]:
                for v in c[b]:
                    if not B[mean[u]][mean[v]]: continue
                    if len(past[u]|past[v])==n-1: new.append((u,v))
        if time.time()-t0>70: break
    if time.time()-t0>70: print('stopped at',n); break
    base=len(mean); 
    for u,v in new: mean.append(mean[u]^mean[v]); past.append(past[u]|past[v]|{len(mean)-1})
    by.append(list(range(base,len(mean))))
    d={}
    for i in by[n]: k=len({mean[j] for j in past[i]}); d[k]=d.get(k,0)+1
    planes=sum(1 for i in by[n] if (lambda s: len(s)<=3 and any(True for _ in [0]) and (len(s)<3 or sorted(s)[0]^sorted(s)[1]==sorted(s)[2]))({mean[j] for j in past[i]}))
    print(n,'acts: things',len(new),'; by number of different meanings made in the past:',d,'; all made things in one plane',round(planes/len(new),4),round(time.time()-t0,1))
# which shares make the most things of a thread: x on the unit sphere, sum over acting pairs of x_m x_m' x_(m+m')^2
def phi(x): return float(sum(x[a]*x[b]*x[ix[X[a]^X[b]]]**2 for a in range(K) for b in range(K) if A[a][b]))
rng=np.random.default_rng(322); best=[]
I=np.array([[ix.get(x^m,0) for m in X] for x in X])
for r in range(300):
    x=np.abs(rng.normal(size=K)); x/=np.linalg.norm(x)
    for it in range(3000):
        M=A*(x[I]**2); g=2*M@x+2*x*((A*np.outer(x,x))[np.arange(K)[:,None],np.arange(K)]*0).sum(1); C=np.zeros(K)
        # derivative of x_(m+m')^2: 2 x_c * sum over pairs with m+m'=c
        P=np.outer(x,x)*A; C=np.array([P[np.arange(K),I[c]].sum() if False else sum(P[a][I[c][a]] for a in range(K) if A[c][a]) for c in range(K)]); g=2*M@x+2*x*C; y=np.maximum(x+0.3*g,0); y/=np.linalg.norm(y)
        if np.abs(y-x).max()<1e-10: break
        x=y
    best.append((round(phi(x),5),int((x>1e-4).sum())))
from collections import Counter
print('largest sums found from 300 beginnings:',sorted(Counter(best).items(),reverse=True)[:6],'; even over all 15:',round(8/15,5))
