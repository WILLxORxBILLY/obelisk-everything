# whole-number starts: N on a triangle, small whole numbers on the rest (zero allowed if the reach is still everything). Count of negatives of K(v)?
from lib import *
import time,sys
k=sys.argv[1]; T=float(sys.argv[2]); rng=np.random.default_rng(5); F=FAMS[k]; b=int((np.linalg.eigvalsh(F.K(np.ones(F.n)))<0).sum()); t0=time.time(); from collections import Counter
c={}; ex=None
i=0; j=int(np.where(F.adj[0])[0][0]); l=F.sum[0,j]
while time.time()-t0<T:
    N=int(rng.choice([10,30,100,1000,10**4,10**5,10**6])); mode=int(rng.integers(3))
    x=rng.integers(0 if mode else 1,{0:3,1:2,2:6}[mode],F.n)
    if mode==2: x=x*(rng.random(F.n)<.4)
    x[[i,j,l]]=N
    if (x==0).any() and len(closure([F.S[q] for q in range(F.n) if x[q]],F.B))<F.n: continue
    z,A,v=F.solve(x); 
    if abs(A-z*x-F.M(A)).max()>1e-13 or v.min()<1e-9: continue
    K=F.K(v); d=1/np.sqrt(np.sqrt((K**2).sum(1)))
    for _ in range(40): d=d/np.sqrt(np.sqrt(((d[:,None]*K*d[None,:])**2).sum(1)))
    e=np.linalg.eigvalsh(d[:,None]*K*d[None,:]); g=int((e<0).sum()); c.setdefault(N,Counter())[g]+=1
    if g!=b and (ex is None or N<ex[0]): ex=(N,x.copy(),g,abs(e).min())
print(k,'base',b,{n:dict(c[n]) for n in sorted(c)}); 
if ex: print('  mildest whole-number start with a changed count: N',ex[0],'negatives',ex[2],'smallest scaled eigenvalue',ex[3],'\n  ',{format(F.S[q],'06b'):int(ex[1][q]) for q in range(F.n) if ex[1][q]})
