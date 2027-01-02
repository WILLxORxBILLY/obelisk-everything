"""Exact nonvanishing minors of the edge Jordan differential in each fixed chart."""
from itertools import combinations,product
from math import prod,isqrt
from fractions import Fraction
from pathlib import Path
import numpy as np
from flint import nmod_mat
import sys
assert __debug__
p=10009
assert all(p%j for j in range(2,isqrt(p)+1))
def root(a):return next(j for j in range(p)if (j*j-a)%p==0)
def inv(a):return pow(int(a),-1,p)
s=root(2);u=root(-1)
X=np.array([[0,1],[1,0]],dtype=np.int64)
Z=np.diag([1,-1]);I=np.eye(4,dtype=np.int64)
Y=np.array([[0,-u],[u,0]],dtype=np.int64)
E=I[:2,:2];K=np.kron
G=[K(X,E),K(Y,E),K(Z,X),K(Z,Y),K(Z,Z)]
H=np.array(G+[u*(x@y%p)%p for x,y in combinations(G,2)])%p
assert np.array_equal(np.einsum('ijk,lkj->il',H,H)%p,4*np.eye(15))
W=[tuple(2*z*int(i==j) for i in range(5)) for j in range(5) for z in [-1,1]]
D=[x for x in product([-1,1],repeat=5) if prod(x)==1]
def matrix(a):return nmod_mat((a%p).tolist(),p)
def pivots(A):
    R,r=matrix(A).rref()
    return [next(j for j in range(R.ncols()) if R[i,j]!=0) for i in range(r)]
out=[]
def test(U):
 n=len(U)
 q=1 if n==10 else (3*inv(2))%p
 V=[(np.einsum('i,ijk->jk',v,H[:5])*inv(s))%p for v in U]
 A=[(I+v)%p for v in V]
 B=[((v-I)*inv(q))%p for v in V]
 lines=[]
 for i,j in combinations(range(n),2):
    if sum((x-y)**2 for x,y in zip(U[i],U[j]))!=8:continue
    N=(A[i]@A[j]-q*I)%p
    assert not (N@N%p).any()
    C=np.zeros((16,15*n),dtype=np.int64)
    for k,M in [(i,H@A[j]),(j,A[i]@H)]:
        assert np.array_equal(A[k]@B[k]%p,I)
        coef=(np.einsum('ij,kji->k',B[k],H)%p*q%p*inv(4))%p
        P=(M-coef[:,None,None]*I)%p
        C[:,15*k:15*k+15]=((N@P+P@N)%p).reshape(15,16).T
    lines.append(C)
 J=np.vstack(lines)
 print('N',n,'edges',len(lines),'rank',matrix(J).rank(),'single',sorted({matrix(J[:,15*i:15*i+15]).rank()for i in range(n)}))
 c=pivots(J);r=pivots(J[:,c].T)
 det=int(matrix(J[np.ix_(r,c)]).det())
 print('Modular minor',len(c),'det',det)
 out.extend([str(n),','.join(map(str,r)),','.join(map(str,c)),str(det)])
 assert det and len(c)==len(r)==15*n-20
 assert all(matrix(J[:,15*i:15*i+15]).rank()==15 for i in range(n))
 tang=np.vstack([np.vstack([H[:5],u*((H@v-v@H)%p)%p]).reshape(20,16).T for v in V])
 coords=np.vstack([(np.einsum('ijk,jkl->il',H,block.reshape(4,4,20).transpose(1,0,2))%p*inv(4))%p for block in np.split(tang,n)])
 assert matrix(coords).rank()==20 and not (J@coords%p).any()
for u0 in [W,D]:test(u0)
f=Path('minors.txt')
data='\n'.join(out)+'\n'
if '--write'in sys.argv:f.write_text(data)
assert f.read_text()==data
