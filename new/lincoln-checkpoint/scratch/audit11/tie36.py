# summary count of the search for K(v) singular under x0>=0 in the families where none was found: symmetric + unsymmetric samples, 50 s
from lib import *
import time,sys
k=sys.argv[1]; rng=np.random.default_rng(99); F=FAMS[k]; b=int((np.linalg.eigvalsh(F.K(np.ones(F.n)))<0).sum()); t0=time.time(); n=ch=0
# regime where the 36-family fails: one triangle holds almost everything
tri=[(i,j,F.sum[i,j]) for i in range(F.n) for j in range(F.n) if F.adj[i,j]]
while time.time()-t0<50:
    i,j,l=tri[rng.integers(len(tri))]; s=rng.choice([1,2,3,5]); A=np.exp(s*rng.normal(size=F.n)); A=A/A.max()*10.**-rng.uniform(0,7); 
    out=[q for q in range(F.n) if q not in (i,j,l)]
    A[[i,j,l]]=1
    A,x0,v=F.crit_from_dir(A)
    if (x0<0).any():
        # raise the amounts of the silent-to-the-triangle meanings' starts: keep A, drop only if hopeless
        pass
    if v.min()<1e-9: continue
    n+=1; e=np.linalg.eigvalsh(F.K(v)); c=int((e<0).sum())
    if c!=b and abs(e).min()>1e-12: ch+=1
print(k,'one-triangle regime, amounts>0:',n,'samples, changed count:',ch)
