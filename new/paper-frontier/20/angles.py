"""Compile signed commuting-square constraints to affine conditions on mixed actors."""
from geometry import *
import ctypes,functools,numpy as np
lib=ctypes.CDLL(os.environ['ANGLE_LIB'])
def ac(i):return E[i][0]^E[i][1]
def side(a,t):
 L=[t]
 W=set()
 for u in L:
    for h in U:
        if B[u][h]and all(edge(h,x)in Pset for x in a):
            W.add(I[edge(u,u^h)])
            if u^h not in L:L.append(u^h)
 return [f for f in F if all(i in W for i,s in f)]
@functools.lru_cache(None)
def source(a):
 fs=side(a,next(t for t in paths[a]if(a,t)in X))
 N=sorted({i for f in fs for i,s in f})
 tree0=tree([E[i]for i in N])[0];non=[i for j,i in enumerate(N)if j not in tree0]
 ix=np.array([[ac(i)for i,s in f]for f in fs])
 sg0=np.array([[s for i,s in f]for f in fs],dtype=np.int32)
 arr=np.array([[non.index(i)if i in non else len(non)for i,s in f]for f in fs])
 return ix,sg0,arr,len(non)
@functools.lru_cache(None)
def setup(a):
 ix,sg0,arr,n=source(a);m=len(ix)
 setx=sorted(set(ix.ravel())-{x^y for block in(BB,HH)for x,y in C(block,2)})
 assert len(setx)==20
 return ix,sg0,arr,n,setx
def red(c,a):
 ix,sg0,arr,n,xs=setup(a);m=len(ix)
 v=np.zeros(256,dtype=np.uint32);v[U]=c
 l=(v&1).copy()
 for j,x in enumerate(xs):l[x]=2<<j
 u=(v&1)^(v>>1)
 t=u[ix];f=l[ix]
 d=1-t
 k=(1^t[:,1]*f[:,0]^t[:,0]*f[:,1]).copy()
 for j in range(2):
    k^=((sg0[:,j]==sg0[:,j+2])*(1^d[:,j]*f[:,j]))
 mat=np.zeros((m,n+1),dtype=np.int32)
 mat[np.arange(m)[:,None],arr]=sg0*(1-2*((np.cumsum(d,axis=1,dtype=np.int64)-(sg0>0)*d)&1))
 mat=mat[:,:n].copy()
 assert k.dtype==np.uint32 and k.flags.c_contiguous and mat.flags.c_contiguous
 r=lib.reduce_angles(m,n,ctypes.c_void_p(mat.ctypes.data),ctypes.c_void_p(k.ctypes.data))
 assert m==453 and n==275 and r>=0 and not mat[r:].any()
 return upper([int(i)for i in k[r:]])
