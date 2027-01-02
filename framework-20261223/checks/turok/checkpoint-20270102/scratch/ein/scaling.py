"""How visible is the damage when b is small?  Fixed physical processes, no rescaling: every combination of
the first few words 1,H0,V,H0V,... with total weight 1.  Lowest probability against b.  Also: when does the first negative chance appear?"""
import os; os.environ['OPENBLAS_NUM_THREADS']='2'
import numpy as np, itertools
from one_way import model
def low(v,b,L=3,N=3):
    G,H0,V=model(N,v,b); H0=H0/np.linalg.norm(H0,2); V=V/np.linalg.norm(V,2); n=len(G)
    W=[np.linalg.multi_dot([np.eye(n),np.eye(n)]+[(H0,V)[k] for k in w]) for l in range(L+1) for w in itertools.product((0,1),repeat=l)]
    B=np.array(W); BG=np.array([G@x.T@G for x in B]); K=np.einsum('aij,bji->ab',BG,B); return np.linalg.eigvalsh((K+K.T)/2)[0]
for v in (1.,):
    p=None
    for b in (.3,.1,.03,.01,.003,.001):
        e=low(v,b); print('v=%g b=%-6g lowest %.3e  lowest/b %.3e lowest/b^2 %.3e'%(v,b,e,e/b,e/b/b))
print('controls: b=0 %.1e ; v=0, b=1 %.1e'%(low(1,0),low(0,1)))
# only v^2 b matters: stretching one null field and shrinking the other must not change any probability
rng=np.random.default_rng(0); worst=0
for _ in range(200):
    c=rng.normal(size=7); r=[]
    for t in (1.,2.,.5,3.):
        G,H0,V=model(3,t*1.,.2/t**2); V=V*.01; I=np.eye(len(G)); W=[I,H0,V,H0@V,V@H0,V@V,V@H0@V]
        A=sum(x*y for x,y in zip(c,W)); r.append(np.trace(G@A.T@G@A))
    worst=max(worst,(max(r)-min(r))/max(1,max(abs(x) for x in r)))
print('stretch test, 200 random processes, 4 stretches: largest relative change %.1e'%worst)
