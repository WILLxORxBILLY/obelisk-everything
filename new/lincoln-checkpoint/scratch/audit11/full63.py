# full family on three pairs. One pair (a triangle) holds almost everything; the rest is of order eps. In the limit K(v) is singular exactly when the smaller table N=K1(nu) on the 15 meanings of the other two pairs is.
from lib import *
import time
rng=np.random.default_rng(5); G=FAMS['full63']; H=FAMS['full15']; W=H.S   # meaning (p,q) = p + 4q
def build(al,be,ga):
    A=np.zeros(63)
    for p in (1,2,3): A[G.ix[p]]=al
    for j,q in enumerate(W):
        A[G.ix[4*q]]=ga[j]
        for p in (1,2,3): A[G.ix[4*q+p]]=be[j]
    return A
def nu(v): return np.array([v[G.ix[4*q+1]] for q in W]),np.array([v[G.ix[4*q]] for q in W])
eps=1e-5; base=int((np.linalg.eigvalsh(G.K(np.ones(63)))<0).sum()); c={}; keep=[]; t0=time.time(); tried=0
while time.time()-t0<30:
    s=rng.choice([.5,1,2]); be=np.exp(s*rng.normal(size=15)); ga=rng.choice([0.01,.1,1])*np.exp(s*rng.normal(size=15)); 
    A,x0,v=G.crit_from_dir(build(.25,eps*be/be.sum(),eps*ga/be.sum())); tried+=1
    if (x0<0).any(): continue
    nv,mu=nu(v); neg15=int((np.linalg.eigvalsh(H.K(nv))<0).sum()); neg63=int((np.linalg.eigvalsh(G.K(v))<0).sum()); c[(neg15,neg63)]=c.get((neg15,neg63),0)+1
    if neg15!=9 or neg63!=base: keep.append((neg15,neg63,A,x0,v))
print('tried',tried,'valid starts',sum(c.values()),'counts {(negatives of the small table N (equal: 9), negatives of K(v) (equal: %d))}:'%base,c)
import pickle; pickle.dump(keep[:50],open('f63.pkl','wb'))
