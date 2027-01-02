# are the changed counts seen on the 10-family real? 50-digit recheck
from lib import *
import mpmath as mp,time
mp.mp.dps=60; F=FAMS['edges5']; n=F.n; rng=np.random.default_rng(99); b=5
tri=[(i,j,F.sum[i,j]) for i in range(n) for j in range(n) if F.adj[i,j]]
def hp(A):
    A=[mp.mpf(float(a)) for a in A]
    def K(y): 
        M=mp.zeros(n,n)
        for w in range(n):
            for u in range(n):
                if F.adj[w,u]: M[w,u]=y[int(F.sum[w,u])]
        return M
    E,Q=mp.eigsy(2*K(A)); lam=E[n-1]; A=[a/lam for a in A]; v=[abs(Q[i,n-1]) for i in range(n)]; E2,_=mp.eigsy(K(v)); ev=[E2[i] for i in range(n)]; KA=K(A)*mp.matrix(A)
    return sum(1 for e in ev if e<0),min(ev,key=abs),min((A[i]-KA[i])/A[i] for i in range(n))
t0=time.time(); seen=0; real=0
while time.time()-t0<45 and seen<40:
    i,j,l=tri[rng.integers(len(tri))]; s=rng.choice([1,2,3,5]); A=np.exp(s*rng.normal(size=n)); A=A/A.max()*10.**-rng.uniform(0,7); A[[i,j,l]]=1
    A,x0,v=F.crit_from_dir(A); 
    if v.min()<1e-9: continue
    e=np.linalg.eigvalsh(F.K(v))
    if (e<0).sum()!=b: seen+=1; g=hp(A); real+=g[0]!=b
print('10-family: float changes seen',seen,'| still changed at 60 digits',real)
