import numpy as np, sys
from scipy.optimize import minimize
def frame(p):
    N=4**p; f=lambda m,n:sum((m>>2*i&1)*(n>>2*i+1&1)+(m>>2*i+1&1)*(n>>2*i&1) for i in range(p))%2
    return N,np.array([[f(m,n) for n in range(N)] for m in range(N)]),np.arange(N)[:,None]^np.arange(N)[None,:]
def closure(st,B):
    c=set(st)
    while (n:={u^v for u in c for v in c if B[u,v]}-c): c|=n
    return sorted(c)
def joined(c,B):
    t=[c[0]]; seen={c[0]}
    while t:
        m=t.pop(); new=[n for n in c if B[m,n] and n not in seen]; seen.update(new); t+=new
    return len(seen)==len(c)
rng=np.random.default_rng(int(sys.argv[1]) if len(sys.argv)>1 else 0)
seen={}
for p in (1,2,3):
    N,B,X=frame(p)
    for _ in range(400):
        st=rng.choice(np.arange(1,N),rng.integers(2,min(2*p+3,N)),replace=False); c=closure(st,B)
        if len(c)<3 or not joined(c,B): continue
        ix={m:i for i,m in enumerate(c)}; deg=sum(B[c[0],n] for n in c); key=(len(c),int(deg))
        if key in seen: continue
        lines=np.array([(ix[a],ix[b],ix[a^b]) for a in c for b in c if a<b and B[a,b] and b<(a^b)]); seen[key]=(c,lines)
for (n,deg),(c,L) in sorted(seen.items()):
    reg=len(set(np.bincount(L.ravel(),minlength=n)))==1
    def f(y):
        x=np.exp(y-y.max()); a,b,d=x[L[:,0]],x[L[:,1]],x[L[:,2]]
        num=x.sum()*(b*d/a+d*a/b+a*b/d).sum(); den=n*(a*b+b*d+d*a).sum(); return np.log(num/den)
    best=9
    for t in range(40):
        y=rng.normal(size=n)*rng.choice([.3,1,3,6]); 
        r=minimize(f,y,method="L-BFGS-B",options={"maxiter":400}); v=min(f(y),r.fun); best=min(best,v)
    print("kinds",n,"others of each",deg,"lines",len(L),"regular",reg,"least log ratio found",f"{best:.2e}")
