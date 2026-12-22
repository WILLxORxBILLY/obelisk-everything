"""Strip-overlap operator M for a lattice of places in one direction theta (S3 geometry).

Place (r,h) with r,h in (0,1], r+h>1 (both arms land on the cone). Its strip is the surface
between heights a=1-r and b=h. Lattice: r=i/N, h=j/N, i,j=1..N, i+j>N  (N=23 gives 276 places).
Surface heights are cut into N bins of width 1/N; every strip is a union of whole bins, so
M = K diag(wbin) C K^T computed below is EXACT for any surface weight w(t) (wbin = integral
of w over the bin) and any per-place factor c_x.
"""
import numpy as np, scipy.linalg as sl

def lattice(N):
    P=[(i,j) for i in range(1,N+1) for j in range(1,N+1) if i+j>N]
    a=np.array([(N-i) for i,j in P]); b=np.array([j for i,j in P])   # in bin units
    K=np.zeros((len(P),N))
    for x,(lo,hi) in enumerate(zip(a,b)): K[x,lo:hi]=1.0
    return np.array(P),a/N,b/N,K

def wbins(N,kind):
    e=np.linspace(0,1,N+1)
    if kind in('uniform','atten','footprint','ringplace'): return np.diff(e)
    if kind=='area':  return np.diff(e-e**2/2)        # integral of (1-t) dt: ring circumference at height t
    raise ValueError(kind)

def placefac(a,b,kind,gamma=2.0):
    d=b-a; r=1-a
    if kind=='atten':     return np.exp(-2*gamma*d)  # K(x,s)=exp(-gamma d) enters twice in M=K W K^T
    if kind=='footprint': return 1/d**2             # unit emission spread over the strip, read back the same way
    if kind=='ringplace': return r                  # place measure ~ r (ring of places around the axis)
    return np.ones_like(d)

def build(N,kind,gamma=2.0):
    P,a,b,K=lattice(N); w=wbins(N,kind); c=placefac(a,b,kind,gamma)
    s=np.sqrt(c)
    Ks=K*s[:,None]                           # symmetrised: M_sym = C^1/2 K W K^T C^1/2
    return P,a,b,K,w,c,Ks

def spectrum_full(N,kind,gamma=2.0,k=3):
    P,a,b,K,w,c,Ks=build(N,kind,gamma)
    M=(Ks*w)@Ks.T
    vals,vecs=sl.eigh(M); idx=np.argsort(vals)[::-1]
    return vals[idx[:k]],vecs[:,idx[:k]],P,a,b,M

def spectrum_surface(N,kind,gamma=2.0,k=3,rho=None):
    """Same nonzero spectrum via the N x N surface operator W^1/2 (K^T C K) W^1/2 (times rho)."""
    P,a,b,K,w,c,Ks=build(N,kind,gamma)
    q=w if rho is None else w*rho
    G=Ks.T@Ks
    S=np.sqrt(q)[:,None]*G*np.sqrt(q)[None,:]
    vals,vecs=sl.eigh(S); idx=np.argsort(vals)[::-1]
    phi=vecs[:,idx[:k]]/np.sqrt(np.maximum(q,1e-300))[:,None]   # surface pattern
    return vals[idx[:k]],phi
