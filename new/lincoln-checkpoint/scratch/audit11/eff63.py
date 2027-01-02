# the limit problem itself: L=[[0,4b],[4b,4K0(b)+2K1(g)]], top eigenvector (nu0,nu), top eigenvalue d; valid start needs d*b >= 2K0(b)b+2K1(g)b. Does the small table K1(nu) change its count of negatives?
from lib import *
import time,sys
from collections import Counter
rng=np.random.default_rng(int(sys.argv[1])); H=FAMS['full15']; n=15
K0=np.array([[H.ix[a^b] if (a!=b and not H.B(a,b)) else -1 for b in H.S] for a in H.S])
def k0(y): return np.where(K0>=0,y[K0],0.)
def go(b,g):
    L=np.zeros((16,16)); L[0,1:]=4*b; L[1:,0]=4*b; L[1:,1:]=4*k0(b)+2*H.K(g); e,V=np.linalg.eigh(L); d=e[-1]; nu=np.abs(V[:,-1])
    ok=((d*b-2*k0(b)@b-2*H.K(g)@b)/(d*b)).min(); return d,nu,ok
c=Counter(); t0=time.time(); best=-9
while time.time()-t0<25:
    s=rng.choice([.5,1,2,4]); b=np.exp(s*rng.normal(size=n)); g=rng.choice([0,.01,.1,1,10])*np.exp(rng.choice([.5,2,4])*rng.normal(size=n)); d,nu,ok=go(b,g)
    if nu.min()<1e-9: continue
    neg=int((np.linalg.eigvalsh(H.K(nu[1:]))<0).sum()); c[(neg,ok>=0)]+=1
print('full15 behind a dominating pair: (negatives of K1(nu), valid start):',dict(c))
