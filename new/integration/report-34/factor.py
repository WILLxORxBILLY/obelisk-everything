"""Finite controls for the common right factor obstruction."""
import numpy as np
from itertools import combinations
from bridge import write
from orbit import G,hot,B
def extend(gens,candidates):
 if len(gens)==7:return gens
 for k,a in enumerate(candidates):
  out=extend(gens+[a],[b for b in candidates[k+1:] if B(a,b)])
  if out:return out
# Pick a 3-qubit subsystem of the historical hyperbolic chart.
words=[x for x in hot if np.array_equal(G[x],np.kron(np.eye(2,dtype=int),G[x,:8,:8]))]
axes=extend([],words)
print('Square pencil',axes)
m=[np.eye(8,dtype=int)]+[G[v,:8,:8].astype(int)for v in axes]
o=[a@b.T for i,a in enumerate(m)for b in m[i+1:]]
D=np.stack(o).reshape(28,64)
assert np.array_equal(D@D.T,8*np.eye(28,dtype=int))
assert all(np.array_equal(a.T,-a) for a in o)
# Differential of the square real pencil equations. Each unknown is one
# entry of Re(U^* W_j), in row-major order j,r,b.
M=np.stack(m).astype(np.int64)
def rows():
 for j in range(8):
  for k in range(j,8):
   for a in range(8):
    for b in range(a,8):
     v=np.zeros_like(M)
     for s,t in ((j,k),(k,j)):
      v[t,:,b]+=M[s,:,a]
      v[t,:,a]+=M[s,:,b]
     yield v.flatten()
D=np.stack(list(rows()))
def reduce_mod(prime,matrix=None):
 A=(D if matrix is None else matrix).copy()%prime;rank=0
 for j in range(A.shape[1]):
  choices=np.flatnonzero(A[rank:,j])
  if not len(choices):continue
  A[[rank,rank+choices[0]]]=A[[rank+choices[0],rank]]
  A[rank]=(A[rank]*pow(int(A[rank,j]),-1,prime))%prime
  a=np.nonzero(A[rank+1:,j])[0]+rank+1
  A[a,j:]=(A[a,j:]-A[a,j,None]*A[rank,j:])%prime
  rank+=1
 return rank
# Infinitesimal left and right rotations
motions=[]
for a,b in combinations(range(8),2):
 R=np.zeros((8,8),dtype=np.int64);R[a,b]=1;R[b,a]=-1
 motions.extend([(R@M).flatten(),(M@R).flatten()])
T=np.stack(motions)
assert not (D@T.T).any() and reduce_mod(101,T)==56
rr=[reduce_mod(p) for p in (101,103)]
assert rr==[456,456]
D=np.vstack([D,np.kron(np.eye(8,dtype=np.int64),M.reshape(8,64))])
rr2=[reduce_mod(p)for p in (101,103)]
assert rr2==[484,484]
# All 28 remaining motions can be made exactly trace-orthogonal to the pencil.
H=M.reshape(8,64)
T=T.reshape(56,8,64)
W=8*T-(T@H.T)@H
W=W.reshape(56,512)
assert not (D@W.T).any()
assert reduce_mod(101,W)==28
# h=h0+i h1 is isotropic and gives a four-dimensional common kernel
# for the differences from the rephased pencil.
h=np.array([1,1j,0,0,0,0,0,0])
U=np.stack([a@h for a in m])
assert not (U@U.T).any()
assert np.array_equal((U.conj().T@U)@(U.conj().T@U),4*U.conj().T@U)
R=np.eye(8)-np.outer(h,h.conj())
assert np.array_equal(R@R,np.eye(8))
L=R@M@R-M
A=L.reshape(-1,8)
# Exact rank via projection onto the images of h
E=A.conj().T@A
assert np.array_equal(E,2*(U.T@U.conj())+8*np.outer(h,h.conj()))
print('Difference spectrum',np.trace(E),np.trace(E@E))
print('Real tangents',rr,'with trace constraints',rr2)
write('factor',dict(axes=axes,skewDimension=len(o),tangentDimension=len(T),ranks=rr,augmented=rr2,primes=[101,103]))
