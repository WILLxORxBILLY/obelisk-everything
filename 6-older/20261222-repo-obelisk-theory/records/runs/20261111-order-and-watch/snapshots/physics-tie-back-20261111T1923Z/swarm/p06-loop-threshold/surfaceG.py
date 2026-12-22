"""Surface Gram matrix G[k,l] = sum over places covering bins k and l of the place factor c,
computed in closed form by cumulative sums (no place enumeration), for large N.
Place (A,B) in bin units: strip = bins A..B-1, A in 0..N-1, B in 1..N, A<B.
Place covers bins k<=l  iff  A<=k and B>=l+1.
"""
import numpy as np, scipy.linalg as sl
from overlap import wbins

def placefac_grid(N,kind,gamma=2.0):
    A=np.arange(N)[:,None]; B=np.arange(N+1)[None,:]
    d=(B-A)/N; r=1-A/N
    with np.errstate(divide='ignore'):
        if kind=='uniform' or kind=='area': c=np.ones_like(d,dtype=float)
        elif kind=='atten': c=np.exp(-2*gamma*d)
        elif kind=='footprint': c=1/d**2
        elif kind=='ringplace': c=r*np.ones_like(d)
    c=np.where(B>A,c,0.0)
    return c

def G_surface(N,kind,gamma=2.0):
    c=placefac_grid(N,kind,gamma)            # c[A,B]
    # H[k,m] = sum_{A<=k} sum_{B>=m} c[A,B]
    cs=np.cumsum(c,axis=0)                   # sum over A<=k
    H=np.cumsum(cs[:,::-1],axis=1)[:,::-1]   # sum over B>=m
    k=np.arange(N)
    lo=np.minimum.outer(k,k); hi=np.maximum.outer(k,k)
    return H[lo,hi+1]

def surf_eigs(N,kind,gamma=2.0,q=None,k=4):
    G=G_surface(N,kind,gamma); w=wbins(N,kind)
    q=w if q is None else q
    S=np.sqrt(q)[:,None]*G*np.sqrt(q)[None,:]
    vals,vecs=sl.eigh(S,subset_by_index=[N-k,N-1])
    idx=np.argsort(vals)[::-1]
    with np.errstate(divide='ignore',invalid='ignore'):
        phi=vecs[:,idx]/np.sqrt(q)[:,None]
    return vals[idx],phi,G,w
