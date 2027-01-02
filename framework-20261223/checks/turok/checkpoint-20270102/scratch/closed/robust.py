"""Repeat the certificate with other waves and another grid; and ask what the graviton level alone allows."""
import changes as C, numpy as np
from closed import *; from isolate_tools import good
from scipy.optimize import minimize
names=[k[0] for k in C.KINDS]
def null(n,m,rng):
    L,e=good(4,n,m,rng); K0,ch=C.tables(n,L,e); K0,d=norm(K0); w,V=np.linalg.eigh((K0+K0.T)/2); sg=np.sign(w[np.argmax(abs(w))]); N=V[:,abs(w)<1e-9*abs(w).max()]; X=np.array([N.T@(sg*ch[k].real/np.outer(d,d))@N for k in names]); return (X+X.transpose(0,2,1))/2
def cert(B,steps=40000):
    G=np.array([[sum((x[i]*x[j]).sum() for x in B) for j in range(6)] for i in range(6)]); s=1/np.sqrt(np.diag(G)); G=G*np.outer(s,s); gw,gv=np.linalg.eigh(G); ind=(gv*s[:,None])[:,gw>1e-8*gw[-1]]; ind=ind/np.linalg.norm(ind,axis=0)
    M=[[np.tensordot(ind[:,j],x,1) for x in B] for j in range(ind.shape[1])]; A=np.array([np.concatenate([x.ravel() for x in q]) for q in M]); A/=np.linalg.norm(A,axis=1)[:,None]; Q,_=np.linalg.qr(A.T); sz=[x.shape[1] for x in B]; v=np.concatenate([np.eye(n).ravel() for n in sz])
    for it in range(steps):
        v=v-Q@(Q.T@v); o=[];p=0;lo=9
        for n in sz: X=v[p:p+n*n].reshape(n,n); w,U=np.linalg.eigh((X+X.T)/2); lo=min(lo,w[0]); o.append(((U*np.maximum(w,3e-3))@U.T).ravel()); p+=n*n
        if lo>1.5e-3: break
        v=np.concatenate(o)
    return lo,it,ind.shape[1]
for seed,grid in ((21,dict(nr=12,nt=28,NR=20,NT=36)),(22,dict(R=.36,nr=13,nt=30,NR=26,NT=44)),(23,dict(R=.38,nr=11,nt=26,NR=22,NT=38))):
    C.ND=C.nodes(**grid); rng=np.random.default_rng(seed); b1=null(1,18,rng); b2=null(2,42,rng)
    print('seed %d: level 2: smallest weight %.1e (%d steps, %d changes) ; both: %.1e (%d steps)'%((seed,)+cert([b2])+cert([b1,b2])[:2]))
# graviton level alone: best mixture
s=np.array([np.linalg.norm(x,2) for x in b1]); X=b1/s[:,None,None]; f=lambda a:-np.linalg.eigvalsh(np.tensordot(a/np.linalg.norm(a),X,1))[0]/np.linalg.norm(np.tensordot(a/np.linalg.norm(a),X,1),2); best=9
rng=np.random.default_rng(0)
for _ in range(40):
    r=minimize(f,rng.normal(size=6),method='Powell',options=dict(maxiter=3000,xtol=1e-8,ftol=1e-12))
    if r.fun<best: best=r.fun; a=r.x/np.linalg.norm(r.x)
print('graviton level alone: best mixture has smallest/largest = %+.2e'%-best,dict(zip(names,np.round(a,3)))); w2=[np.linalg.eigvalsh(np.tensordot(a/s,b2,1))[i] for i in (0,-1)]; print('   the same mixture at level 2: %+.1e .. %+.1e'%tuple(w2))
