"""Exact small integers throughout. No eigenvalue solver or SDP solver."""
import numpy as np
from itertools import combinations,product
from fractions import Fraction as F
from pathlib import Path
import json
from functools import reduce
from operator import matmul

X=np.array([[0,1],[1,0]],dtype=np.int64)
Z=np.diag([1,-1]).astype(np.int64)
J=X@Z
I=np.eye(2,dtype=np.int64)
O=np.eye(8,dtype=np.int64)
def k(a,b,c):
    return np.kron(a,np.kron(b,c))
Q=[k(X,I,I),k(Z,I,I),k(J,I,J),k(J,J,X),k(J,J,Z)]
A=[a@b for a,b in combinations(Q,2)]   # bivectors without i
P=[O]+Q+A
R=[O,k(I,J,I),k(I,X,J),k(I,Z,J)]
eq=np.array_equal
assert reduce(matmul,Q).tolist()==O.tolist()
assert all(eq(q,q.T) and eq(q@q,O) for q in Q)
assert all(eq(a,-a.T) for a in A)
assert all(eq(u.T@u,O) and all(eq(q@u,u@q) for q in Q) for u in R)
assert all(eq(u.T@v,-v.T@u) for u,v in combinations(R,2))

# E and the complementary odd part in units of 1/8 on all matrix units.
def proj(basis,W):
    return sum(int((q*W).sum())*q for q in basis)
def twirl(W):
    return 2*sum(u@W@u.T for u in R)
for r,c in product(range(8),repeat=2):
    W=np.zeros((8,8),dtype=np.int64)
    W[r,c]=1
    assert eq(twirl(W),proj(P,W))
    assert eq(twirl(W+W.T),proj(P[:6],W+W.T))
    if r==c:assert eq(proj(P[:6],W),twirl(W))
assert all(eq(twirl(a),8*a) and not proj(P[:6],a).any() for a in A)

# 64 full-system Choi eigenvectors in the vectorized unitary basis.
# The full Choi matrix of |q)(q| on the HS space is q ⊗ q for real q.
H=np.array([[(p@q@p.T*q).sum()//8 for q in P] for p in P],dtype=np.int64)
assert eq(H@H.T,np.eye(16,dtype=np.int64)*16)
s=H[:,1:6].sum(axis=1)
b=H[:,6:].sum(axis=1)
assert s.tolist()==[5]+[-3]*5+[1]*10
assert b.tolist()==[10]+[2]*5+[-2]*10
V=np.column_stack([(p@u).T.ravel() for p,u in product(P,R)])
assert eq(V.T@V,np.eye(64,dtype=np.int64)*8)
for group,ev in [([O],np.ones_like(s)),(Q,s),(A,b)]:
    C=sum(np.kron(p,p) for p in group)
    assert eq(C@V,V*np.repeat(ev,4))
assert eq(H[:,1:6].prod(axis=1),np.ones_like(s))
choi=(1+s).tolist()
assert sum(-x for x in choi if x<0)==10
assert all(eq(H[:,i]*H[:,j],H[:,a]) for a,(i,j) in enumerate(combinations(range(1,6),2),6))
costs=[]
for x,y in [(F(1,2),F(1,4)),(F(1,3),F(0)),(F(1),F(1))]:
    w=[1+x*int(u)+y*int(v) for u,v in zip(s,b)]
    assert all(t>=0 for t in w) and sum(w)==16
    costs.append(str(sum(abs(a-t) for a,t in zip(choi,w))/32))
assert costs==['5/8','5/8','5/4']

# Promise witness, real part and imaginary part scaled by two separately.
# Orthogonal projectors for the difference spectrum via Z_1 and iJ_2.
e=np.diag([1,0]).astype(np.int64)
pr=k(e,I,e)
pi=k(e,-J,e)
assert eq(twirl(pr),4*k(e,I,I))
r=twirl(pr)-proj([O],pr)
j=twirl(pi)
assert not proj(P[:6],pi).any() and eq(r,2*Q[1])
assert eq(-j@j,16*k(e,I,I)) and eq(r@j,2*j) and eq(j@r,2*j)
# r/16 has eigenvalues ±1/8. i*j/16 has ±1/4 on r-positive, zero elsewhere.

# Scan exact channel grid, all points grouped by λ with common denominators.
N=60
grid=[(N-x,abs(y)) for x,y in product(range(-N,N+1),repeat=2)
      if min(N+5*x+10*y,N-3*x+2*y,N+x-2*y)>=0]
for t in range(N+1):
    best=min(N*a+max(N*a,2*t*b0) for a,b0 in grid)
    l=F(t,N)
    price=min(l/2,l/(1+3*l))
    assert F(best,4*N*N)>=price
    x,y=(F(1),F(1)) if 3*l<=1 else ((1+l)/(1+3*l),1/(1+3*l))
    assert min(1+5*x+10*y,1-3*x+2*y,1+x-2*y)>=0
    assert (1-x+max(1-x,2*l*y))/4==price
    if (N*x).denominator==(N*y).denominator==1:
        assert best==price*4*N*N
for n in range(1,6):
    gains=[F(1,min(n,3)) if n>=4 or j<n else F(0) for j in range(5)]
    assert min(1+sum(int(a)*g for a,g in zip(signs,gains)) for signs in H[:,1:6])==0

# Source data for the native sector decoder. No numerical CP claim by the DSL.
def line(name,row):
    return 'read '+name+' = ['+','.join(str(int(t)) for t in row)+']'
native=['model Sectors {','  port [a, b]','  compare = [[0,1],[1,0]]','}']
native += [line('q'+str(i),H[:,i+1]<0) for i in range(5)]
native += [line('negative',s<-1),line('b01',H[:,6]<0),
           'read flip = other(q0,q1)',
           'prove covers([q0,q1,q2,q3],q4)',
           'prove covers([q0,q1,q2,q3],negative)',
           'refute covers([q0,q1,q2],negative)',
           'prove covers(flip,b01)',
           'refute covers([q0,q2,q3],b01)']
assert Path('Sectors.obl').read_text()=='\n'.join(native)+'\n'
print(json.dumps(dict(channels=len(grid),promises=N+1,comparisons=len(grid)*(N+1),
    signed_weight_numerators=choi,half_diamond=costs,choi_vectors=V.shape[0],
    matrix_units=64,bivectors=10,directional_optima=['1','1/2','1/3','1/3','1/3']),indent=2))
