"""Different prime, Hermitian inverse form, independent traceless coordinates and elimination."""
from itertools import product,combinations
import numpy as np
from math import prod
from collections import Counter
assert __debug__
p=41
assert all(p%k for k in range(2,7))
j=9;r=17
assert (j*j+1)%p==(r*r-2)%p==0
I=np.eye(4,dtype=np.int64)
E=I[:2,:2]
a=np.array([[1,0],[0,-1]])
b=np.array([[0,1],[1,0]])
c=np.array([[0,-j],[j,0]])
G=np.array([np.kron(E,a),np.kron(E,b),np.kron(a,c),np.kron(b,c),np.kron(c,c)])%p
assert all(np.array_equal((g@h+h@g)%p,2*I*(i==k))for i,g in enumerate(G)for k,h in enumerate(G))
H=[np.diag(I[k]-I[3]) for k in range(3)]
for k,h in combinations(range(4),2):
 e=np.outer(I[k],I[h])
 H.extend([e+e.T,j*(e-e.T)])
H=np.array(H)%p
def rank(M):
 A=M.copy()%p
 t=0
 for k in range(A.shape[1]):
    z=np.flatnonzero(A[t:,k])
    if not z.size:continue
    i=t+z[0]
    A[[t,i]]=A[[i,t]]
    indices=np.flatnonzero(A[t+1:,k])+t+1
    A[indices,k:]=(A[t,k]*A[indices,k:]-A[indices,k,None]*A[t,k:])%p
    t+=1
 return t
def check(S):
 n=len(S)
 q=(1 if n==10 else 22)
 A=[(I+sum(h*g for h,g in zip(x,G))*21*r)%p for x in S]
 B=[((a-2*I)*pow(q,-1,p))%p for a in A]
 assert all(np.array_equal(x@y%p,I) for x,y in zip(A,B))
 offsets=[];mats=[];per=[[] for _ in S]
 for i,k in combinations(range(n),2):
    if sum(h*l for h,l in zip(S[i],S[k]))!=int(n==16):continue
    if i==0:offsets.append(np.array(S[i])-S[k])
    X,Y=A[i],A[k]
    U,V=B[i],B[k]
    assert not ((Y-2*q*U+q*q*(U@V%p@U))%p).any()
    M=np.zeros((16,15*n),dtype=np.int64)
    for f in [i,k]:
        dU=(-U@H%p@U)%p if f==i else 0*H
        dV=(-V@H%p@V)%p if f==k else 0*H
        dY=H if f==k else 0*H
        dq=np.trace(H@B[f],axis1=1,axis2=2)[:,None,None]*q*31%p
        L=dY-2*q*dU+dq*(-2*U+2*q*(U@V%p@U))+q*q*(dU@V%p@U+U@dV%p@U+U@V%p@dU)
        per[f].append((L%p).reshape(15,16).T)
        M[:,15*f:15*f+15]=per[f][-1]
    mats.append(M)
 M=np.vstack(mats)
 t=rank(M)
 assert t==15*n-20
 print('N',n,'Hermitian inverse differential rank',t,'modulo',p)
 assert all(rank(np.vstack(L))==15 for L in per)
 results=Counter()
 for ids in combinations(range(len(offsets)),5):
    normals=rank(np.vstack([offsets[h] for h in ids]))
    full=rank(np.vstack([per[0][h] for h in ids]))
    results[normals,full]+=1
    assert (normals==5)==(full==15)
 assert results[5,15]==(32 if n==10 else 162)
 print('Five contacts, (normal rank, Jordan rank) counts',sorted(results.items()))
check([tuple(sign*2*z for z in x)for sign in [1,-1] for x in np.eye(5,dtype=np.int64)])
check([u for u in product([1,-1],repeat=5) if prod(u)==1])
