# by SIZE instead of depth: how many start things went into an item. a_n(w) = items with n start things and meaning w. No order needed.
import numpy as np
def fam(r):
    N=4**r; B=lambda u,v:sum(((u>>2*k)&1)*((v>>2*k+1)&1)+((u>>2*k+1)&1)*((v>>2*k)&1) for k in range(r))%2
    S=list(range(1,N)); ix={s:i for i,s in enumerate(S)}; n=len(S)
    P=[[(ix[u],ix[w^u]) for u in S if B(u,w)] for w in S]; return S,P
def K(x,P):
    n=len(x); M=np.zeros((n,n))
    for w in range(n):
        for u,v in P[w]: M[w,v]+=x[u]
    return M
def crit(x0,P):
    """x = z x0 + M(x), at the largest z with a solution (where 2K(x) reaches the value 1). Newton steps from 0 rise to the least solution."""
    n=len(x0); I=np.eye(n)
    def solve(z):
        x=np.zeros(n)
        for _ in range(200):
            Kx=K(x,P)
            if np.linalg.eigvalsh(2*Kx)[-1]>=1-1e-12: return None
            d=np.linalg.solve(I-2*Kx,z*x0+Kx@x-x); x=x+d
            if abs(d).max()<1e-14: return x
        return None
    lo,hi=0,1/max(x0)
    for _ in range(48):
        m=(lo+hi)/2
        if solve(m) is None: hi=m
        else: lo=m
    x=solve(lo); e,V=np.linalg.eigh(2*K(x,P)); v=abs(V[:,-1]); return lo,x,e[-1],v/v.sum()
def direct(x0,P,nmax):
    a=[np.zeros(len(x0)),np.array(x0,float)]; s=.04
    a[1]=a[1]*s                                           # scale to stay finite
    for n in range(2,nmax+1):
        t=np.zeros(len(x0))
        for w in range(len(x0)): t[w]=sum(sum(a[i][u]*a[n-i][v] for i in range(1,n)) for u,v in P[w])
        a.append(t)
    return a
S,P=fam(1)
for x0 in ([1,1,1],[3,1,1],[5,2,1],[1,1,0]):
    z,x,e,v=crit(np.array(x0,float),P); a=direct(x0,P,121); r=z/.04
    big=a[119]*r**119/2+a[120]*r**120+a[121]*r**121/2                # neighbouring sizes together (exact size alternates for some starts)
    A=.5*np.linalg.solve(K(v,P),v); back=A-K(A,P)@A
    print('one pair start',x0,'| shares of the very large items: formula',v.round(3),'counted near size 120',(big/big.sum()).round(3),'| start recovered:',(back/back.sum()*sum(x0)).round(3),'| 2K value',round(e,6))
S,P=fam(2); rng=np.random.default_rng(3)
for t in range(3):
    x0=rng.integers(0,6,15).astype(float); 
    if t==0: x0[:]=1
    z,x,e,v=crit(x0,P); A=.5*np.linalg.solve(K(v,P),v); back=A-K(A,P)@A
    print('two pairs start',x0.astype(int),'| largest/smallest share of big items',round(v.max()/v.min(),3),'| start recovered, worst error',abs(back/back.sum()*x0.sum()-x0).max().round(5))
