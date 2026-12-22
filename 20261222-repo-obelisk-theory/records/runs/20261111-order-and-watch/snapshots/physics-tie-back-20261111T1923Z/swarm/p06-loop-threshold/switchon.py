"""Switching-on for a saturating response: e <- g(beta*M e + f), g=tanh on [0,inf) and g(y)=y/(1+y).
Lattice N=23 (276 places), uniform weighting; also a non-uniform send-back share rho(t)=t."""
import numpy as np
from overlap import lattice, wbins
N=23; P,a,b,K=lattice(N); w=wbins(N,'uniform')
def run(M,beta,g,f=0.0,it=200000,tol=1e-13):
    e=1e-3*np.ones(M.shape[0])
    for k in range(it):
        e2=g(beta*(M@e)+f)
        if np.max(np.abs(e2-e))<tol: break
        e=e2
    return e2,k
for rhoname,rho in [('mirror',np.ones(N)),('rho=t',(np.arange(N)+0.5)/N)]:
    M=(K*(w*rho))@K.T; vals,vecs=np.linalg.eigh(M); l1=vals[-1]; v1=np.abs(vecs[:,-1])
    print(f"--- {rhoname}: lam1={l1:.4f}, predicted threshold beta*=1/lam1={1/l1:.5f}")
    for gname,g in [('tanh',np.tanh),('y/(1+y)',lambda y:y/(1+y))]:
        for s in [0.9,0.99,1.01,1.1,2.0]:
            e,k=run(M,s/l1,g); n=np.linalg.norm(e)
            cos=e@v1/(n*np.linalg.norm(v1)) if n>0 else float('nan')
            print(f"  g={gname:8s} beta={s:4.2f}/lam1: |e*|={n:.3e} (iter {k}), cos(e*,pattern1)={cos:.4f}, min e*={e.min():.2e}")
    e,k=run(M,0.5/l1,np.tanh,f=1e-3)
    print(f"  with interior drive f=1e-3 at beta=0.5/lam1: |e*|={np.linalg.norm(e):.3e} (no sharp threshold: positive state for every beta)")
