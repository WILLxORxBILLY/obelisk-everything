"""Can absorption split the leading pattern? Band of full take-in (rho=0) of width delta centred at 1/2.
Reports the relative gap 1-lam2/lam1 (near 0 = two nearly independent patterns, one each side) and
the share of pattern 1 on the lower side. Also inspects the footprint nodal-count violations."""
import numpy as np, scipy.linalg as sl
from surfaceG import G_surface
from overlap import wbins
def eig_q(G,q,k=3):
    S=np.sqrt(q)[:,None]*G*np.sqrt(q)[None,:]
    vals,vecs=sl.eigh(S); idx=np.argsort(vals)[::-1][:k]
    return vals[idx],vecs[:,idx]
def nodes(vec,q):
    p=vec[q>0]; p=p[np.abs(p)>1e-10*np.abs(p).max()]; s=np.sign(p); return int(np.sum(s[1:]!=s[:-1]))
N=200; t=(np.arange(N)+0.5)/N
print("band of rho=0 centred at 1/2, width delta; also off-centre band [0.2,0.2+delta]")
for kd,gam in [('uniform',2),('area',2),('atten',2),('atten',8),('footprint',2)]:
    G=G_surface(N,kd,gam); w=wbins(N,kd)
    row=[]
    for delta in [0.0,0.1,0.3,0.5,0.7,0.9]:
        rho=np.where(np.abs(t-0.5)<delta/2,0.0,1.0); v,V=eig_q(G,w*rho)
        row.append(f"{delta:.1f}:{1-v[1]/v[0]:.3f}")
    print(f"{kd:9s} gamma={gam}: gap 1-lam2/lam1 by delta  "+"  ".join(row))
# footprint violations
rng=np.random.default_rng(5); G=G_surface(60,'footprint'); w=wbins(60,'footprint'); shown=0
for trial in range(4000):
    cuts=np.sort(rng.integers(1,60,rng.integers(1,8))); vals=rng.uniform(0,1,len(cuts)+1)
    vals[rng.uniform(size=len(vals))<0.25]=0.0
    rho=np.repeat(vals,np.diff(np.r_[0,cuts,60]))
    if np.sum(rho>0)<3: continue
    q=w*rho; v,V=eig_q(G,q); nc=(nodes(V[:,0],q),nodes(V[:,1],q),nodes(V[:,2],q))
    if nc!=(0,1,2) and shown<4:
        shown+=1
        print(f"footprint example: nodes={nc} lam2/lam1={v[1]/v[0]:.3f} lam3/lam1={v[2]/v[0]:.3f}  rho by tenths of height:",
              np.round([rho[int(6*k):int(6*k+6)].mean() for k in range(10)],2))
